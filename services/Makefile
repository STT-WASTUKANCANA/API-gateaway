.PHONY: proto build run-all clean test

# Generate proto files
proto:
	@echo "Generating proto files..."
	@cd proto && protoc --go_out=../student-service --go-grpc_out=../student-service student.proto
	@cd proto && protoc --go_out=../hrm-service --go-grpc_out=../hrm-service hrm.proto
	@cd proto && protoc --go_out=../api-gateway --go-grpc_out=../api-gateway student.proto
	@cd proto && protoc --go_out=../api-gateway --go-grpc_out=../api-gateway hrm.proto
	@echo "Proto files generated successfully!"

# Build all services
build:
	@echo "Building services..."
	@cd student-service && go build -o bin/student-service cmd/main.go
	@cd hrm-service && go build -o bin/hrm-service cmd/main.go
	@cd api-gateway && go build -o bin/api-gateway cmd/main.go
	@echo "Build completed!"

# Run all services (requires 3 terminals)
run-student:
	@cd student-service && go run cmd/main.go

run-hrm:
	@cd hrm-service && go run cmd/main.go

run-gateway:
	@cd api-gateway && go run cmd/main.go

# Install dependencies
deps:
	@echo "Installing dependencies..."
	@cd student-service && go mod download
	@cd hrm-service && go mod download
	@cd api-gateway && go mod download
	@echo "Dependencies installed!"

# Clean build artifacts
clean:
	@echo "Cleaning..."
	@rm -rf student-service/bin hrm-service/bin api-gateway/bin
	@rm -rf student-service/proto hrm-service/proto api-gateway/proto
	@echo "Clean completed!"

# Run tests
test:
	@echo "Running tests..."
	@cd student-service && go test ./...
	@cd hrm-service && go test ./...
	@cd api-gateway && go test ./...
	@echo "Tests completed!"

# Initialize proto modules
init-proto:
	@echo "Initializing proto modules..."
	@mkdir -p student-service/proto
	@mkdir -p hrm-service/proto
	@mkdir -p api-gateway/proto
	@echo "Proto modules initialized!"
