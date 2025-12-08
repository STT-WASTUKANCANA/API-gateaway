# SIMAK Database Schema - Complete Documentation

## 📊 Overview

SIMAK (Sistem Informasi Manajemen Akademik Kampus) menggunakan arsitektur **microservices** dengan **8 database terpisah**, masing-masing melayani domain bisnis yang berbeda.

---

## 🗄️ Database Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                    SIMAK Databases                          │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   simak_     │  │   simak_     │  │   simak_     │     │
│  │ masterdata   │  │     hrm      │  │   student    │     │
│  │ (Reference)  │  │ (Human Res)  │  │ (Students)   │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐     │
│  │   simak_     │  │   simak_     │  │   simak_     │     │
│  │  academic    │  │ enrollment   │  │    mbkm      │     │
│  │ (Curriculum) │  │   (KRS)      │  │ (MBKM Prog)  │     │
│  └──────────────┘  └──────────────┘  └──────────────┘     │
│                                                             │
│  ┌──────────────┐  ┌──────────────┐                        │
│  │   simak_     │  │   simak_     │                        │
│  │     lms      │  │   support    │                        │
│  │ (Learning)   │  │  (Tickets)   │                        │
│  └──────────────┘  └──────────────┘                        │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## 📚 Database Details

### 1. **simak_masterdata** - Master Data / Reference Data
**File:** `01_master_data_service.sql`

**Purpose:** Menyimpan data referensi yang digunakan oleh semua service

**Tables:**

#### Geographic Data
- **`ref_countries`** - Negara (242 rows)
  - Kolom: `id_country`, `country_name`, `country_code`
  
- **`ref_provinces`** - Provinsi Indonesia (38 rows)
  - Kolom: `id_province`, `province_name`, `id_country`
  - FK: `id_country` → `ref_countries(id_country)`

- **`ref_cities`** - Kota/Kabupaten
  - Kolom: `id_city`, `city_name`, `id_province`
  - FK: `id_province` → `ref_provinces(id_province)`

#### Personal Data
- **`ref_religions`** - Agama (6 rows: Islam, Kristen, Katolik, Hindu, Buddha, Konghucu)
  - Kolom: `id_agama`, `nama_agama`

- **`ref_blood_types`** - Golongan Darah (4 rows: A, B, AB, O)
  - Kolom: `id_golongan_darah`, `golongan_darah`

- **`ref_marital_status`** - Status Pernikahan
  - Kolom: `id_status_pernikahan`, `status_pernikahan`

#### Education Data
- **`ref_education_levels`** - Jenjang Pendidikan
  - Kolom: `id_jenjang_pendidikan`, `jenjang_pendidikan`
  - Values: SD, SMP, SMA, D1, D2, D3, D4, S1, S2, S3

- **`ref_study_program_types`** - Jenis Program Studi
  - Kolom: `id_jenis_program_studi`, `jenis_program_studi`
  - Values: Reguler, Kelas Karyawan, Internasional

**Key Features:**
- ✅ Data statis, jarang berubah
- ✅ Digunakan sebagai foreign key di database lain
- ✅ Immutable reference data

---

### 2. **simak_hrm** - Human Resource Management
**File:** `02_hrm_service.sql`

**Purpose:** Mengelola data Dosen, Staff, dan SDM kampus

**Tables:**

#### Main Tables
- **`dosen`** - Data Dosen
  ```sql
  Columns:
  - id_dosen (PK, AUTO_INCREMENT)
  - nidn (UNIQUE, 10 chars) - Nomor Induk Dosen Nasional
  - nip (UNIQUE, 18 chars) - Nomor Induk Pegawai
  - nik (UNIQUE, 16 chars) - NIK KTP
  - nama_dosen (VARCHAR 100, NOT NULL)
  - gelar_depan (VARCHAR 20)
  - gelar_belakang (VARCHAR 50)
  - jenis_kelamin (ENUM: 'L', 'P')
  - tempat_lahir (VARCHAR 50)
  - tanggal_lahir (DATE)
  - id_agama (FK → ref_religions)
  - email_institusi (UNIQUE, VARCHAR 100)
  - telepon_seluler (VARCHAR 15)
  - is_active (TINYINT, DEFAULT 1)
  - created_at (TIMESTAMP)
  - updated_at (TIMESTAMP)
  ```

