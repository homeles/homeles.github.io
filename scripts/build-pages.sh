#!/usr/bin/env bash
# Builds the whole Pages site into one folder:
#   OUT/                the production site, built from main
#   OUT/preview/pr-N/   a preview of each pull request in PREVIEW_PRS, drafts included
#
# GitHub Pages serves one site per repository, so every deployment has to
# contain production and every open preview. CI runs this on each push to
# main and on each pull request event.
#
# Usage: BASE_URL=https://homeles.github.io/ PREVIEW_PRS="2 5" scripts/build-pages.sh public
set -euo pipefail

out="$(realpath -m "${1:?usage: build-pages.sh OUT}")"
base_url="${BASE_URL:-https://homeles.github.io/}"
base_url="${base_url%/}/"
main_ref="${MAIN_REF:-origin/main}"

cd "$(dirname "$0")/.."
work="$(mktemp -d)"
trap 'rm -rf "$work"; git worktree prune' EXIT

rm -rf "$out"

echo "::group::Production from $main_ref"
git worktree add --detach --quiet "$work/main" "$main_ref"
HUGO_ENVIRONMENT=production hugo --source "$work/main" --gc --minify --panicOnWarning \
  --baseURL "$base_url" --destination "$out"
echo "::endgroup::"

for pr in ${PREVIEW_PRS:-}; do
  echo "::group::Preview of PR #$pr"
  ref="refs/remotes/pull/$pr/merge"
  git rev-parse --verify --quiet "$ref" >/dev/null || ref="refs/remotes/pull/$pr/head"
  if ! git rev-parse --verify --quiet "$ref" >/dev/null; then
    echo "::warning::PR #$pr: no merge or head ref fetched, skipping its preview"
    echo "::endgroup::"
    continue
  fi
  git worktree add --detach --quiet "$work/pr-$pr" "$ref"
  # A broken pull request loses its preview but doesn't block the deployment.
  # Its own build job fails, which is where the author sees the error.
  if ! HUGO_ENVIRONMENT=preview HUGO_PARAMS_PREVIEWPR="$pr" \
      hugo --source "$work/pr-$pr" --gc --minify --buildDrafts --buildFuture \
      --baseURL "${base_url}preview/pr-$pr/" --destination "$out/preview/pr-$pr"; then
    echo "::warning::PR #$pr: build failed, skipping its preview"
    rm -rf "$out/preview/pr-$pr"
  fi
  echo "::endgroup::"
done

echo "Built $out"
find "$out" -maxdepth 3 -name index.html -path '*/preview/*' | sed "s|^$out/||" || true
