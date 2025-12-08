# SIMAK Microservices - Complete Project Documentation

## 📦 Project Structure

```
services/
│
├── proto/                              # Protocol Buffer Definitions
│   ├── student.proto                   # Student service contract
│   └── hrm.proto                       # HRM service contract
│
├── student-service/                    # Student Microservice (gRPC)
│   ├── cmd/
│   │   └── main.go                     # Service entry point
│   ├── config/
│   │   └── config.go                   # Configuration & DB connection
│   ├── internal/
│   │   ├── repository/
│   │   │   └── student_repository.go   # Database operations
│   │   └── service/
│   │       └── student_service.go      # gRPC service implementation
│   ├── proto/                          # Generated proto files (auto-generated)
│   └── go.mod                          # Go module definition
│
├── hrm-service/                        # HRM Microservice (gRPC)
│   ├── cmd/
│   │   └── main.go                     # Service entry point
│   ├── config/
│   │   └── config.go                   # Configuration & DB connection
│   ├── internal/
│   │   ├── repository/
│   │   │   └── dosen_repository.go     # Database operations
│   │   └── service/
│   │       └── hrm_service.go          # gRPC service implementation
│   ├── proto/                          # Generated proto files (auto-generated)
│   └── go.mod                          # Go module definition
│
├── api-gateway/                        # API Gateway (Fiber REST)
│   ├── cmd/
│   │   └── main.go                     # Gateway entry point
│   ├── config/
│   │   └── config.go                   # Configuration
│   ├── internal/
│   │   ├── client/
│   │   │   ├── student_client.go       # gRPC client for Student Service
│   │   │   └── hrm_client.go           # gRPC client for HRM Service
│   │   ├── handler/
│   │   │   ├── student_handler.go      # REST handlers for students
│   │   │   └── dosen_handler.go        # REST handlers for dosen
│   │   └── middleware/
│   │       └── error_handler.go        # Error handling middleware
│   ├── proto/                          # Generated proto files (auto-generated)
│   └── go.mod                          # Go module definition
│
├── .env                                # Environment configuration
├── .env.example                        # Environment template
├── .gitignore                          # Git ignore rules
├── Makefile                            # Make commands (Linux/Mac)
├── generate-proto.bat                  # Generate proto files (Windows)
├── install-deps.bat                    # Install dependencies (Windows)
├── run-student.bat                     # Run Student Service (Windows)
├── run-hrm.bat                         # Run HRM Service (Windows)
├── run-gateway.bat                     # Run API Gateway (Windows)
├── test-api.bat                        # Test all APIs (Windows)
├── README.md                           # Main documentation
└── QUICKSTART.md                       # Quick start guide
```

## 🏗️ Architecture

### Communication Flow
```
┌──────────────┐
│   Frontend   │
│  React/Vue   │
└──────┬───────┘
       │ HTTP/REST
       ▼
┌──────────────────────────────────────┐
│         API Gateway (Fiber)          │
│  - REST API Endpoints                │
│  - CORS, Rate Limiting               │
│  - Error Handling                    │
│  - gRPC Client Management            │
└──────┬───────────────────────────────┘
       │ gRPC
       ▼
┌──────────────────────┬──────────────────────┐
│  Student Service     │   HRM Service        │
│  - gRPC Server       │   - gRPC Server      │
│  - Repository Layer  │   - Repository Layer │
│  - Business Logic    │   - Business Logic   │
└──────┬───────────────┴──────┬───────────────┘
       │                      │
       │ MySQL                │ MySQL
       ▼                      ▼
┌──────────────┐      ┌──────────────┐
│simak_student │      │  simak_hrm   │
└──────────────┘      └──────────────┘
```

## 🔧 Technology Stack

### Backend
- **Language**: Go 1.21+
- **Web Framework**: Fiber v2 (API Gateway)
- **RPC Framework**: gRPC
- **Database**: MySQL 8.0+
- **Protocol**: Protocol Buffers v3

### Libraries
- **gofiber/fiber** - High-performance web framework
- **google.golang.org/grpc** - gRPC framework
- **google.golang.org/protobuf** - Protocol Buffers
- **go-sql-driver/mysql** - MySQL driver
- **joho/godotenv** - Environment variable management

## 📊 Database Schema