- **`staff`** - Data Staff/Pegawai Non-Dosen
  ```sql
  Similar structure to dosen:
  - id_staff (PK)
  - nip, nik, nama_staff
  - jabatan (VARCHAR 50)
  - unit_kerja (VARCHAR 100)
  - email_institusi, telepon
  - is_active, timestamps
  ```

#### Supporting Tables
- **`dosen_education_history`** - Riwayat Pendidikan Dosen
  - FK: `id_dosen` → `dosen(id_dosen)`
  - FK: `id_jenjang_pendidikan` → `ref_education_levels`

- **`dosen_employment_history`** - Riwayat Kepegawaian
  - Status kepegawaian, SK, periode, dll

- **`dosen_research`** - Penelitian Dosen
  - Judul, tahun, dana, status

- **`dosen_publications`** - Publikasi Ilmiah
  - Jurnal, konferensi, buku

- **`dosen_certifications`** - Sertifikasi
  - Sertifikat pendidik, profesi, dll

**Indexes:**
```sql
INDEX idx_dosen_nidn (nidn)
INDEX idx_dosen_email (email_institusi)
INDEX idx_dosen_active (is_active)
```

**Key Features:**
- ✅ Soft delete dengan `is_active`
- ✅ Unique constraints pada NIDN, NIP, NIK
- ✅ Email validation dengan UNIQUE constraint
- ✅ Automatic timestamps

---

### 3. **simak_student** - Student Management
**File:** `03_student_service.sql`

**Purpose:** Mengelola data mahasiswa dan registrasi

**Tables:**

#### Main Tables
- **`students`** - Data Mahasiswa
  ```sql
  Columns:
  - id_student (PK, AUTO_INCREMENT)
  - nisn (VARCHAR 10) - Nomor Induk Siswa Nasional
  - nik (VARCHAR 16, UNIQUE) - NIK KTP
  - nama_mahasiswa (VARCHAR 100, NOT NULL)
  - jenis_kelamin (ENUM: 'L', 'P')
  - tempat_lahir (VARCHAR 50)
  - tanggal_lahir (DATE)
  - id_agama (FK → ref_religions)
  - email_pribadi (VARCHAR 100)
  - telepon_seluler (VARCHAR 15)
  - nama_ayah (VARCHAR 100)
  - nama_ibu_kandung (VARCHAR 100)
  - is_active (TINYINT, DEFAULT 1)
  - created_at, updated_at
  ```

- **`student_registrations`** - Registrasi Mahasiswa ke Program Studi
  ```sql
  - id_student_registration (PK)
  - nim (VARCHAR 15, UNIQUE, NOT NULL) - Generated
  - id_student (FK → students)
  - id_study_program (FK → simak_academic.study_programs)
  - id_jalur_pendaftaran (FK → ref_admission_paths)
  - semester_mulai (INT) - Semester masuk
  - tahun_masuk (YEAR)
  - status_mahasiswa (ENUM: 'AKTIF','CUTI','LULUS','DO','MENGUNDURKAN_DIRI')
  - tanggal_registrasi (DATE)
  ```

#### Supporting Tables
- **`student_addresses`** - Alamat Mahasiswa
  - Alamat domisili dan alamat asal

- **`student_contacts`** - Kontak Darurat
  - Nama, hubungan, telepon

- **`student_documents`** - Dokumen Mahasiswa
  - Ijazah, KTP, KK, foto, dll

**Triggers:**
```sql
-- Generate NIM otomatis saat insert student_registration
CREATE TRIGGER trg_generate_nim
BEFORE INSERT ON student_registrations
FOR EACH ROW
BEGIN
  -- Format: TAHUN + KODE_PRODI + NOMOR_URUT
  -- Example: 2024010001
END;
```

