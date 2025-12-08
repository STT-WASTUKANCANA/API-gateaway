@echo off
echo Starting HRM Service...
cd hrm-service

echo Checking dependencies...
go mod download
go mod tidy

echo.
if not exist "proto\hrm.pb.go" (
    echo ERROR: Proto files not found!
    echo Please run generate-proto.bat first
    echo.
    pause
    exit /b 1
)

echo Starting service on port 50052...
go run cmd/main.go
