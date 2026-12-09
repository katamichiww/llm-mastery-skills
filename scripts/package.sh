#!/usr/bin/env bash
# Build one upload-ready zip per skill in dist/.
# Each zip holds a single folder named after the skill, with SKILL.md inside.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf dist && mkdir -p dist
for dir in skills/*/; do
  name="$(basename "$dir")"
  (cd skills && zip -qr "../dist/${name}.zip" "$name")
  echo "dist/${name}.zip"
done