**Indexes:**
```sql
INDEX idx_student_nik (nik)
INDEX idx_student_email (email_pribadi)
INDEX idx_registration_nim (nim)
INDEX idx_registration_status (status_mahasiswa)
```

**Key Features:**
- ✅ NIM auto-generated via trigger
- ✅ Multi-program support (satu mahasiswa bisa daftar ke beberapa prodi)
- ✅ Status tracking (AKTIF, CUTI, LULUS, dll)
- ✅ Complete document management

---

### 4. **simak_academic** - Academic Management
**File:** `04_academic_service.sql`

**Purpose:** Mengelola kurikulum, mata kuliah, dan kelas

**Tables:**

#### Program Studi
- **`study_programs`** - Program Studi
  ```sql
  - id_study_program (PK)
  - kode_prodi (VARCHAR 10, UNIQUE)
  - nama_prodi (VARCHAR 100)
  - id_jenjang_pendidikan (FK → ref_education_levels)
  - id_jenis_program_studi (FK → ref_study_program_types)
  - akreditasi (ENUM: 'A','B','C','Unggul','Baik Sekali','Baik')
  - is_active
  ```

#### Kurikulum
- **`curriculums`** - Kurikulum
  ```sql
  - id_curriculum (PK)
  - id_study_program (FK)
  - nama_kurikulum (VARCHAR 100)
  - tahun_kurikulum (YEAR)
  - total_sks (INT)
  - status (ENUM: 'DRAFT','ACTIVE','INACTIVE')
  ```

- **`courses`** - Mata Kuliah
  ```sql
  - id_course (PK)
  - kode_mk (VARCHAR 10, UNIQUE)
  - nama_mk (VARCHAR 100)
  - sks_teori (INT)
  - sks_praktek (INT)
  - sks_total (INT) - Computed
  - semester (INT)
  - jenis_mk (ENUM: 'WAJIB','PILIHAN','UMUM')
  ```

- **`curriculum_courses`** - Relasi Kurikulum-Mata Kuliah
  - Many-to-many relationship
  - Prasyarat mata kuliah

#### Kelas
- **`class_rooms`** - Kelas Perkuliahan
  ```sql
  - id_class_room (PK)
  - id_course (FK)
  - id_dosen (FK → simak_hrm.dosen)
  - kode_kelas (VARCHAR 10)
  - semester_aktif (INT)
  - tahun_ajaran (VARCHAR 9) - "2024/2025"
  - kapasitas (INT)
  - ruangan (VARCHAR 50)
  - jadwal (JSON) - Array of schedules
  ```

- **`class_schedules`** - Jadwal Kelas
  ```sql
  - id_schedule (PK)
  - id_class_room (FK)
  - hari (ENUM: 'SENIN','SELASA',...)
  - jam_mulai (TIME)
  - jam_selesai (TIME)
  - ruangan (VARCHAR 50)
  ```

**Key Features:**
- ✅ Multi-kurikulum support
- ✅ Course prerequisites
- ✅ Class capacity management
- ✅ Flexible scheduling (JSON + dedicated table)

---

### 5. **simak_enrollment** - KRS Management
**File:** `05_enrollment_service.sql`

**Purpose:** Mengelola KRS (Kartu Rencana Studi) dan nilai

**Tables:**

#### KRS Period
- **`krs_periods`** - Periode KRS
  ```sql
  - id_krs_period (PK)
  - id_study_program (FK)
  - semester (INT)
  - tahun_ajaran (VARCHAR 9)
  - tanggal_mulai_krs (DATE)
  - tanggal_selesai_krs (DATE)
  - is_active (TINYINT)
  ```

#### Enrollments
- **`enrollments`** - Pengambilan Mata Kuliah
  ```sql
  - id_enrollment (PK)
  - id_student_registration (FK → simak_student)
  - id_class_room (FK → simak_academic)
  - id_krs_period (FK)
  - semester_ke (INT) - Semester mahasiswa
  - tanggal_ambil (TIMESTAMP)
  - status (ENUM: 'PENDING','APPROVED','REJECTED','DROPPED')
  ```

