@echo off
echo Starting API Gateway...
cd api-gateway

echo Checking dependencies...
go mod download
go mod tidy

echo.
if not exist "proto\student\student.pb.go" (
    echo ERROR: Proto files not found!
    echo Please run generate-proto.bat first
    echo.
    pause
    exit /b 1
)

echo Starting gateway on port 8080...
go run cmd/main.go
