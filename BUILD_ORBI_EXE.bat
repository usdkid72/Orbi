@echo off
title Build Orbi Windows Installer
echo.
echo  BUILDING ORBI WINDOWS APP
echo  -------------------------
echo.
where node >nul 2>nul
if errorlevel 1 (
  echo Node.js is required. Install the LTS version from https://nodejs.org
  pause
  exit /b 1
)
call npm install
if errorlevel 1 (
  echo Dependency installation failed.
  pause
  exit /b 1
)
call npm run dist
if errorlevel 1 (
  echo Build failed. Check the messages above.
  pause
  exit /b 1
)
echo.
echo Finished. Your Windows installer is in the dist folder.
pause