**Triggers:**
```sql
-- Validate enrollment period
CREATE TRIGGER trg_validate_enrollment_period
BEFORE INSERT ON enrollments
FOR EACH ROW
BEGIN
  DECLARE period_active INT;
  -- Check if KRS period is active
  IF period_active = 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'KRS period is not active';
  END IF;
END;
```

#### Grades
- **`grades`** - Nilai Mahasiswa
  ```sql
  - id_grade (PK)
  - id_enrollment (FK)
  - id_student_registration (FK)
  - id_class_room (FK)
  - nilai_angka (DECIMAL 5,2)
  - nilai_huruf (ENUM: 'A','A-','B+','B','B-','C+','C','D','E')
  - bobot (DECIMAL 3,2) - 4.00, 3.75, 3.50, ...
  - status_nilai (ENUM: 'DRAFT','SUBMITTED','APPROVED')
  - dosen_pengampu (INT FK → simak_hrm.dosen)
  ```

**Stored Procedures:**
```sql
-- Calculate GPA
DELIMITER $$
CREATE PROCEDURE sp_calculate_gpa(
  IN p_id_student_registration INT,
  OUT p_gpa DECIMAL(3,2)
)
BEGIN
  SELECT SUM(bobot * sks) / SUM(sks) INTO p_gpa
  FROM grades g
  JOIN simak_academic.courses c ON ...
  WHERE id_student_registration = p_id_student_registration;
END$$
DELIMITER ;
```

**Key Features:**
- ✅ Period-based enrollment
- ✅ Approval workflow (PENDING → APPROVED)
- ✅ Grade conversion (angka → huruf → bobot)
- ✅ GPA calculation
- ✅ Semester tracking

---

### 6. **simak_mbkm** - MBKM Program
**File:** `06_mbkm_service.sql`

**Purpose:** Mengelola program MBKM (Merdeka Belajar Kampus Merdeka)

**Tables:**

#### Programs
- **`ref_mbkm_programs`** - Jenis Program MBKM
  ```sql
  - id_mbkm_program (PK)
  - nama_program (VARCHAR 100)
  - deskripsi (TEXT)
  Examples: Magang, Kampus Mengajar, Wirausaha, Riset, dll
  ```

- **`mbkm_periods`** - Periode MBKM
  ```sql
  - id_mbkm_period (PK)
  - id_mbkm_program (FK)
  - nama_periode (VARCHAR 100)
  - semester (INT)
  - tahun_ajaran (VARCHAR 9)
  - tanggal_mulai_pendaftaran (DATE)
  - tanggal_selesai_pendaftaran (DATE)
  ```

#### Partners
- **`ref_mbkm_partners`** - Mitra MBKM
  ```sql
  - id_partner (PK)
  - nama_partner (VARCHAR 200)
  - jenis_partner (ENUM: 'PERUSAHAAN','INSTANSI','KAMPUS','ORGANISASI')
  - alamat, kota, provinsi
  - website, email, telepon
  ```

#### Student Registration
- **`mbkm_student_registrations`** - Pendaftaran MBKM
  ```sql
  - id_mbkm_registration (PK)
  - id_student_registration (FK)
  - id_mbkm_period (FK)
  - id_partner (FK)
  - posisi (VARCHAR 100) - Posisi magang/kegiatan
  - tanggal_mulai (DATE)
  - tanggal_selesai (DATE)
  - status (ENUM: 'PENDING','APPROVED','REJECTED','ONGOING','COMPLETED')
  - sks_dikonversi (INT)
  ```

- **`mbkm_logbooks`** - Logbook Kegiatan MBKM
  ```sql
  - id_logbook (PK)
  - id_mbkm_registration (FK)
  - tanggal_kegiatan (DATE)
  - kegiatan (TEXT)
  - jam_mulai, jam_selesai (TIME)
  - status_approval (ENUM: 'PENDING','APPROVED','REJECTED')
  ```

