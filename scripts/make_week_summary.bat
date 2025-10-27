@echo off
REM ==============================
REM make_week_summary.bat
REM Build simple HTML gallery at docs\index.html
REM ==============================

setlocal EnableExtensions EnableDelayedExpansion

set "DOCS=docs"
set "GALLERY=gallery"
if not exist "%DOCS%" mkdir "%DOCS%"

(
echo ^<!doctype html^>
echo ^<meta charset="utf-8"^>
echo ^<title^>Pixel Practice Gallery^</title^>
echo ^<style^>
echo body{font-family:system-ui,sans-serif;margin:24px;line-height:1.4;}
echo .grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(200px,1fr));gap:16px;}
echo .card{border:1px solid #ddd;padding:8px;border-radius:8px;}
echo img{max-width:100%%;height:auto;display:block;margin:auto;}
echo a{text-decoration:none;color:#0366d6;}
echo ^</style^>
echo ^<h1^>Pixel Practice Gallery^</h1^>
) > "%DOCS%\index.html"

for /d %%Y in ("%GALLERY%\*") do (
  echo ^<h2^>%%~nY^</h2^> >> "%DOCS%\index.html"
  echo ^<div class="grid"^> >> "%DOCS%\index.html"
  for /d %%I in ("%%Y\*") do (
    set "NAME=%%~nI"
    echo ^<div class="card"^> >> "%DOCS%\index.html"
    if exist "%%I\preview.png" (
      echo ^<img src="../gallery/%%~nY/!NAME!/preview.png" alt="!NAME!"^> >> "%DOCS%\index.html"
    )
    if exist "%%I\anim.gif" (
      echo ^<p^>^<a href="../gallery/%%~nY/!NAME!/anim.gif"^>Animation^</a^>^</p^> >> "%DOCS%\index.html"
    )
    echo ^<p^>!NAME!^</p^> >> "%DOCS%\index.html"
    echo ^</div^> >> "%DOCS%\index.html"
  )
  echo ^</div^> >> "%DOCS%\index.html"
)

echo ^</div^> >> "%DOCS%\index.html"
echo Wrote %DOCS%\index.html
exit /b 0
