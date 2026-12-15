#!/usr/bin/env bash
# Fails on common AI-writing tells in content/. See WRITING.md for the reasons.
# Skips fenced code blocks and front matter. Run locally: scripts/check-prose.sh
set -euo pipefail

cd "$(dirname "$0")/.."

words='delve|tapestry|testament|showcas|underscore|pivotal|crucial|seamless|leverag|utiliz|robust|game-chang|elevate|unlock|empower|embark|in today.s|it.s worth noting|it is important to note|in order to|let.s dive|without further ado|in conclusion|i hope this helps|happy coding'

status=0
while IFS= read -r -d '' file; do
  out=$(awk -v words="$words" -v file="$file" '
    NR == 1 && /^---$/ { fm = 1; next }
    fm && /^---$/ { fm = 0; next }
    fm { next }
    /^[[:space:]]*(```|~~~)/ { code = !code; next }
    code { next }
    {
      line = $0
      gsub(/`[^`]*`/, "", line)
      if (line ~ /—/) print file ":" NR ": em dash"
      if (tolower(line) ~ words) print file ":" NR ": banned phrase: " $0
      if (line ~ /[“”‘’]/) print file ":" NR ": curly quote"
    }
  ' "$file")
  if [ -n "$out" ]; then
    echo "$out"
    status=1
  fi
done < <(find content -name '*.md' -print0)

if [ "$status" -ne 0 ]; then
  echo
  echo "Fix the lines above. WRITING.md explains each rule."
fi
exit "$status"
