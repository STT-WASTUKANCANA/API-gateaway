# 🚀 SIMAK Microservices - Step by Step Setup & Run Guide

## 📋 Prerequisites

Pastikan sudah terinstall:
- ✅ **Go 1.21+** - `go version`
- ✅ **MySQL 8.0+** - `mysql --version`
- ✅ **Protocol Buffer Compiler (protoc)** - `protoc --version`
- ✅ **Git** (optional)

---

## 🔧 Step 1: Install Protocol Buffer Compiler (protoc)

### Cara 1: Manual Download
1. Download dari: https://github.com/protocolbuffers/protobuf/releases
2. Pilih file Windows: `protoc-XX.X-win64.zip`
3. Extract ke `C:\protoc`
4. Tambahkan `C:\protoc\bin` ke System PATH

### Cara 2: Otomatis dengan PowerShell (Recommended)
```powershell
# Buka PowerShell as Administrator
cd C:\File\Backend\API\services
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\install-protoc.ps1
```

### Verify Installation
```cmd
protoc --version
```
Output: `libprotoc 25.1` (atau versi lain)

---

## 🔧 Step 2: Install Go Proto Plugins

```cmd
go install google.golang.org/protobuf/cmd/protoc-gen-go@latest
go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest
```

### Verify Installation
```cmd
where protoc-gen-go
where protoc-gen-go-grpc
```

Jika tidak ditemukan, tambahkan Go bin ke PATH:
```cmd
set PATH=%PATH%;%USERPROFILE%\go\bin
```

---

## 🗄️ Step 3: Setup Database MySQL

### 3.1. Start MySQL Server
Pastikan MySQL server sudah running:
```cmd
# Check MySQL status
mysql --version

# Login ke MySQL
mysql -u root -p
```

### 3.2. Create Databases & Tables

**Option 1: Manual via MySQL Prompt**
```sql
-- Login dulu
mysql -u root -p

-- Jalankan schema files
SOURCE C:/File/Backend/API/sql/refactored/01_masterdata_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/02_hrm_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/03_student_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/04_academic_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/05_enrollment_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/06_mbkm_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/07_lms_schema.sql;
SOURCE C:/File/Backend/API/sql/refactored/08_support_schema.sql;

-- Insert sample data
SOURCE C:/File/Backend/API/sql/refactored/sample_data.sql;

-- Verify
SHOW DATABASES LIKE 'simak_%';
USE simak_student;
SELECT COUNT(*) FROM students;
USE simak_hrm;
SELECT COUNT(*) FROM dosen;
```

**Option 2: Via Command Line**
```cmd
cd C:\File\Backend\API\sql\refactored

mysql -u root -p < 01_masterdata_schema.sql
mysql -u root -p < 02_hrm_schema.sql
mysql -u root -p < 03_student_schema.sql
mysql -u root -p < 04_academic_schema.sql
mysql -u root -p < 05_enrollment_schema.sql
mysql -u root -p < 06_mbkm_schema.sql
mysql -u root -p < 07_lms_schema.sql
mysql -u root -p < 08_support_schema.sql
mysql -u root -p < sample_data.sql
```

### 3.3. Verify Database Installation
```sql
mysql -u root -p

-- Check databases created
SHOW DATABASES LIKE 'simak_%';

-- Should show:
-- simak_academic
-- simak_enrollment
-- simak_hrm
-- simak_lms
-- simak_masterdata
-- simak_mbkm
-- simak_student
-- simak_support

-- Check sample data
USE simak_student;
SELECT * FROM students LIMIT 5;

USE simak_hrm;
SELECT * FROM dosen LIMIT 5;

EXIT;
```

---

## ⚙️ Step 4: Configure Environment Variables

### 4.1. Edit `.env` File
```cmd
cd C:\File\Backend\API\services
notepad .env
```

### 4.2. Update Database Credentials
```env
# Database Configuration
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=YOUR_MYSQL_PASSWORD_HERE
DB_NAME_STUDENT=simak_student
DB_NAME_HRM=simak_hrm

# Service Ports
STUDENT_SERVICE_PORT=50051
HRM_SERVICE_PORT=50052
API_GATEWAY_PORT=8080

# JWT Configuration
JWT_SECRET=your-super-secret-key-change-this-in-production
JWT_EXPIRY=24h

# gRPC Configuration
STUDENT_SERVICE_HOST=localhost:50051
HRM_SERVICE_HOST=localhost:50052

# Environment
ENV=development
LOG_LEVEL=debug

# CORS
CORS_ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5173
```

**PENTING:** Ganti `YOUR_MYSQL_PASSWORD_HERE` dengan password MySQL Anda!

---

## 📦 Step 5: Install Dependencies & Generate Proto Files

### 5.1. Run Complete Setup (Recommended)
```cmd
cd C:\File\Backend\API\services
setup.bat
```

Script ini akan:
1. ✅ Install Go dependencies untuk semua services
2. ✅ Generate Protocol Buffer files
3. ✅ Verify semua file sudah ter-generate

### 5.2. Manual (Alternative)

**Install Dependencies:**
```cmd
install-deps.bat
```

