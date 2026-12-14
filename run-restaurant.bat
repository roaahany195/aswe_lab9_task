@echo off
cd /d "%~dp0restaurant-service"
echo Starting Restaurant Service on http://localhost:8081
call "%~dp0mvnw.cmd" spring-boot:run
pause
