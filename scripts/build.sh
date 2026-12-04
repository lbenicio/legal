#!/usr/bin/env bash
set -euo pipefail

# Cloudflare Workers Builds settings:
#   Build command: bash scripts/cloudflare-build.sh
#   Deploy command: npx --yes wrangler@4 deploy --config wrangler.toml
#   Build variables: HUGO_VERSION=0.170.1, GO_VERSION=1.27.4

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

expected_hugo_version="0.170.1"
actual_hugo_version="$(hugo version | awk '{print $2}' | sed -E 's/^v//; s/[-+].*$//')"
if [ "$actual_hugo_version" != "$expected_hugo_version" ]; then
    printf 'Hugo version mismatch: expected %s; set HUGO_VERSION=%s in Cloudflare Workers Builds (found %s).\n' \
        "$expected_hugo_version" "$expected_hugo_version" "${actual_hugo_version:-unknown}" >&2
    exit 1
fi
printf 'Building legal with Hugo %s\n' "$actual_hugo_version"

go mod download
hugo mod get
bash scripts/sync-markdown-sources.sh
hugo --minify --environment production --cleanDestinationDir \
    --config hugo.toml --logLevel info

file_count="$(find public -type f | wc -l | tr -d ' ')"
printf 'Cloudflare build complete: %s static files\n' "$file_count"
