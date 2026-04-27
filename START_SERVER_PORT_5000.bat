@echo off
title AUWCMSJ Server - Port 5000
color 0A
echo ========================================
echo     AUWCMSJ SERVER STARTUP
echo ========================================
echo.
echo Starting server on PORT 5000...
echo.
cd /d "C:\Users\kn\Desktop\project\dashbaord"
node server.js
echo.
echo Server stopped. Press any key to exit.
pause >nul
