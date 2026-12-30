@echo off
rem Starts the shop on Windows. Double-click this file.
rem It also repairs a half-finished install (the "Cannot find module pg" error).
cd /d "%~dp0"
where node >nul 2>nul || (echo Node.js is not installed. Install the LTS version from https://nodejs.org and try again. & pause & exit /b 1)
if not exist node_modules\pg\lib\index.js (
  echo Installing the packages. This can take a few minutes, please wait...
  if exist node_modules rmdir /s /q node_modules
  call npm cache clean --force >nul 2>nul
  call npm install --no-audit --no-fund
)
if not exist node_modules\pg\lib\index.js (
  echo.
  echo The install did not finish. Move this folder to C:\hanumanta-store, add it to your antivirus exclusions, and run this file again.
  pause
  exit /b 1
)
echo Starting the shop at http://localhost:3000 ...
call npm start
pause
