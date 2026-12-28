@echo off
chcp 65001 >nul
pwsh -NoProfile -ExecutionPolicy Bypass -File "%~dp0BlueCaster-C3.ps1" -Mode Stereo
pause
