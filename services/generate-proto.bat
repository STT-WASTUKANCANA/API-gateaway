@echo off
echo Generating Protocol Buffer files...

:: Set Go bin path
for /f "tokens=*" %%i in ('go env GOPATH') do set GOPATH=%%i
set PATH=%PATH%;%GOPATH%\bin

:: Check if protoc is available
where protoc >nul 2>&1
if errorlevel 1 (
    echo ERROR: protoc not found in PATH
    echo Please install Protocol Buffer Compiler first
    echo Run: install-protoc.ps1 in PowerShell
    echo.
    pause
    exit /b 1
)

:: Check if Go plugins are available
where protoc-gen-go >nul 2>&1
if errorlevel 1 (
    echo ERROR: protoc-gen-go not found
    echo Installing Go plugins...
    go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
    go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
)

cd proto

echo.
echo [1/4] Generating Student Service proto...
if not exist "..\student-service\proto" mkdir "..\student-service\proto"
protoc --go_out=..\student-service\proto --go_opt=paths=source_relative --go-grpc_out=..\student-service\proto --go-grpc_opt=paths=source_relative student.proto

echo [2/4] Generating HRM Service proto...
if not exist "..\hrm-service\proto" mkdir "..\hrm-service\proto"
protoc --go_out=..\hrm-service\proto --go_opt=paths=source_relative --go-grpc_out=..\hrm-service\proto --go-grpc_opt=paths=source_relative hrm.proto

echo [3/4] Generating API Gateway proto (Student)...
if not exist "..\api-gateway\proto\student" mkdir "..\api-gateway\proto\student"
protoc --go_out=..\api-gateway\proto\student --go_opt=paths=source_relative --go-grpc_out=..\api-gateway\proto\student --go-grpc_opt=paths=source_relative student.proto

echo [4/4] Generating API Gateway proto (HRM)...
if not exist "..\api-gateway\proto\hrm" mkdir "..\api-gateway\proto\hrm"
protoc --go_out=..\api-gateway\proto\hrm --go_opt=paths=source_relative --go-grpc_out=..\api-gateway\proto\hrm --go-grpc_opt=paths=source_relative hrm.proto

cd ..

echo.
echo ✓ Proto files generated successfully!
echo.
pause
