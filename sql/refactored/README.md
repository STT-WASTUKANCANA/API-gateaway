# 🗄️ SIMAK Database - Microservices Architecture

Folder ini berisi SQL scripts untuk deployment database SIMAK dengan arsitektur microservices (8 services).

## 📁 File Structure

```
refactored/
├── 01_master_data_service.sql    # Master Data Service (19 tables)
├── 02_hrm_service.sql             # HRM Service (13 tables)
├── 03_student_service.sql         # Student Service (13 tables)
├── 04_academic_service.sql        # Academic Service (21 tables)
├── 05_enrollment_service.sql      # Enrollment Service (10 tables)
├── 06_mbkm_service.sql            # MBKM Service (12 tables)
├── 07_lms_service.sql             # LMS Service (12 tables)
├── 08_support_service.sql         # Support Service (15 tables)
├── deploy_all.bat                 # Auto deployment script
├── validate_deployment.bat        # Validation script
├── rollback_all.bat              # Rollback script
└── README.md                      # This file
```

## 🚀 Quick Start

### Option 1: Automatic Deployment (Recommended)

```bash
cd sql\refactored
deploy_all.bat
```

Script ini akan:
- ✅ Deploy semua 8 services secara berurutan
- ✅ Melakukan error checking di setiap step
- ✅ Menampilkan summary hasil deployment
- ✅ Stop jika ada error

### Option 2: Manual Deployment

Jalankan script satu per satu sesuai urutan:

```bash
# 1. Master Data Service (HARUS PERTAMA)
mysql -u root -p < 01_master_data_service.sql

# 2. HRM Service
mysql -u root -p < 02_hrm_service.sql

# 3. Student Service
mysql -u root -p < 03_student_service.sql

# 4. Academic Service
mysql -u root -p < 04_academic_service.sql

# 5. Enrollment Service
mysql -u root -p < 05_enrollment_service.sql

# 6. MBKM Service
mysql -u root -p < 06_mbkm_service.sql

# 7. LMS Service
mysql -u root -p < 07_lms_service.sql

# 8. Support Service
mysql -u root -p < 08_support_service.sql
```

## 📝 Insert Sample Data (for API Development)

Setelah deployment, insert sample data untuk testing API:

```bash
insert_sample_data.bat
```

Script ini akan:
- 🗑️ **TRUNCATE** semua tabel transaksional (menghapus data lama)
- ➕ **INSERT** sample data baru

⚠️ **WARNING:** Script ini akan menghapus semua data existing di tabel-tabel berikut:
- HRM: `dosen`, `staff`
- Student: `students`, `student_registrations`
- Academic: `academic_years`, `semesters`, `study_programs`, `courses`, `curriculums`, `buildings`, `rooms`
- Enrollment: `krs_periods`, `enrollments`, `grades`
- MBKM: `mbkm_periods`, `ref_mbkm_partners`, `mbkm_student_registrations`, `mbkm_activities`
- LMS: `rps_documents`, `course_materials`, `assignments`, `documents`
- Support: `tickets`, `banners`, `api_keys`, `system_logs`

✅ **AMAN untuk development:** Master data (reference tables) **TIDAK** akan dihapus.

Data yang akan di-insert:
- ✅ 5 dosen & 5 staff (HRM)
- ✅ 5 mahasiswa dengan registrasi (Student)
- ✅ 5 program studi, mata kuliah, kurikulum (Academic)
- ✅ 5 KRS & nilai (Enrollment)
- ✅ 5 kegiatan MBKM (MBKM)
- ✅ 5 RPS, materi, tugas (LMS)
- ✅ 5 tickets, banners, API keys (Support)

**Total: ~70+ records** ready untuk development API! 🚀

## ✅ Validation

Setelah deployment, jalankan validation script:

```bash
validate_deployment.bat
```

Script ini akan mengecek:
- ✅ Semua 8 databases terbuat
- ✅ Jumlah tables per database
- ✅ Reference data ter-insert
- ✅ Views terbuat
- ✅ Stored procedures terbuat
- ✅ Functions terbuat
- ✅ Triggers terbuat

### Expected Results:

