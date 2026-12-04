#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$project_dir"

bash scripts/sync-markdown-sources.sh
exec hugo server --config hugo.toml --disableFastRender "$@"
