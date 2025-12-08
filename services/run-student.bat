@echo off
echo Starting Student Service...
cd student-service

echo Checking dependencies...
go mod download
go mod tidy

echo.
if not exist "proto\student.pb.go" (
    echo ERROR: Proto files not found!
    echo Please run generate-proto.bat first
    echo.
    pause
    exit /b 1
)

echo Starting service on port 50051...
go run cmd/main.go