**Key Features:**
- ✅ Multi-program MBKM support
- ✅ Partner management
- ✅ SKS conversion tracking
- ✅ Daily logbook
- ✅ Approval workflow

---

### 7. **simak_lms** - Learning Management System
**File:** `07_lms_service.sql`

**Purpose:** E-learning, materi, tugas, dan forum diskusi

**Tables:**

#### Materials
- **`course_materials`** - Materi Perkuliahan
  ```sql
  - id_material (PK)
  - id_class_room (FK → simak_academic)
  - judul_materi (VARCHAR 200)
  - deskripsi (TEXT)
  - jenis_materi (ENUM: 'PDF','VIDEO','LINK','SLIDE','DOCUMENT')
  - file_path (VARCHAR 255)
  - pertemuan_ke (INT)
  - created_by (INT FK → dosen)
  ```

#### Assignments
- **`assignments`** - Tugas/Penugasan
  ```sql
  - id_assignment (PK)
  - id_class_room (FK)
  - judul_tugas (VARCHAR 200)
  - deskripsi (TEXT)
  - tanggal_mulai (DATETIME)
  - deadline (DATETIME)
  - bobot_nilai (INT) - Persentase
  - max_file_size (INT) - MB
  ```

- **`assignment_submissions`** - Pengumpulan Tugas
  ```sql
  - id_submission (PK)
  - id_assignment (FK)
  - id_student_registration (FK)
  - file_path (VARCHAR 255)
  - tanggal_submit (DATETIME)
  - nilai (DECIMAL 5,2)
  - feedback (TEXT)
  - status (ENUM: 'SUBMITTED','GRADED','LATE','NOT_SUBMITTED')
  ```

#### Forum
- **`forum_discussions`** - Forum Diskusi Kelas
  ```sql
  - id_discussion (PK)
  - id_class_room (FK)
  - judul (VARCHAR 200)
  - isi (TEXT)
  - created_by_user_id (INT)
  - user_type (ENUM: 'DOSEN','MAHASISWA')
  ```

- **`forum_replies`** - Balasan Forum
  ```sql
  - id_reply (PK)
  - id_discussion (FK)
  - id_parent_reply (FK, NULLABLE) - For nested replies
  - isi (TEXT)
  - created_by_user_id (INT)
  ```

#### Attendance
- **`attendances`** - Presensi
  ```sql
  - id_attendance (PK)
  - id_class_room (FK)
  - id_student_registration (FK)
  - pertemuan_ke (INT)
  - tanggal (DATE)
  - status (ENUM: 'HADIR','IZIN','SAKIT','ALFA')
  - keterangan (TEXT)
  ```

**Key Features:**
- ✅ Multi-format materials
- ✅ Deadline tracking
- ✅ Late submission handling
- ✅ Nested forum replies
- ✅ Attendance tracking

---

### 8. **simak_support** - Support & Ticketing
**File:** `08_support_service.sql`

**Purpose:** Helpdesk, ticketing system, dan system logs

**Tables:**

#### Ticketing
- **`issue_categories`** - Kategori Masalah
  ```sql
  - id_issue_category (PK)
  - nama_kategori (VARCHAR 100)
  - deskripsi (TEXT)
  Examples: Akademik, Keuangan, Teknis, Umum
  ```

- **`tickets`** - Tiket Support
  ```sql
  - id_ticket (PK)
  - ticket_number (VARCHAR 20, UNIQUE) - Auto-generated
  - id_issue_category (FK)
  - judul_ticket (VARCHAR 200)
  - deskripsi (TEXT)
  - priority (ENUM: 'LOW','MEDIUM','HIGH','URGENT')
  - status_ticket (ENUM: 'OPEN','IN_PROGRESS','RESOLVED','CLOSED')
  - created_by_user_id (INT)
  - user_type (ENUM: 'DOSEN','MAHASISWA','STAFF')
  - assigned_to_staff_id (INT FK → simak_hrm.staff)
  ```

