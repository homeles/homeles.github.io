#!/usr/bin/env bash
# Installs Hugo HUGO_VERSION on an Ubuntu runner.
set -euo pipefail
: "${HUGO_VERSION:?set HUGO_VERSION}"
deb="${RUNNER_TEMP:-/tmp}/hugo.deb"
curl -fsSL -o "$deb" \
  "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.deb"
sudo dpkg -i "$deb" >/dev/null
hugo version
