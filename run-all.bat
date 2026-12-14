@echo off
cd /d "%~dp0"

echo Checking Java...
where java >nul 2>nul
if errorlevel 1 (
    echo ERROR: Java was not found. Install JDK 17 or newer first.
    pause
    exit /b 1
)

echo Checking or downloading Maven...
call "%~dp0mvnw.cmd" -version
if errorlevel 1 (
    echo Maven setup failed. See the error above.
    pause
    exit /b 1
)

echo.
echo Starting Restaurant Service...
start "Restaurant Service - 8081" cmd /k ""%~dp0run-restaurant.bat""

timeout /t 3 /nobreak >nul

echo Starting Orders Service...
start "Orders Service - 8082" cmd /k ""%~dp0run-orders.bat""

echo.
echo Two service windows have been opened.
echo Wait until both show that their Spring Boot application has started.
echo Restaurant: http://localhost:8081
echo Orders:     http://localhost:8082
pause
