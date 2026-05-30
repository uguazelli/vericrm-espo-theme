#!/usr/bin/env bash
# Packages the extension into a zip ready for EspoCRM Admin > Extensions

set -e

NAME="vericrm-theme"
VERSION=$(node -p "require('./manifest.json').version" 2>/dev/null || python3 -c "import json;print(json.load(open('manifest.json'))['version'])")
OUT="${NAME}-v${VERSION}.zip"

rm -f "$OUT"
zip -r "$OUT" manifest.json files/
echo "Built: $OUT"