**Generate Proto Files:**
```cmd
generate-proto.bat
```

### 5.3. Verify Setup
```cmd
# Check proto files generated
dir student-service\proto\*.pb.go
dir hrm-service\proto\*.pb.go
dir api-gateway\proto\student\*.pb.go
dir api-gateway\proto\hrm\*.pb.go
```

Semua command di atas harus menampilkan `.pb.go` files.

---

## 🚀 Step 6: Run Microservices

### Option 1: Manual (3 Terminal Terpisah) - Recommended untuk Development

**Terminal 1 - Student Service:**
```cmd
cd C:\File\Backend\API\services
run-student.bat
```

Output yang diharapkan:
```
Starting Student Service...
Checking dependencies...
Starting service on port 50051...
2025/12/08 10:00:00 Connected to database successfully
2025/12/08 10:00:00 Student Service is running on port 50051
```

**Terminal 2 - HRM Service:**
```cmd
cd C:\File\Backend\API\services
run-hrm.bat
```

Output yang diharapkan:
```
Starting HRM Service...
Checking dependencies...
Starting service on port 50052...
2025/12/08 10:00:00 Connected to database successfully
2025/12/08 10:00:00 HRM Service is running on port 50052
```

**Terminal 3 - API Gateway:**
```cmd
cd C:\File\Backend\API\services
run-gateway.bat
```

Output yang diharapkan:
```
Starting API Gateway...
Checking dependencies...
Starting gateway on port 8080...
2025/12/08 10:00:00 API Gateway is running on port 8080
```

### Option 2: Otomatis (Semua Service Sekaligus)

```cmd
cd C:\File\Backend\API\services
start-all.bat
```

Script ini akan membuka 3 window CMD baru untuk setiap service.

---

## ✅ Step 7: Verify Services Running

### 7.1. Check Health Endpoints

**Buka terminal baru (Terminal 4):**

```cmd
# Gateway health
curl http://localhost:8080/health

# Student service health
curl http://localhost:8080/health/student

# HRM service health
curl http://localhost:8080/health/hrm
```

Expected output:
```json
{"status":"healthy","service":"api-gateway"}
{"status":"healthy","service":"student-service","timestamp":"2025-12-08T10:00:00Z"}
{"status":"healthy","service":"hrm-service","timestamp":"2025-12-08T10:00:00Z"}
```

### 7.2. Test API with Sample Data

**Get All Students:**
```cmd
curl http://localhost:8080/api/v1/students
```

**Get All Dosen:**
```cmd
curl http://localhost:8080/api/v1/dosen
```

---

## 🧪 Step 8: Run Complete API Tests

```cmd
cd C:\File\Backend\API\services
test-api.bat
```

Script ini akan test:
- ✅ Health checks (Gateway, Student Service, HRM Service)
- ✅ Create Student
- ✅ Get All Students
- ✅ Get Student by ID
- ✅ Create Dosen
- ✅ Get All Dosen
- ✅ Get Dosen by ID

---

## 📡 Step 9: Test Individual Endpoints

### Create Student
```cmd
curl -X POST http://localhost:8080/api/v1/students ^
  -H "Content-Type: application/json" ^
  -d "{\"nama_mahasiswa\":\"John Doe\",\"jenis_kelamin\":\"L\",\"tempat_lahir\":\"Jakarta\",\"tanggal_lahir\":\"2005-01-15\",\"id_agama\":1,\"nik\":\"3201011501050001\",\"email_pribadi\":\"john.doe@example.com\",\"telepon_seluler\":\"081234567890\"}"
```

### Get All Students with Pagination
```cmd
curl "http://localhost:8080/api/v1/students?page=1&page_size=10"
```

### Search Students
```cmd
curl "http://localhost:8080/api/v1/students?page=1&page_size=10&search=John"
```

### Get Student by ID
```cmd
curl http://localhost:8080/api/v1/students/1
```

### Update Student
```cmd
curl -X PUT http://localhost:8080/api/v1/students/1 ^
  -H "Content-Type: application/json" ^
  -d "{\"nama_mahasiswa\":\"John Doe Updated\",\"jenis_kelamin\":\"L\",\"tempat_lahir\":\"Jakarta\",\"tanggal_lahir\":\"2005-01-15\",\"id_agama\":1,\"email_pribadi\":\"john.updated@example.com\",\"telepon_seluler\":\"081234567890\"}"
```

### Delete Student (Soft Delete)
```cmd
curl -X DELETE http://localhost:8080/api/v1/students/1
```

### Create Dosen
```cmd
curl -X POST http://localhost:8080/api/v1/dosen ^
  -H "Content-Type: application/json" ^
  -d "{\"nidn\":\"0101019001\",\"nama_dosen\":\"Dr. Ahmad Wijaya\",\"gelar_depan\":\"Dr.\",\"gelar_belakang\":\"M.Kom\",\"jenis_kelamin\":\"L\",\"tempat_lahir\":\"Bandung\",\"tanggal_lahir\":\"1990-01-01\",\"id_agama\":1,\"nik\":\"3201011901900001\",\"email_institusi\":\"ahmad.wijaya@kampus.ac.id\",\"telepon_seluler\":\"081234567891\"}"
```

