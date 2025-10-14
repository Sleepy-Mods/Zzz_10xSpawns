@echo off
setlocal

set PS_SCRIPT=%~dp0ApplyServerCaps.ps1

echo Applying 7DTD server caps (zombies=2000, animals=1000, BM count=64, safe zone=0)...
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" %*

if %errorlevel% neq 0 (
  echo Failed to apply caps. Try running this batch as Administrator.
  exit /b %errorlevel%
)

echo Done. Restart the game/server to apply changes.
exit /b 0