| Database | Tables | Views | Functions | Procedures | Triggers |
|----------|--------|-------|-----------|------------|----------|
| simak_masterdata | 19 | 1 | 1 | 1 | 0 |
| simak_hrm | 13 | 3 | 1 | 2 | 6 |
| simak_student | 13 | 5 | 2 | 4 | 4 |
| simak_academic | 21 | 4 | 2 | 2 | 2 |
| simak_enrollment | 10 | 4 | 3 | 6 | 4 |
| simak_mbkm | 12 | 3 | 1 | 4 | 3 |
| simak_lms | 12 | 4 | 2 | 4 | 4 |
| simak_support | 15 | 4 | 1 | 5 | 3 |
| **TOTAL** | **115** | **28** | **13** | **28** | **26** |

## 🔄 Rollback

Jika ada masalah dan ingin menghapus semua databases:

```bash
rollback_all.bat
```

⚠️ **WARNING**: Script ini akan menghapus semua 8 databases! Pastikan sudah backup data terlebih dahulu.

## 📋 Services Overview

### 1️⃣ Master Data Service (`simak_masterdata`)
**Purpose**: Centralized reference data untuk semua services

**Tables (19)**:
- `ref_agama` - Data agama
- `ref_wilayah` (4 tables) - Provinces, cities, districts, subdistricts
- `ref_pekerjaan` - Data pekerjaan
- `ref_penghasilan` - Data penghasilan
- `ref_jenjang_pendidikan` - Jenjang pendidikan
- `ref_bentuk_pendidikan` - Bentuk pendidikan
- Dan lainnya...

**Features**:
- ✅ Hierarchical wilayah (4 levels)
- ✅ Backward compatibility views
- ✅ Function: `fn_get_full_address()`

### 2️⃣ HRM Service (`simak_hrm`)
**Purpose**: Human Resource Management untuk dosen & staff

**Tables (13)**:
- `dosen` - Data dosen
- `dosen_penugasan` - Penugasan dosen ke prodi
- `dosen_mengajar` - Data mengajar
- `staff` - Data staff
- Dan lainnya...

**Features**:
- ✅ Gelar depan/belakang separation
- ✅ 12-month activity tracking
- ✅ Auto-email generation trigger

### 3️⃣ Student Service (`simak_student`)
**Purpose**: Student data & PMB

**Tables (13)**:
- `students` - Biodata mahasiswa
- `student_registrations` - Data registrasi PT
- `student_semester_activities` - IPS/IPK per semester
- `student_leaves` - Data cuti dengan approval
- Dan lainnya...

**Features**:
- ✅ Merged mahasiswa + mahasiswa_pmb
- ✅ Cuti approval workflow
- ✅ IPK calculation procedures

### 4️⃣ Academic Service (`simak_academic`)
**Purpose**: Academic structure - prodi, kurikulum, mata kuliah, kelas

**Tables (21)**:
- `academic_years`, `semesters`
- `departments`, `study_programs`
- `curriculums`, `courses`
- `buildings`, `rooms`, `classes`
- Dan lainnya...

**Features**:
- ✅ Hierarchical departments
- ✅ SKS validation
- ✅ Schedule conflict checks

### 5️⃣ Enrollment Service (`simak_enrollment`)
**Purpose**: KRS, nilai, absensi

**Tables (10)**:
- `krs_periods` - Periode KRS
- `enrollments` - Data KRS mahasiswa
- `grades` - Data nilai
- `attendances` - Data absensi
- Dan lainnya...

**Features**:
- ✅ Grading system (A-E)
- ✅ IPS/IPK calculation
- ✅ Grade approval workflow

### 6️⃣ MBKM Service (`simak_mbkm`)
**Purpose**: MBKM program management

**Tables (12)**:
- `ref_mbkm_categories` - 8 kategori MBKM
- `mbkm_activities` - Kegiatan MBKM
- `mbkm_supervisors` - Dosen pembimbing
- `mbkm_course_conversions` - Konversi MK
- Dan lainnya...

**Features**:
- ✅ 8 MBKM categories
- ✅ Dual supervisor system
- ✅ Logbook approval workflow

### 7️⃣ LMS Service (`simak_lms`)
**Purpose**: Learning Management System

**Tables (12)**:
- `rps_documents`, `rps_details`
- `course_materials`, `material_files`
- `assignments`, `assignment_submissions`
- `file_storage`, `documents`
- Dan lainnya...

**Features**:
- ✅ RPS approval workflow
- ✅ 16-week RPS details
- ✅ Late submission detection

