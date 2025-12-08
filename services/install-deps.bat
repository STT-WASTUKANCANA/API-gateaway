@echo off
echo Installing Go dependencies for all services...

echo.
echo [1/3] Installing Student Service dependencies...
cd student-service
go mod download
cd ..

echo [2/3] Installing HRM Service dependencies...
cd hrm-service
go mod download
cd ..

echo [3/3] Installing API Gateway dependencies...
cd api-gateway
go mod download
cd ..

echo.
echo ✓ All dependencies installed successfully!
echo.
pause
