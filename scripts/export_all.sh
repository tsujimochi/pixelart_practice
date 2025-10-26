
#!/usr/bin/env bash
set -euo pipefail
shopt -s globstar nullglob
for f in works/**/*.{ase,aseprite}; do
  echo "エクスポート中: $f"
  bash scripts/export_previews.sh "$f"
done
