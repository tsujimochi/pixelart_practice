@echo off
REM ==============================
REM export_all.bat
REM Export all .ase/.aseprite under works\
REM ==============================

setlocal EnableExtensions EnableDelayedExpansion

if not exist "works" (
  echo Folder "works" not found. Run from repo root.
  exit /b 1
)

for /r "works" %%F in (*.ase *.aseprite) do (
  echo Exporting: %%F
  call scripts\export_previews.bat "%%F"
)

echo All exports complete.
exit /b 0
