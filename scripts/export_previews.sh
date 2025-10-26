
#!/usr/bin/env bash
set -euo pipefail
SRC="$1"
BASENAME="$(basename "$SRC")"
NAME="${BASENAME%.*}"
YEAR="$(echo "$NAME" | cut -d'-' -f1)"
OUTDIR="gallery/${YEAR}/${NAME}"
mkdir -p "$OUTDIR"
aseprite -b "$SRC" --flatten --scale 1 --save-as "${OUTDIR}/preview.png"
aseprite -b "$SRC" --save-as "${OUTDIR}/anim.gif" || true
echo "出力完了: ${OUTDIR}/"
