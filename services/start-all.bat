@echo off
echo ====================================
echo  SIMAK - Start All Services
echo ====================================
echo.
echo WARNING: This will start 3 services in separate windows
echo Make sure you have run setup.bat first!
echo.
pause

echo Starting services...
echo.

:: Start Student Service in new window
start "Student Service - Port 50051" cmd /k "cd /d %~dp0 && run-student.bat"
timeout /t 2 /nobreak > nul

:: Start HRM Service in new window
start "HRM Service - Port 50052" cmd /k "cd /d %~dp0 && run-hrm.bat"
timeout /t 2 /nobreak > nul

:: Start API Gateway in new window
start "API Gateway - Port 8080" cmd /k "cd /d %~dp0 && run-gateway.bat"

echo.
echo ====================================
echo  All Services Started!
echo ====================================
echo.
echo Services are running in separate windows:
echo   - Student Service: http://localhost:50051
echo   - HRM Service: http://localhost:50052
echo   - API Gateway: http://localhost:8080
echo.
echo To test: run test-api.bat
echo.
echo Press any key to exit this window...
pause > nul
