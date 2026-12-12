#!/bin/zsh
# Zip a skill for uploading to the Claude app: ./zip.sh <skill-name>
set -e
repo="${0:A:h}"
dir=$(ls -d "$repo"/plugins/*/skills/$1 2>/dev/null | head -1)
[[ -n "$dir" ]] || { echo "no skill named $1"; exit 1; }
mkdir -p "$repo/dist"
(cd "${dir:h}" && zip -qr "$repo/dist/$1.zip" "$1" -x '*.DS_Store' -x 'SOURCE.md')
echo "$repo/dist/$1.zip"
