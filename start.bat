@echo off
chcp 65001 >nul
title Subtitle Studio
cd /d "%~dp0"
start "" "msedge" "http://localhost:8080"
node server.js
pause