- **`ticket_responses`** - Respons Tiket
  ```sql
  - id_response (PK)
  - id_ticket (FK)
  - response_text (TEXT)
  - responder_user_id (INT)
  - responder_type (ENUM: 'STAFF','SYSTEM','USER')
  - is_internal_note (TINYINT) - Hidden from user
  ```

#### Documents
- **`documents`** - Dokumen/Arsip
  ```sql
  - id_document (PK)
  - judul_dokumen (VARCHAR 200)
  - jenis_dokumen (ENUM: 'SK','SURAT','FORMULIR','PANDUAN','LAINNYA')
  - file_name (VARCHAR 255)
  - file_path (VARCHAR 255)
  - file_size (INT) - Bytes
  - mime_type (VARCHAR 100)
  - kategori (VARCHAR 100)
  - deskripsi (TEXT)
  - uploaded_by (INT)
  ```

#### API & System
- **`api_keys`** - API Key Management
  ```sql
  - id_api_key (PK)
  - key_name (VARCHAR 100)
  - api_key (VARCHAR 64, UNIQUE) - SHA256 hash
  - is_active (TINYINT)
  - rate_limit (INT) - Requests per minute
  - last_used_at (DATETIME)
  - expires_at (DATETIME)
  ```

- **`system_logs`** - System Activity Logs
  ```sql
  - id_log (PK)
  - log_level (ENUM: 'DEBUG','INFO','WARNING','ERROR','CRITICAL')
  - log_category (VARCHAR 50)
  - log_action (VARCHAR 100)
  - log_message (TEXT)
  - user_id (INT)
  - ip_address (VARCHAR 45)
  - user_agent (TEXT)
  - logged_at (TIMESTAMP)
  ```

**Triggers:**
```sql
-- Auto-generate ticket number
CREATE TRIGGER trg_generate_ticket_number
BEFORE INSERT ON tickets
FOR EACH ROW
BEGIN
  SET NEW.ticket_number = CONCAT(
    'TKT',
    YEAR(NOW()),
    LPAD(AUTO_INCREMENT_VALUE, 6, '0')
  );
END;
```

**Key Features:**
- ✅ Multi-level priority
- ✅ Assignment to staff
- ✅ Internal notes
- ✅ Document management
- ✅ API rate limiting
- ✅ Comprehensive logging

---

## 🔗 Cross-Database Relationships

```
simak_student.student_registrations.id_study_program
  → simak_academic.study_programs.id_study_program

simak_academic.class_rooms.id_dosen
  → simak_hrm.dosen.id_dosen

simak_enrollment.enrollments.id_student_registration
  → simak_student.student_registrations.id_student_registration

simak_enrollment.enrollments.id_class_room
  → simak_academic.class_rooms.id_class_room

simak_lms.course_materials.id_class_room
  → simak_academic.class_rooms.id_class_room

simak_mbkm.mbkm_student_registrations.id_student_registration
  → simak_student.student_registrations.id_student_registration
```

**Note:** Foreign keys antar database **tidak dibuat di level MySQL**, tapi di-enforce di **application level** (Go services).

---

## 🛠️ Installation & Deployment

### Prerequisites
- MySQL 8.0+
- Sufficient privileges (CREATE DATABASE, CREATE TABLE)

### Step 1: Deploy All Schemas
```cmd
cd C:\File\Backend\API\sql\refactored
deploy_all.bat
```

This will create all 8 databases and tables.

### Step 2: Insert Sample Data
```cmd
insert_sample_data.bat
```

Or manually:
```cmd
mysql -u root -p < sample_data.sql
```

### Step 3: Validate Deployment
```cmd
validate_deployment.bat
```

### Step 4: Rollback (if needed)
```cmd
rollback_all.bat
```

---

## 📊 Sample Data