### Student Service (simak_student)
- `students` - Student master data
- `student_registrations` - Student enrollment records

### HRM Service (simak_hrm)
- `dosen` - Lecturer/faculty data
- `staff` - Staff data

## 🚀 Setup Instructions

### 1. Prerequisites
```
✓ Go 1.21 or higher
✓ MySQL 8.0 or higher
✓ Protocol Buffer Compiler (protoc)
✓ curl (for testing)
```

### 2. Install Go Plugins
```cmd
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

### 3. Setup Database
```cmd
cd ..\sql\refactored
:: Run all schema files
mysql -u root -p < 01_masterdata_schema.sql
mysql -u root -p < 02_hrm_schema.sql
mysql -u root -p < 03_student_schema.sql
:: ... etc
mysql -u root -p < sample_data.sql
```

### 4. Configure Environment
```cmd
cd services
copy .env.example .env
:: Edit .env with your database credentials
```

### 5. Install Dependencies
```cmd
install-deps.bat
```

### 6. Generate Proto Files
```cmd
generate-proto.bat
```

### 7. Run Services

Open 3 terminal windows:

**Terminal 1:**
```cmd
run-student.bat
```

**Terminal 2:**
```cmd
run-hrm.bat
```

**Terminal 3:**
```cmd
run-gateway.bat
```

### 8. Test APIs
```cmd
test-api.bat
```

## 📡 API Reference

### Student Endpoints

#### Create Student
```http
POST /api/v1/students
Content-Type: application/json

{
  "nama_mahasiswa": "John Doe",
  "jenis_kelamin": "L",
  "tempat_lahir": "Jakarta",
  "tanggal_lahir": "2005-01-15",
  "id_agama": 1,
  "nik": "3201011501050001",
  "email_pribadi": "john@example.com",
  "telepon_seluler": "081234567890"
}
```

#### List Students
```http
GET /api/v1/students?page=1&page_size=10&search=john
```

#### Get Student
```http
GET /api/v1/students/:id
```

#### Update Student
```http
PUT /api/v1/students/:id
Content-Type: application/json

{
  "nama_mahasiswa": "John Doe Updated",
  "jenis_kelamin": "L",
  ...
}
```

#### Delete Student
```http
DELETE /api/v1/students/:id
```

### Dosen Endpoints

#### Create Dosen
```http
POST /api/v1/dosen
Content-Type: application/json

{
  "nidn": "0101019001",
  "nama_dosen": "Dr. Ahmad Wijaya",
  "gelar_depan": "Dr.",
  "gelar_belakang": "M.Kom",
  "jenis_kelamin": "L",
  "tempat_lahir": "Bandung",
  "tanggal_lahir": "1990-01-01",
  "id_agama": 1,
  "nik": "3201011901900001",
  "email_institusi": "ahmad@kampus.ac.id",
  "telepon_seluler": "081234567891"
}
```

#### List Dosen
```http
GET /api/v1/dosen?page=1&page_size=10&search=ahmad
```

#### Get Dosen
```http
GET /api/v1/dosen/:id
```

#### Update Dosen
```http
PUT /api/v1/dosen/:id
```

#### Delete Dosen
```http
DELETE /api/v1/dosen/:id
```

### Health Check
```http
GET /health                 # Gateway health
GET /health/student         # Student service health
GET /health/hrm             # HRM service health
```

## 🔐 Security Features

### Implemented
- CORS configuration
- Error handling middleware
- Input validation via Protocol Buffers
- Soft delete (is_active flag)

### TODO
- JWT Authentication
- API Key validation
- Rate limiting per client
- Request logging
- Audit trail

## 📈 Performance Considerations

### Current Implementation
- Connection pooling in MySQL driver
- gRPC for efficient inter-service communication
- Fiber framework (3-5x faster than Express.js)
- Pagination for list endpoints

### Future Optimizations
- Redis caching layer
- Database read replicas
- gRPC connection pooling
- Request batching
- CDN for static assets

## 🐛 Troubleshooting

### Common Issues

**1. Proto generation fails**
```cmd
:: Make sure protoc is installed
protoc --version

:: Install Go plugins
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest

