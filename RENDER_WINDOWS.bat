@echo off
cd /d "%~dp0"
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is not installed. Install the LTS version from https://nodejs.org , then double-click this file again.
  pause
  exit /b
)
echo Step 1 of 2: installing (first time only, a few minutes)...
call npm install
echo Step 2 of 2: rendering the video (about 10-20 minutes)...
call npx remotion render src/index.ts Final out/snow-falls-upward.mp4 --props=projects/snow-upward/final.json --gl=angle --crf=16 --concurrency=2 --timeout=180000
echo.
echo DONE. Your video is in the "out" folder: snow-falls-upward.mp4
pause
