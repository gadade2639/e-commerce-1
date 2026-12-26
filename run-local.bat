@echo off
cd /d "%~dp0"
if not exist .env.local copy .env.example .env.local >nul
echo Installing project dependencies...
npm install
if errorlevel 1 (
  echo Dependency installation failed. Check your internet connection and Node.js version.
  pause
  exit /b 1
)
echo Starting MRUDGANDH development server...
npm run dev
pause
