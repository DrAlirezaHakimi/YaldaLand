@echo off
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\fetch-font.ps1"
if errorlevel 1 (
 echo Font setup failed. Check internet access and retry.
 pause
 exit /b 1
)
echo Font setup completed.
pause
