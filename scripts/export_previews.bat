@echo off
REM ==============================
REM export_previews.bat
REM Export one .ase/.aseprite to PNG/GIF previews
REM Usage:
REM   export_previews.bat "works\2025\2025-10-27_apple_16x16_gb4.aseprite"
REM ==============================

setlocal EnableExtensions EnableDelayedExpansion

if "%~1"=="" (
  echo Usage: export_previews.bat "path\to\file.aseprite"
  exit /b 1
)

set "SRC=%~1"
if not exist "%SRC%" (
  echo File not found: %SRC%
  exit /b 1
)

for %%A in ("%SRC%") do set "BASENAME=%%~nA"
REM Try to infer YEAR from the first 4 digits of the basename (e.g., 2025-10-27_*)
set "YEAR=%BASENAME:~0,4%"
for /f "delims=0123456789" %%Z in ("%YEAR%") do set "YEAR="
if "%YEAR%"=="" (
  for /f "tokens=1-3 delims=/.- " %%Y in ('echo %DATE%') do set "YEAR=%%Z"
)

set "OUTDIR=gallery\%YEAR%\%BASENAME%"
if not exist "%OUTDIR%" mkdir "%OUTDIR%"

echo Exporting PNG...
aseprite -b "%SRC%" --flatten --save-as "%OUTDIR%\preview.png"

echo Exporting GIF (if multi-frame)...
aseprite -b "%SRC%" --save-as "%OUTDIR%\anim.gif"

echo Done: %OUTDIR%
exit /b 0
