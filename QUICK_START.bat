@echo off
title AUWCMSJ Server
color 0A
echo ========================================
echo     AUWCMSJ Server Quick Start
echo ========================================
echo.
echo Starting server on port 4000...
echo.
cd /d "C:\Users\kn\Desktop\project"
node dashbaord/server.js
echo.
echo Server stopped. Press any key to exit.
pause >nul
