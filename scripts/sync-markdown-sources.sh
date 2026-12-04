#!/usr/bin/env bash
set -euo pipefail

project_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
static_content_dir="$project_dir/static/content"

rm -rf "$static_content_dir"

for locale in en es pt-BR; do
    source_dir="$project_dir/content/$locale/docs"
    destination_dir="$static_content_dir/$locale"
    mkdir -p "$destination_dir"

    for source_file in "$source_dir"/*.md; do
        [ -f "$source_file" ] || continue
        [ "${source_file##*/}" = "_index.md" ] && continue
        cp "$source_file" "$destination_dir/"
    done
done
