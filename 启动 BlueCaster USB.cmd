@echo off
chcp 65001 >nul
pwsh -NoProfile -File "%~dp0BlueCaster-USB.ps1" -Interactive
