@echo off
title AUWCMSJ Server Status Check
color 0A
echo ========================================
echo     Checking Server Status
echo ========================================
echo.
echo Checking if server is running on port 5000...
netstat -an | findstr ":5000"
if %ERRORLEVEL% EQU 0 (
    echo ✅ Server is RUNNING on port 5000
    echo.
    echo Testing server connectivity...
    powershell -Command "try { $response = Invoke-WebRequest -Uri 'http://localhost:5000/api/login' -Method POST -Body '{\"studentId\":\"ADMIN001\",\"password\":\"admin123\"}' -Timeout 5; $response.StatusCode } catch { $_ }" 2>nul
    if %response% EQU 200 (
        echo ✅ Server is RESPONDING correctly
    ) else (
        echo ❌ Server connection FAILED
    )
) else (
    echo ❌ Server is NOT running on port 5000
    echo.
    echo To start server, run: START_SERVER_PORT_5000.bat
)
echo.
echo Press any key to exit...
pause >nul
