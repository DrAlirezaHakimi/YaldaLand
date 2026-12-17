@echo off
cd /d "%~dp0"
if not exist "assets\fonts\Vazirmatn-Variable.woff2" powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\fetch-font.ps1"
start "" "%~dp0index.html"
