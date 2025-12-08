@echo off
echo ====================================
echo  SIMAK - Complete Setup
echo ====================================
echo.

echo [Step 1/3] Installing dependencies...
echo.
call install-deps.bat
if errorlevel 1 (
    echo ERROR: Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo.
echo [Step 2/3] Generating proto files...
echo.
call generate-proto.bat
if errorlevel 1 (
    echo ERROR: Failed to generate proto files
    echo Make sure protoc is installed. Run: install-protoc.ps1
    pause
    exit /b 1
)

echo.
echo.
echo [Step 3/3] Verifying setup...
echo.

:: Check proto files
if exist "student-service\proto\student.pb.go" (
    echo [OK] Student proto files generated
) else (
    echo [FAIL] Student proto files missing
    pause
    exit /b 1
)

if exist "hrm-service\proto\hrm.pb.go" (
    echo [OK] HRM proto files generated
) else (
    echo [FAIL] HRM proto files missing
    pause
    exit /b 1
)

if exist "api-gateway\proto\student\student.pb.go" (
    echo [OK] API Gateway proto files generated
) else (
    echo [FAIL] API Gateway proto files missing
    pause
    exit /b 1
)

echo.
echo ====================================
echo  Setup Complete!
echo ====================================
echo.
echo Next steps:
echo   1. Make sure MySQL is running
echo   2. Database schemas are created
echo   3. Update .env file with your DB credentials
echo.
echo To start services, open 3 terminals:
echo   Terminal 1: run-student.bat
echo   Terminal 2: run-hrm.bat
echo   Terminal 3: run-gateway.bat
echo.
pause