Sample data includes:
- ✅ **242 Countries** (ref_countries)
- ✅ **38 Provinces** (ref_provinces)
- ✅ **6 Religions** (ref_religions)
- ✅ **5 Dosen** (dosen)
- ✅ **5 Staff** (staff)
- ✅ **5 Students** (students)
- ✅ **5 Student Registrations** with NIM
- ✅ **5 Study Programs** (S1 Informatika, S1 Sistem Informasi, dll)
- ✅ **10 Courses** (Mata Kuliah)
- ✅ **5 Class Rooms** (Kelas)
- ✅ **Sample Enrollments & Grades**
- ✅ **MBKM Programs & Partners**
- ✅ **Documents & Tickets**

---

## 🔒 Security Features

### 1. **Soft Deletes**
All main tables use `is_active` flag instead of hard delete:
```sql
UPDATE students SET is_active = 0 WHERE id_student = 1;
```

### 2. **Timestamps**
Automatic tracking of creation and modification:
```sql
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
```

### 3. **ENUM Constraints**
Type-safe status fields:
```sql
status_mahasiswa ENUM('AKTIF','CUTI','LULUS','DO','MENGUNDURKAN_DIRI')
```

### 4. **Unique Constraints**
Prevent duplicate critical data:
```sql
UNIQUE KEY uk_student_nik (nik)
UNIQUE KEY uk_dosen_nidn (nidn)
UNIQUE KEY uk_registration_nim (nim)
```

### 5. **Foreign Keys**
Data integrity within same database:
```sql
FOREIGN KEY (id_agama) REFERENCES ref_religions(id_agama)
```

---

## 🎯 Naming Conventions

### Tables
- **Lowercase with underscores**: `student_registrations`
- **Plural for entity tables**: `students`, `courses`
- **Singular for reference tables**: `ref_religions`
- **Prefix `ref_` for reference data**: `ref_countries`

### Columns
- **Lowercase with underscores**: `nama_mahasiswa`
- **Primary keys**: `id_<table_name_singular>`
- **Foreign keys**: `id_<referenced_table_singular>`
- **Boolean flags**: `is_active`, `is_published`
- **Timestamps**: `created_at`, `updated_at`

### Indexes
- **Prefix `idx_`**: `idx_student_email`
- **Prefix `uk_` for unique**: `uk_student_nik`
- **Descriptive names**: `idx_enrollment_status_semester`

---

## 📈 Performance Optimization

### Indexes Created
```sql
-- High-frequency queries
INDEX idx_student_nik (nik)
INDEX idx_student_email (email_pribadi)
INDEX idx_dosen_nidn (nidn)
INDEX idx_registration_nim (nim)
INDEX idx_enrollment_status (status)
INDEX idx_class_room_semester (semester_aktif, tahun_ajaran)

-- Composite indexes
INDEX idx_enrollment_student_semester (id_student_registration, semester_ke)
INDEX idx_grades_student_class (id_student_registration, id_class_room)
```

### Query Optimization Tips
1. Always filter by `is_active = 1` first
2. Use indexed columns in WHERE clauses
3. Avoid SELECT * in production
4. Use LIMIT for pagination
5. Use JOIN instead of subqueries when possible

---

## 🔄 Migration & Versioning

### Schema Versioning
Each schema file is versioned:
- `01_master_data_service.sql` - v1.0
- `02_hrm_service.sql` - v1.0
- etc.

### Future Migrations
Create migration files:
```
migrations/
├── v1.0_to_v1.1_add_column_xyz.sql
├── v1.1_to_v1.2_alter_table_abc.sql
└── rollback_v1.2_to_v1.1.sql
```

---

## 📞 Support

For issues or questions:
- Check `README.md` in this directory
- Review `sample_data.sql` for data examples
- Run `validate_deployment.bat` to check installation
- Contact: STT Wastukancana IT Team

---

**Last Updated:** December 8, 2025  
**Version:** 1.0.0  
**Database Count:** 8  
**Total Tables:** 100+  
**Sample Data:** ✅ Included