:: Add to PATH
set PATH=%PATH%;%USERPROFILE%\go\bin
```

**2. Database connection error**
```
Check .env file:
- DB_HOST=localhost
- DB_PORT=3306
- DB_USER=root
- DB_PASSWORD=your_password
- DB_NAME_STUDENT=simak_student
- DB_NAME_HRM=simak_hrm
```

**3. Port already in use**
```
Change ports in .env:
- STUDENT_SERVICE_PORT=50051
- HRM_SERVICE_PORT=50052
- API_GATEWAY_PORT=8080
```

**4. Module not found errors**
```cmd
cd student-service
go mod tidy
go mod download

cd ..\hrm-service
go mod tidy
go mod download

cd ..\api-gateway
go mod tidy
go mod download
```

## 🔄 Development Workflow

### Adding New Service

1. Create proto definition in `proto/`
2. Generate proto files: `generate-proto.bat`
3. Create service directory structure
4. Implement repository layer
5. Implement service layer (gRPC)
6. Add client in API Gateway
7. Add HTTP handlers in API Gateway
8. Update routes in `api-gateway/cmd/main.go`

### Adding New Endpoint

1. Update proto file
2. Regenerate proto files
3. Implement in service layer
4. Add handler in API Gateway
5. Add route
6. Test with `test-api.bat`

## 📝 Code Style Guide

### Go Conventions
- Use `gofmt` for formatting
- Follow standard Go project layout
- Use meaningful variable names
- Add comments for exported functions
- Handle errors explicitly

### Naming Conventions
- **Packages**: lowercase, single word
- **Files**: snake_case.go
- **Types**: PascalCase
- **Functions**: PascalCase (exported), camelCase (private)
- **Variables**: camelCase
- **Constants**: SCREAMING_SNAKE_CASE or PascalCase

## 🧪 Testing

### Unit Tests (TODO)
```cmd
cd student-service
go test ./...

cd ..\hrm-service
go test ./...

cd ..\api-gateway
go test ./...
```

### Integration Tests
```cmd
test-api.bat
```

### Manual Testing with curl
See `test-api.bat` for examples

## 📦 Deployment

### Docker (Coming Soon)
```yaml
# docker-compose.yml
services:
  mysql:
    image: mysql:8.0
  student-service:
    build: ./student-service
  hrm-service:
    build: ./hrm-service
  api-gateway:
    build: ./api-gateway
    ports:
      - "8080:8080"
```

### Production Checklist
- [ ] Change JWT_SECRET in .env
- [ ] Enable HTTPS/TLS
- [ ] Configure firewall rules
- [ ] Set up monitoring (Prometheus + Grafana)
- [ ] Configure log aggregation
- [ ] Set up backup for MySQL
- [ ] Enable auto-scaling
- [ ] Configure CDN
- [ ] Set rate limits
- [ ] Add health checks in load balancer

## 🎯 Roadmap

### Phase 1: Core Services ✅
- [x] Student Service (CRUD)
- [x] HRM Service (CRUD)
- [x] API Gateway
- [x] gRPC Communication
- [x] MySQL Integration

### Phase 2: Authentication & Authorization
- [ ] JWT Authentication
- [ ] Role-based access control
- [ ] API Key management
- [ ] OAuth2 integration

### Phase 3: Additional Services
- [ ] Academic Service
- [ ] Enrollment Service
- [ ] MBKM Service
- [ ] LMS Service
- [ ] Support Service

### Phase 4: Advanced Features
- [ ] Real-time notifications (WebSocket)
- [ ] File upload service (MinIO/S3)
- [ ] Email service (SMTP)
- [ ] Report generation (PDF)
- [ ] Data export (Excel/CSV)

### Phase 5: DevOps & Monitoring
- [ ] Docker containerization
- [ ] Kubernetes orchestration
- [ ] CI/CD pipeline (GitHub Actions)
- [ ] Monitoring (Prometheus + Grafana)
- [ ] Logging (ELK Stack)
- [ ] Tracing (Jaeger)

## 👥 Team & Contributors

- **Project**: SIMAK (Sistem Informasi Manajemen Akademik Kampus)
- **Institution**: STT Wastukancana
- **Architecture**: Microservices with gRPC

## 📄 License

MIT License

---

**Created with**: Go + Fiber + gRPC + MySQL + Protocol Buffers  
**Date**: 2024  
**Version**: 1.0.0
