@echo off
cd /d "%~dp0orders-service"
echo Starting Orders Service on http://localhost:8082
call "%~dp0mvnw.cmd" spring-boot:run
pause