### Get All Dosen
```cmd
curl "http://localhost:8080/api/v1/dosen?page=1&page_size=10"
```

### Get Dosen by ID
```cmd
curl http://localhost:8080/api/v1/dosen/1
```

---

## 🛑 Step 10: Stop Services

### Cara 1: Individual (di setiap terminal)
Tekan `Ctrl+C` di setiap terminal yang menjalankan service

### Cara 2: Jika pakai start-all.bat
Tutup semua window CMD yang dibuka oleh script

---

## 🔄 Step 11: Restart Services (Setelah Code Changes)

Jika ada perubahan code:

1. **Stop semua services** (Ctrl+C)

2. **Jika ada perubahan proto files:**
   ```cmd
   cd C:\File\Backend\API\services
   generate-proto.bat
   ```

3. **Restart services:**
   ```cmd
   run-student.bat   # Terminal 1
   run-hrm.bat       # Terminal 2
   run-gateway.bat   # Terminal 3
   ```

---

## ⚠️ Troubleshooting

### Problem 1: "protoc: command not found"
**Solusi:**
```cmd
# Install protoc
.\install-protoc.ps1

# Atau manual download dan add to PATH
set PATH=%PATH%;C:\protoc\bin
```

### Problem 2: "Access denied for user 'root'@'localhost'"
**Solusi:**
- Check password di `.env` file
- Pastikan MySQL server running
- Test login manual: `mysql -u root -p`

### Problem 3: "cannot find package"
**Solusi:**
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

### Problem 4: "Port already in use"
**Solusi:**
```cmd
# Check port usage
netstat -ano | findstr :50051
netstat -ano | findstr :50052
netstat -ano | findstr :8080

# Kill process by PID
taskkill /PID <PID> /F

# Atau ubah port di .env
```

### Problem 5: "Database connection refused"
**Solusi:**
```cmd
# Check MySQL running
mysql -u root -p

# Check database exists
SHOW DATABASES LIKE 'simak_%';

# Check .env configuration
DB_HOST=localhost
DB_PORT=3306
```

### Problem 6: Proto files not found
**Solusi:**
```cmd
# Re-generate proto files
cd C:\File\Backend\API\services
generate-proto.bat

# Verify
dir student-service\proto\*.pb.go
dir hrm-service\proto\*.pb.go
dir api-gateway\proto\student\*.pb.go
```

---

## 📊 Architecture Overview

```
Frontend (React/Vue/etc)
        ↓
   HTTP/REST API
        ↓
┌───────────────────────┐
│   API Gateway (Fiber) │  :8080
│   - REST Endpoints    │
│   - CORS, Auth        │
│   - gRPC Clients      │
└───────┬───────────────┘
        │
        │ gRPC
        │
    ┌───┴────┐
    ↓        ↓
┌─────────┐ ┌─────────┐
│ Student │ │   HRM   │
│ Service │ │ Service │
│  :50051 │ │  :50052 │
└────┬────┘ └────┬────┘
     │           │
     ↓           ↓
 ┌────────┐ ┌────────┐
 │ simak_ │ │ simak_ │
 │student │ │  hrm   │
 └────────┘ └────────┘
   MySQL      MySQL
```

---

## 🎯 Quick Command Reference

| Action | Command |
|--------|---------|
| **Complete Setup** | `setup.bat` |
| **Generate Proto** | `generate-proto.bat` |
| **Install Dependencies** | `install-deps.bat` |
| **Run Student Service** | `run-student.bat` |
| **Run HRM Service** | `run-hrm.bat` |
| **Run API Gateway** | `run-gateway.bat` |
| **Run All Services** | `start-all.bat` |
| **Test APIs** | `test-api.bat` |
| **Health Check** | `curl http://localhost:8080/health` |
| **Get Students** | `curl http://localhost:8080/api/v1/students` |
| **Get Dosen** | `curl http://localhost:8080/api/v1/dosen` |

---

## ✅ Final Checklist

Sebelum development:
- [ ] Go 1.21+ installed
- [ ] MySQL 8.0+ installed & running
- [ ] protoc installed & in PATH
- [ ] Go proto plugins installed
- [ ] Databases created (8 databases: simak_*)
- [ ] Sample data inserted
- [ ] .env configured with correct password
- [ ] Dependencies installed (`install-deps.bat`)
- [ ] Proto files generated (`generate-proto.bat`)
- [ ] All 3 services running
- [ ] Health checks passing
- [ ] Test API successful

---

## 🎉 Success!

Jika semua step di atas berhasil, Anda sekarang memiliki:
- ✅ **3 Microservices** running (Student, HRM, Gateway)
- ✅ **8 MySQL Databases** dengan sample data
- ✅ **REST API** available di port 8080
- ✅ **gRPC Communication** antar services
- ✅ **Ready untuk Development**

**Next Steps:**
- Develop frontend (React/Vue/Angular)
- Add authentication & authorization
- Add more services (Academic, Enrollment, etc.)
- Deploy to production

**Happy Coding! 🚀**
