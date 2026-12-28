@echo off
chcp 65001 >nul
pwsh -NoProfile -File "%~dp0BlueCaster-C3.ps1" -Mode Stereo
pause
