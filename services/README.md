# SIMAK Microservices - Go Fiber + gRPC

Sistem Informasi Manajemen Akademik Kampus dengan arsitektur microservices.

## 🏗️ Arsitektur

```
Frontend (React/Vue)
        ↓ REST API
   API Gateway (Fiber)
        ↓ gRPC
   ┌────┴────┐
   ↓         ↓
Student    HRM
Service   Service
   ↓         ↓
  MySQL   MySQL
```

## 📦 Services

1. **API Gateway** - Port 8080 (Fiber REST API)
   - Authentication (JWT)
   - Rate Limiting
   - CORS
   - gRPC Client

2. **Student Service** - Port 50051 (gRPC)
   - CRUD Mahasiswa
   - Database: simak_student

3. **HRM Service** - Port 50052 (gRPC)
   - CRUD Dosen
   - Database: simak_hrm

## 🚀 Quick Start

### Prerequisites
- Go 1.21+
- MySQL 8.0+
- Protocol Buffer Compiler (protoc)
- Make (optional)

### 1. Setup Database
Jalankan SQL schema yang sudah ada:
```bash
cd ../sql/refactored
mysql -u root -p < deploy_all.bat
mysql -u root -p < sample_data.sql
```

### 2. Install Dependencies
```bash
# Install protoc-gen-go plugins
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

### 3. Environment Setup
```bash
cp .env.example .env
# Edit .env dengan konfigurasi database Anda
```

### 4. Generate Proto Files
```bash
make proto
# atau manual:
# protoc --go_out=. --go-grpc_out=. proto/*.proto
```

### 5. Run Services

**Terminal 1 - Student Service:**
```bash
cd student-service
go run cmd/main.go
```

**Terminal 2 - HRM Service:**
```bash
cd hrm-service
go run cmd/main.go
```

**Terminal 3 - API Gateway:**
```bash
cd api-gateway
go run cmd/main.go
```

## 📡 API Endpoints

### Students API
```
POST   /api/v1/students          - Create student
GET    /api/v1/students          - List students (pagination)
GET    /api/v1/students/:id      - Get student by ID
PUT    /api/v1/students/:id      - Update student
DELETE /api/v1/students/:id      - Delete student
```

### Dosen API
```
POST   /api/v1/dosen             - Create dosen
GET    /api/v1/dosen             - List dosen (pagination)
GET    /api/v1/dosen/:id         - Get dosen by ID
PUT    /api/v1/dosen/:id         - Update dosen
DELETE /api/v1/dosen/:id         - Delete dosen
```

### Health Check
```
GET    /health                   - Gateway health
GET    /health/student           - Student service health
GET    /health/hrm               - HRM service health
```

## 🧪 Testing

### Test Student API
```bash
# Create student
curl -X POST http://localhost:8080/api/v1/students \
  -H "Content-Type: application/json" \
  -d '{
    "nama_mahasiswa": "Budi Santoso",
    "jenis_kelamin": "L",
    "tempat_lahir": "Jakarta",
    "tanggal_lahir": "2005-01-15",
    "id_agama": 1,
    "nik": "3201011501050001",
    "email_pribadi": "budi@example.com",
    "telepon_seluler": "081234567890"
  }'

# Get all students
curl http://localhost:8080/api/v1/students?page=1&page_size=10

# Get student by ID
curl http://localhost:8080/api/v1/students/1
```

### Test Dosen API
```bash
# Create dosen
curl -X POST http://localhost:8080/api/v1/dosen \
  -H "Content-Type: application/json" \
  -d '{
    "nidn": "0101019001",
    "nama_dosen": "Dr. Ahmad Wijaya",
    "gelar_depan": "Dr.",
    "gelar_belakang": "M.Kom",
    "jenis_kelamin": "L",
    "tempat_lahir": "Bandung",
    "tanggal_lahir": "1990-01-01",
    "id_agama": 1,
    "nik": "3201011901900001",
    "email_institusi": "ahmad.wijaya@kampus.ac.id",
    "telepon_seluler": "081234567891"
  }'

# Get all dosen
curl http://localhost:8080/api/v1/dosen?page=1&page_size=10
```

## 🛠️ Development

### Project Structure
```
services/
├── proto/                    # Protocol Buffer definitions
│   ├── student.proto
│   └── hrm.proto
├── api-gateway/             # REST API Gateway
│   ├── cmd/
│   ├── internal/
│   │   ├── handler/        # HTTP handlers
│   │   ├── middleware/     # JWT, CORS, etc
│   │   └── client/         # gRPC clients
│   └── config/
├── student-service/         # Student gRPC Service
│   ├── cmd/
│   ├── internal/
│   │   ├── grpc/          # gRPC server
│   │   ├── repository/    # Database layer
│   │   └── service/       # Business logic
│   └── config/
└── hrm-service/            # HRM gRPC Service
    └── (same structure)
```

### Make Commands
```bash
make proto        # Generate proto files
make run-all      # Run all services
make test         # Run tests
make build        # Build all services
make clean        # Clean build artifacts
```

## 🐳 Docker (Coming Soon)
```bash
docker-compose up -d
```

## 📝 License
MIT

## 👥 Contributors
STT Wastukancana Team
