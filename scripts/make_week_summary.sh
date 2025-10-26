
#!/usr/bin/env bash
set -euo pipefail
DOCS="docs"
GALLERY="gallery"
mkdir -p "$DOCS"

cat > "${DOCS}/index.html" <<'HTML'
<!doctype html>
<meta charset="utf-8">
<title>ドット絵練習ギャラリー</title>
<style>
  body{font-family:system-ui,sans-serif;margin:24px;line-height:1.4}
  .grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:16px}
  .card{border:1px solid #ddd;padding:8px;border-radius:8px}
  img{max-width:100%;height:auto;display:block;margin:auto}
</style>
<h1>ドット絵練習ギャラリー</h1>
<p>このページは scripts/make_week_summary.sh により自動生成されました。</p>
<div class="grid">
HTML

for year in ${GALLERY}/*; do
  [ -d "$year" ] || continue
  y="$(basename "$year")"
  echo "<h2>${y}</h2>" >> "${DOCS}/index.html"
  echo '<div class="grid">' >> "${DOCS}/index.html"
  for item in "$year"/*; do
    [ -d "$item" ] || continue
    name="$(basename "$item")"
    png="${item}/preview.png"
    gif="${item}/anim.gif"
    echo '<div class="card">' >> "${DOCS}/index.html"
    [ -f "$png" ] && echo "<img src="../gallery/${y}/${name}/preview.png" alt="${name}">" >> "${DOCS}/index.html"
    [ -f "$gif" ] && echo "<p><a href="../gallery/${y}/${name}/anim.gif">アニメーションを見る</a></p>" >> "${DOCS}/index.html"
    echo "<p>${name}</p>" >> "${DOCS}/index.html"
    echo '</div>' >> "${DOCS}/index.html"
  done
  echo '</div>' >> "${DOCS}/index.html"
done

echo "</div>" >> "${DOCS}/index.html"
echo "index.html を生成しました"
