@echo off
REM Double-click to open the interactive menu, or pass args: run.bat genshin watch --validate
cd /d "%~dp0"
REM pick one interpreter first, so a normal error is shown once instead of hidden and re-run
py -3 --version >nul 2>&1
if errorlevel 1 (
  python gacha_link.py %*
) else (
  py -3 gacha_link.py %*
)