### 8️⃣ Support Service (`simak_support`)
**Purpose**: Helpdesk, chat, logging

**Tables (15)**:
- `tickets`, `ticket_messages`
- `chat_users`, `chat_conversations`
- `banners`
- `api_keys`, `api_request_logs`
- `system_logs`, `audit_trails`
- Dan lainnya...

**Features**:
- ✅ Auto ticket code generation
- ✅ Real-time chat
- ✅ API rate limiting
- ✅ Comprehensive audit trails

## 🔧 Configuration

### Database Connection (Laravel Example)

```php
// config/database.php

'connections' => [
    'masterdata' => [
        'driver' => 'mysql',
        'host' => env('DB_HOST', '127.0.0.1'),
        'database' => 'simak_masterdata',
        'username' => env('DB_USERNAME', 'simak_user'),
        'password' => env('DB_PASSWORD', ''),
        'charset' => 'utf8mb4',
        'collation' => 'utf8mb4_unicode_ci',
    ],
    'hrm' => [
        'driver' => 'mysql',
        'database' => 'simak_hrm',
        // ... same config
    ],
    // ... other services
],
```

### Create Database User

```sql
-- Option 1: Separate users per service (more secure)
CREATE USER 'simak_master'@'localhost' IDENTIFIED BY 'password1';
GRANT ALL PRIVILEGES ON simak_masterdata.* TO 'simak_master'@'localhost';

CREATE USER 'simak_hrm'@'localhost' IDENTIFIED BY 'password2';
GRANT ALL PRIVILEGES ON simak_hrm.* TO 'simak_hrm'@'localhost';

-- Option 2: Single user for all (simpler)
CREATE USER 'simak_app'@'localhost' IDENTIFIED BY 'strong_password';
GRANT ALL PRIVILEGES ON simak_*.* TO 'simak_app'@'localhost';
FLUSH PRIVILEGES;
```

## 🐛 Troubleshooting

### Error: "Duplicate entry"
**Problem**: Reference data sudah ada di database

**Solution**:
```bash
# Rollback dulu, baru deploy ulang
rollback_all.bat
deploy_all.bat
```

### Error: "Data too long for column"
**Problem**: Data initial lebih panjang dari field size

**Solution**: Sudah diperbaiki di versi terbaru. Pastikan gunakan script terbaru.

### Error: "Unknown column in field list"
**Problem**: View mereferensikan kolom yang salah

**Solution**: Sudah diperbaiki di versi terbaru (MBKM Service view).

### Error: "Access denied"
**Problem**: MySQL user tidak punya permission

**Solution**:
```sql
GRANT ALL PRIVILEGES ON simak_*.* TO 'your_user'@'localhost';
FLUSH PRIVILEGES;
```

## 📊 Performance Tips

1. **Indexing**: Semua FK dan kolom yang sering di-query sudah di-index
2. **Partitioning**: Untuk table besar (enrollments, grades), consider partitioning by semester
3. **Archiving**: Archive data lama untuk improve performance
4. **Read Replicas**: Untuk production, gunakan read replicas

## 🔐 Security Recommendations

1. **Separate Users**: Gunakan user terpisah per service
2. **Least Privilege**: Berikan hanya permission yang dibutuhkan
3. **SSL/TLS**: Gunakan encrypted connection
4. **Regular Backups**: Backup rutin semua databases
5. **Audit Trails**: Sudah built-in di semua tables (created_by, updated_by)

## 📝 Notes

- **Character Set**: Semua menggunakan `utf8mb4_unicode_ci`
- **Engine**: InnoDB untuk semua tables
- **Foreign Keys**: Comprehensive FK constraints untuk data integrity
- **Soft Delete**: Pattern `deleted_at` untuk semua main tables
- **Audit Trails**: `created_at`, `updated_at`, `created_by`, `updated_by`

## 📚 Additional Documentation

- [Migration Guide](../MIGRATION_GUIDE.md) - Panduan migrasi dari database lama
- Service-specific documentation available in each SQL file header

## 🆘 Support

Jika ada pertanyaan atau masalah:
1. Check troubleshooting section di atas
2. Review error message carefully
3. Check MySQL error log
4. Create issue di repository

---

**Last Updated**: 2025-11-21  
**Version**: 1.0  
**Status**: Production Ready ✅
