-- ============================================================================
-- SIMAK ACADEMIC SERVICE
-- Database: simak_academic
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Service untuk mengelola kurikulum, mata kuliah, kelas, jadwal
-- Dependencies: simak_masterdata, simak_hrm
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_academic`;

-- Create database
CREATE DATABASE `simak_academic` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_academic`;

-- ============================================================================
-- SECTION 1: REFERENCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_jenis_program_studi
-- Source: jenis_sms
-- Description: Master data jenis program studi
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenis_program_studi` (
  `id_jenis_program_studi` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis` VARCHAR(10) NOT NULL,
  `nama_jenis_program_studi` VARCHAR(128) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenis_program_studi`),
  UNIQUE KEY `uk_kode_jenis` (`kode_jenis`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenis program studi';

-- Initial data
INSERT INTO `ref_jenis_program_studi` (`kode_jenis`, `nama_jenis_program_studi`) VALUES
('REG', 'Reguler'),
('KLS_KRYWN', 'Kelas Karyawan'),
('EKSTENSI', 'Ekstensi'),
('EKSEKUTIF', 'Eksekutif'),
('JARAK_JAUH', 'Pendidikan Jarak Jauh');

-- ----------------------------------------------------------------------------
-- Table: ref_kriteria_mata_kuliah
-- Source: wastu_kriteria_mk
-- Description: Master data kriteria mata kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_kriteria_mata_kuliah` (
  `id_kriteria_mk` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_kriteria` VARCHAR(10) NOT NULL,
  `nama_kriteria` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_kriteria_mk`),
  UNIQUE KEY `uk_kode_kriteria` (`kode_kriteria`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kriteria mata kuliah';

-- Initial data
INSERT INTO `ref_kriteria_mata_kuliah` (`kode_kriteria`, `nama_kriteria`) VALUES
('WAJIB', 'Mata Kuliah Wajib'),
('PILIHAN', 'Mata Kuliah Pilihan'),
('WJB_PRODI', 'Wajib Program Studi'),
('WAJIB_NAS', 'Wajib Nasional'),
('MKWU', 'Mata Kuliah Wajib Umum');

-- ============================================================================
-- SECTION 2: TIME MANAGEMENT TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: academic_years
-- Source: tahun_ajaran
-- Description: Master data tahun ajaran
-- ----------------------------------------------------------------------------
CREATE TABLE `academic_years` (
  `id_tahun_ajaran` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_tahun_ajaran` VARCHAR(10) NOT NULL UNIQUE,
  `nama_tahun_ajaran` VARCHAR(50) NOT NULL,
  `tahun_mulai` YEAR NOT NULL,
  `tahun_selesai` YEAR NOT NULL,
  `tanggal_mulai` DATE NOT NULL,
  `tanggal_selesai` DATE NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = tahun ajaran aktif',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_tahun_ajaran`),
  UNIQUE KEY `uk_kode_tahun_ajaran` (`kode_tahun_ajaran`),
  KEY `idx_tahun_mulai` (`tahun_mulai`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data tahun ajaran';

-- Initial data
INSERT INTO `academic_years` (`kode_tahun_ajaran`, `nama_tahun_ajaran`, `tahun_mulai`, `tahun_selesai`, `tanggal_mulai`, `tanggal_selesai`, `is_active`) VALUES
('2023/2024', 'Tahun Ajaran 2023/2024', 2023, 2024, '2023-08-01', '2024-07-31', 0),
('2024/2025', 'Tahun Ajaran 2024/2025', 2024, 2025, '2024-08-01', '2025-07-31', 1),
('2025/2026', 'Tahun Ajaran 2025/2026', 2025, 2026, '2025-08-01', '2026-07-31', 0);

-- ----------------------------------------------------------------------------
-- Table: semesters
-- Source: semester
-- Description: Master data semester
-- ----------------------------------------------------------------------------
CREATE TABLE `semesters` (
  `id_semester` CHAR(5) NOT NULL,
  `nama_semester` VARCHAR(50) NOT NULL,
  `semester_ke` TINYINT(2) NOT NULL COMMENT '1=Ganjil, 2=Genap, 3=Pendek',
  `id_tahun_ajaran` INT(11) NOT NULL,
  `tanggal_mulai` DATE NOT NULL,
  `tanggal_selesai` DATE NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = semester aktif',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_semester`),
  KEY `idx_id_tahun_ajaran` (`id_tahun_ajaran`),
  KEY `idx_semester_ke` (`semester_ke`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_semester_tahun_ajaran` FOREIGN KEY (`id_tahun_ajaran`) REFERENCES `academic_years` (`id_tahun_ajaran`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data semester';

-- Initial data
INSERT INTO `semesters` (`id_semester`, `nama_semester`, `semester_ke`, `id_tahun_ajaran`, `tanggal_mulai`, `tanggal_selesai`, `is_active`) VALUES
('20241', 'Semester Ganjil 2024/2025', 1, 2, '2024-08-01', '2024-12-31', 0),
('20242', 'Semester Genap 2024/2025', 2, 2, '2025-01-01', '2025-06-30', 1),
('20251', 'Semester Ganjil 2025/2026', 1, 3, '2025-08-01', '2025-12-31', 0);

-- ============================================================================
-- SECTION 3: PROGRAM STUDI & DEPARTEMEN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: departments
-- Source: jurusan
-- Description: Master data jurusan/departemen
-- ----------------------------------------------------------------------------
CREATE TABLE `departments` (
  `id_department` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_department` VARCHAR(20) NOT NULL UNIQUE,
  `nama_department` VARCHAR(255) NOT NULL,
  `nama_department_en` VARCHAR(255) NULL,
  `alias` VARCHAR(10) NULL,
  `id_jenjang_pendidikan` INT(11) NULL COMMENT 'FK to masterdata.ref_jenjang_pendidikan',
  `untuk_sma` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_smk` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_pt` TINYINT(1) NOT NULL DEFAULT 1,
  `untuk_slb` TINYINT(1) NOT NULL DEFAULT 0,
  `id_parent_department` INT(11) NULL COMMENT 'Parent department jika ada hierarki',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_department`),
  UNIQUE KEY `uk_kode_department` (`kode_department`),
  KEY `idx_nama_department` (`nama_department`),
  KEY `idx_id_parent_department` (`id_parent_department`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_department_parent` FOREIGN KEY (`id_parent_department`) REFERENCES `departments` (`id_department`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jurusan/departemen';

-- ----------------------------------------------------------------------------
-- Table: study_programs
-- Source: public.sms, jenis_sms
-- Description: Master data program studi
-- ----------------------------------------------------------------------------
CREATE TABLE `study_programs` (
  `id_program_studi` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_program_studi` VARCHAR(20) NOT NULL UNIQUE,
  `nama_program_studi` VARCHAR(255) NOT NULL,
  `nama_program_studi_en` VARCHAR(255) NULL,
  `singkatan` VARCHAR(20) NULL,
  `id_department` INT(11) NULL,
  `id_jenjang_pendidikan` INT(11) NOT NULL COMMENT 'FK to masterdata.ref_jenjang_pendidikan',
  `id_jenis_program_studi` INT(11) NOT NULL,
  
  -- Akreditasi
  `status_akreditasi` VARCHAR(10) NULL COMMENT 'A, B, C, Unggul, dll',
  `nomor_sk_akreditasi` VARCHAR(100) NULL,
  `tanggal_sk_akreditasi` DATE NULL,
  `tanggal_berakhir_akreditasi` DATE NULL,
  
  -- Penyelenggara & Pendirian
  `id_bentuk_pendidikan` INT(11) NULL COMMENT 'FK to masterdata.ref_bentuk_pendidikan',
  `tanggal_berdiri` DATE NULL,
  `nomor_sk_penyelenggara` VARCHAR(100) NULL,
  `tanggal_sk_penyelenggara` DATE NULL,
  `tanggal_mulai_sk` DATE NULL,
  `tanggal_selesai_sk` DATE NULL,
  
  -- Akademik
  `sks_lulus` TINYINT(3) UNSIGNED NOT NULL DEFAULT 144,
  `gelar_lulusan` VARCHAR(20) NULL COMMENT 'S.Kom, S.T, S.E, dll',
  
  -- Pejabat
  `id_ketua_prodi` INT(11) NULL COMMENT 'FK to hrm.dosen',
  `id_sekretaris_prodi` INT(11) NULL COMMENT 'FK to hrm.dosen',
  
  -- Alamat & Kontak
  `alamat_jalan` VARCHAR(255) NULL,
  `alamat_rt` VARCHAR(3) NULL,
  `alamat_rw` VARCHAR(3) NULL,
  `alamat_kelurahan` VARCHAR(100) NULL,
  `id_kelurahan` INT(11) NULL COMMENT 'FK to masterdata.ref_subdistricts',
  `kode_pos` VARCHAR(10) NULL,
  `latitude` DECIMAL(10,8) NULL,
  `longitude` DECIMAL(11,8) NULL,
  `telepon` VARCHAR(20) NULL,
  `fax` VARCHAR(20) NULL,
  `email` VARCHAR(100) NULL,
  `website` VARCHAR(255) NULL,
  
  -- Status
  `status_program_studi` ENUM('AKTIF','TUTUP','MERGER') NOT NULL DEFAULT 'AKTIF',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_program_studi`),
  UNIQUE KEY `uk_kode_program_studi` (`kode_program_studi`),
  KEY `idx_nama_program_studi` (`nama_program_studi`),
  KEY `idx_id_department` (`id_department`),
  KEY `idx_id_jenjang_pendidikan` (`id_jenjang_pendidikan`),
  KEY `idx_status_program_studi` (`status_program_studi`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_prodi_department` FOREIGN KEY (`id_department`) REFERENCES `departments` (`id_department`) ON DELETE SET NULL,
  CONSTRAINT `fk_prodi_jenis` FOREIGN KEY (`id_jenis_program_studi`) REFERENCES `ref_jenis_program_studi` (`id_jenis_program_studi`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data program studi';

-- ----------------------------------------------------------------------------
-- Table: intake_capacity
-- Source: daya_tampung
-- Description: Daya tampung mahasiswa baru per program studi
-- ----------------------------------------------------------------------------
CREATE TABLE `intake_capacity` (
  `id_intake` INT(11) NOT NULL AUTO_INCREMENT,
  `id_semester` CHAR(5) NOT NULL,
  `id_program_studi` INT(11) NOT NULL,
  `target_mahasiswa_baru` SMALLINT(6) NOT NULL DEFAULT 0,
  `jumlah_pendaftar` SMALLINT(6) NOT NULL DEFAULT 0,
  `jumlah_lulus_seleksi` SMALLINT(6) NOT NULL DEFAULT 0,
  `jumlah_daftar_ulang` SMALLINT(6) NOT NULL DEFAULT 0,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_intake`),
  UNIQUE KEY `uk_semester_prodi` (`id_semester`, `id_program_studi`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  CONSTRAINT `fk_intake_semester` FOREIGN KEY (`id_semester`) REFERENCES `semesters` (`id_semester`) ON DELETE CASCADE,
  CONSTRAINT `fk_intake_prodi` FOREIGN KEY (`id_program_studi`) REFERENCES `study_programs` (`id_program_studi`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Daya tampung mahasiswa baru';

-- ============================================================================
-- SECTION 4: KURIKULUM & MATA KULIAH
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: curriculums
-- Source: kurikulum
-- Description: Master data kurikulum program studi
-- ----------------------------------------------------------------------------
CREATE TABLE `curriculums` (
  `id_kurikulum` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_kurikulum` VARCHAR(20) NOT NULL,
  `nama_kurikulum` VARCHAR(255) NOT NULL,
  `id_program_studi` INT(11) NOT NULL,
  `id_jenjang_pendidikan` INT(11) NOT NULL COMMENT 'FK to masterdata.ref_jenjang_pendidikan',
  
  -- Syarat Lulus
  `jumlah_semester_normal` TINYINT(2) UNSIGNED NOT NULL DEFAULT 8,
  `jumlah_sks_lulus` TINYINT(3) UNSIGNED NOT NULL DEFAULT 144,
  `jumlah_sks_wajib` TINYINT(3) UNSIGNED NOT NULL DEFAULT 120,
  `jumlah_sks_pilihan` TINYINT(3) UNSIGNED NOT NULL DEFAULT 24,
  
  -- Berlaku
  `id_semester_berlaku` CHAR(5) NOT NULL COMMENT 'Semester mulai berlaku',
  `id_semester_berakhir` CHAR(5) NULL COMMENT 'Semester berakhir (jika sudah tidak berlaku)',
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1 = kurikulum aktif',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_kurikulum`),
  UNIQUE KEY `uk_kode_kurikulum` (`kode_kurikulum`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  KEY `idx_id_semester_berlaku` (`id_semester_berlaku`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_kurikulum_prodi` FOREIGN KEY (`id_program_studi`) REFERENCES `study_programs` (`id_program_studi`) ON DELETE CASCADE,
  CONSTRAINT `fk_kurikulum_semester` FOREIGN KEY (`id_semester_berlaku`) REFERENCES `semesters` (`id_semester`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kurikulum';

-- ----------------------------------------------------------------------------
-- Table: courses
-- Source: mata_kuliah
-- Description: Master data mata kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `courses` (
  `id_course` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_course` VARCHAR(20) NOT NULL,
  `nama_course` VARCHAR(255) NOT NULL,
  `nama_course_en` VARCHAR(255) NULL,
  `id_program_studi` INT(11) NOT NULL,
  `id_jenjang_pendidikan` INT(11) NOT NULL COMMENT 'FK to masterdata.ref_jenjang_pendidikan',
  
  -- Jenis & Kategori
  `jenis_course` ENUM('TEORI','PRAKTIKUM','TEORI_PRAKTIKUM') NOT NULL DEFAULT 'TEORI',
  `kelompok_course` ENUM('WAJIB','PILIHAN','WAJIB_PRODI','WAJIB_NASIONAL') NOT NULL DEFAULT 'WAJIB',
  
  -- SKS
  `sks_total` TINYINT(2) NOT NULL DEFAULT 2,
  `sks_tatap_muka` TINYINT(2) NOT NULL DEFAULT 2,
  `sks_praktikum` TINYINT(2) NOT NULL DEFAULT 0,
  `sks_praktikum_lapangan` TINYINT(2) NOT NULL DEFAULT 0,
  `sks_simulasi` TINYINT(2) NOT NULL DEFAULT 0,
  
  -- Metode
  `metode_pelaksanaan` VARCHAR(50) NULL COMMENT 'Online, Offline, Hybrid',
  
  -- Kelengkapan
  `ada_sap` TINYINT(1) NOT NULL DEFAULT 0,
  `ada_silabus` TINYINT(1) NOT NULL DEFAULT 0,
  `ada_bahan_ajar` TINYINT(1) NOT NULL DEFAULT 0,
  `ada_diktat` TINYINT(1) NOT NULL DEFAULT 0,
  `ada_modul_praktikum` TINYINT(1) NOT NULL DEFAULT 0,
  
  -- Masa Berlaku
  `tanggal_mulai_efektif` DATE NULL,
  `tanggal_akhir_efektif` DATE NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_course`),
  UNIQUE KEY `uk_kode_course_prodi` (`kode_course`, `id_program_studi`),
  KEY `idx_nama_course` (`nama_course`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  KEY `idx_jenis_course` (`jenis_course`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_course_prodi` FOREIGN KEY (`id_program_studi`) REFERENCES `study_programs` (`id_program_studi`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data mata kuliah';

-- ----------------------------------------------------------------------------
-- Table: course_curriculums
-- Source: mata_kuliah_kurikulum
-- Description: Mata kuliah dalam kurikulum
-- ----------------------------------------------------------------------------
CREATE TABLE `course_curriculums` (
  `id_course_curriculum` INT(11) NOT NULL AUTO_INCREMENT,
  `id_kurikulum` INT(11) NOT NULL,
  `id_course` INT(11) NOT NULL,
  `semester_ke` TINYINT(2) NOT NULL COMMENT 'Semester ke berapa (1-8)',
  
  -- SKS (bisa berbeda dengan master course)
  `sks_total` TINYINT(2) NOT NULL,
  `sks_tatap_muka` TINYINT(2) NOT NULL,
  `sks_praktikum` TINYINT(2) NOT NULL DEFAULT 0,
  `sks_praktikum_lapangan` TINYINT(2) NOT NULL DEFAULT 0,
  `sks_simulasi` TINYINT(2) NOT NULL DEFAULT 0,
  
  -- Prasyarat
  `is_wajib` TINYINT(1) NOT NULL DEFAULT 1,
  `id_course_prasyarat` INT(11) NULL COMMENT 'Mata kuliah prasyarat',
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_course_curriculum`),
  UNIQUE KEY `uk_kurikulum_course` (`id_kurikulum`, `id_course`),
  KEY `idx_id_kurikulum` (`id_kurikulum`),
  KEY `idx_id_course` (`id_course`),
  KEY `idx_semester_ke` (`semester_ke`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_course_curr_kurikulum` FOREIGN KEY (`id_kurikulum`) REFERENCES `curriculums` (`id_kurikulum`) ON DELETE CASCADE,
  CONSTRAINT `fk_course_curr_course` FOREIGN KEY (`id_course`) REFERENCES `courses` (`id_course`) ON DELETE CASCADE,
  CONSTRAINT `fk_course_curr_prasyarat` FOREIGN KEY (`id_course_prasyarat`) REFERENCES `courses` (`id_course`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Mata kuliah dalam kurikulum';

-- ----------------------------------------------------------------------------
-- Table: course_equivalences
-- Source: wastu_matakuliah_ekuivalen
-- Description: Ekuivalensi mata kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `course_equivalences` (
  `id_equivalence` INT(11) NOT NULL AUTO_INCREMENT,
  `id_course_original` INT(11) NOT NULL COMMENT 'Mata kuliah asli',
  `id_course_equivalent` INT(11) NOT NULL COMMENT 'Mata kuliah ekuivalen',
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_equivalence`),
  UNIQUE KEY `uk_original_equivalent` (`id_course_original`, `id_course_equivalent`),
  KEY `idx_id_course_original` (`id_course_original`),
  KEY `idx_id_course_equivalent` (`id_course_equivalent`),
  CONSTRAINT `fk_equiv_original` FOREIGN KEY (`id_course_original`) REFERENCES `courses` (`id_course`) ON DELETE CASCADE,
  CONSTRAINT `fk_equiv_equivalent` FOREIGN KEY (`id_course_equivalent`) REFERENCES `courses` (`id_course`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Ekuivalensi mata kuliah';

-- ----------------------------------------------------------------------------
-- Table: course_substances
-- Source: substansi_kuliah
-- Description: Substansi/pokok bahasan mata kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `course_substances` (
  `id_substance` INT(11) NOT NULL AUTO_INCREMENT,
  `id_course` INT(11) NOT NULL,
  `nama_substance` VARCHAR(255) NOT NULL,
  `deskripsi` TEXT NULL,
  `urutan` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_substance`),
  KEY `idx_id_course` (`id_course`),
  KEY `idx_urutan` (`urutan`),
  CONSTRAINT `fk_substance_course` FOREIGN KEY (`id_course`) REFERENCES `courses` (`id_course`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Substansi/pokok bahasan mata kuliah';

-- ============================================================================
-- SECTION 5: KELAS & RUANGAN
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: classes
-- Source: wastu_kelas
-- Description: Master data kelas (homebase mahasiswa)
-- ----------------------------------------------------------------------------
CREATE TABLE `classes` (
  `id_class` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_class` VARCHAR(10) NOT NULL,
  `nama_class` VARCHAR(100) NOT NULL,
  `id_program_studi` INT(11) NOT NULL,
  `angkatan` YEAR NULL,
  `kapasitas` SMALLINT(4) NULL DEFAULT 40,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_class`),
  UNIQUE KEY `uk_kode_class` (`kode_class`),
  KEY `idx_nama_class` (`nama_class`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  KEY `idx_angkatan` (`angkatan`),
  CONSTRAINT `fk_class_prodi` FOREIGN KEY (`id_program_studi`) REFERENCES `study_programs` (`id_program_studi`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kelas homebase';

-- ----------------------------------------------------------------------------
-- Table: buildings
-- Source: wastu_gedung
-- Description: Master data gedung
-- ----------------------------------------------------------------------------
CREATE TABLE `buildings` (
  `id_building` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_building` VARCHAR(10) NOT NULL,
  `nama_building` VARCHAR(100) NOT NULL,
  `luas_building` INT(11) NULL COMMENT 'Luas dalam m2',
  `jumlah_lantai` TINYINT(2) NULL DEFAULT 1,
  `jumlah_ruangan` SMALLINT(4) NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_building`),
  UNIQUE KEY `uk_kode_building` (`kode_building`),
  KEY `idx_nama_building` (`nama_building`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data gedung';

-- ----------------------------------------------------------------------------
-- Table: rooms
-- Source: wastu_ruang
-- Description: Master data ruangan
-- ----------------------------------------------------------------------------
CREATE TABLE `rooms` (
  `id_room` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_room` VARCHAR(20) NOT NULL,
  `nama_room` VARCHAR(100) NOT NULL,
  `id_building` INT(11) NULL,
  `lantai` TINYINT(2) NULL DEFAULT 1,
  `jenis_room` ENUM('KELAS','LAB','KANTOR','AULA','LAINNYA') NOT NULL DEFAULT 'KELAS',
  `kapasitas` SMALLINT(4) NULL DEFAULT 40,
  `luas` INT(11) NULL COMMENT 'Luas dalam m2',
  `fasilitas` TEXT NULL COMMENT 'AC, Proyektor, Whiteboard, dll',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_room`),
  UNIQUE KEY `uk_kode_room` (`kode_room`),
  KEY `idx_nama_room` (`nama_room`),
  KEY `idx_id_building` (`id_building`),
  KEY `idx_jenis_room` (`jenis_room`),
  CONSTRAINT `fk_room_building` FOREIGN KEY (`id_building`) REFERENCES `buildings` (`id_building`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data ruangan';

-- ----------------------------------------------------------------------------
-- Table: class_rooms
-- Source: kelas_kuliah
-- Description: Kelas kuliah (kelas pertemuan mata kuliah)
-- ----------------------------------------------------------------------------
CREATE TABLE `class_rooms` (
  `id_class_room` INT(11) NOT NULL AUTO_INCREMENT,
  `id_program_studi` INT(11) NOT NULL,
  `id_semester` CHAR(5) NOT NULL,
  `id_course` INT(11) NOT NULL,
  `nama_class_room` VARCHAR(10) NOT NULL COMMENT 'A, B, C, D, dll',
  
  -- SKS
  `sks_total` TINYINT(2) NOT NULL,
  `sks_tatap_muka` TINYINT(2) NOT NULL,
  `sks_praktikum` TINYINT(2) NOT NULL DEFAULT 0,
  `sks_praktikum_lapangan` TINYINT(2) NOT NULL DEFAULT 0,
  `sks_simulasi` TINYINT(2) NOT NULL DEFAULT 0,
  
  -- Kapasitas & Peserta
  `kapasitas` SMALLINT(4) NULL DEFAULT 40,
  `jumlah_mahasiswa` SMALLINT(4) NULL DEFAULT 0,
  
  -- Klinik/Praktek (untuk prodi kesehatan)
  `bahasan_kasus` TEXT NULL,
  `tanggal_mulai_koas` DATE NULL,
  `tanggal_selesai_koas` DATE NULL,
  
  -- Kategori MBKM
  `kategori_mbkm` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '0=Umum, 1=MBKM',
  
  -- Status
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_class_room`),
  UNIQUE KEY `uk_prodi_semester_course_nama` (`id_program_studi`, `id_semester`, `id_course`, `nama_class_room`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_id_course` (`id_course`),
  KEY `idx_kategori_mbkm` (`kategori_mbkm`),
  
  CONSTRAINT `fk_class_room_prodi` FOREIGN KEY (`id_program_studi`) REFERENCES `study_programs` (`id_program_studi`) ON DELETE CASCADE,
  CONSTRAINT `fk_class_room_semester` FOREIGN KEY (`id_semester`) REFERENCES `semesters` (`id_semester`) ON DELETE CASCADE,
  CONSTRAINT `fk_class_room_course` FOREIGN KEY (`id_course`) REFERENCES `courses` (`id_course`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Kelas kuliah pertemuan';

-- ----------------------------------------------------------------------------
-- Table: class_room_notes
-- Source: kelas_kuliah_note
-- Description: Catatan kelas kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `class_room_notes` (
  `id_note` INT(11) NOT NULL AUTO_INCREMENT,
  `id_class_room` INT(11) NOT NULL,
  `note` TEXT NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_by` INT(11) NULL,
  PRIMARY KEY (`id_note`),
  KEY `idx_id_class_room` (`id_class_room`),
  CONSTRAINT `fk_note_class_room` FOREIGN KEY (`id_class_room`) REFERENCES `class_rooms` (`id_class_room`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Catatan kelas kuliah';

-- ----------------------------------------------------------------------------
-- Table: class_schedules
-- Source: wastu_jadwal_kuliah
-- Description: Jadwal kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `class_schedules` (
  `id_schedule` INT(11) NOT NULL AUTO_INCREMENT,
  `id_class_room` INT(11) NOT NULL,
  `id_room` INT(11) NULL,
  `hari` ENUM('SENIN','SELASA','RABU','KAMIS','JUMAT','SABTU','MINGGU') NOT NULL,
  `jam_mulai` TIME NOT NULL,
  `jam_selesai` TIME NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_schedule`),
  KEY `idx_id_class_room` (`id_class_room`),
  KEY `idx_id_room` (`id_room`),
  KEY `idx_hari` (`hari`),
  CONSTRAINT `fk_schedule_class_room` FOREIGN KEY (`id_class_room`) REFERENCES `class_rooms` (`id_class_room`) ON DELETE CASCADE,
  CONSTRAINT `fk_schedule_room` FOREIGN KEY (`id_room`) REFERENCES `rooms` (`id_room`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Jadwal kuliah';

-- ============================================================================
-- SECTION 6: VIEWS FOR REPORTING
-- ============================================================================

-- View: Program Studi Aktif dengan Detail
CREATE OR REPLACE VIEW `v_program_studi_aktif` AS
SELECT 
  sp.id_program_studi,
  sp.kode_program_studi,
  sp.nama_program_studi,
  sp.singkatan,
  d.nama_department,
  sp.status_akreditasi,
  sp.sks_lulus,
  sp.gelar_lulusan,
  sp.status_program_studi
FROM study_programs sp
LEFT JOIN departments d ON sp.id_department = d.id_department
WHERE sp.is_active = 1 AND sp.deleted_at IS NULL;

-- View: Kelas Kuliah dengan Detail Lengkap
CREATE OR REPLACE VIEW `v_kelas_kuliah_detail` AS
SELECT 
  cr.id_class_room,
  sp.nama_program_studi,
  sp.kode_program_studi,
  s.nama_semester,
  c.kode_course,
  c.nama_course,
  cr.nama_class_room,
  cr.sks_total,
  cr.kapasitas,
  cr.jumlah_mahasiswa,
  CONCAT(c.nama_course, ' - Kelas ', cr.nama_class_room) as nama_lengkap
FROM class_rooms cr
JOIN study_programs sp ON cr.id_program_studi = sp.id_program_studi
JOIN semesters s ON cr.id_semester = s.id_semester
JOIN courses c ON cr.id_course = c.id_course
WHERE cr.is_active = 1 AND cr.deleted_at IS NULL;

-- View: Jadwal Kuliah Lengkap
CREATE OR REPLACE VIEW `v_jadwal_kuliah` AS
SELECT 
  cs.id_schedule,
  sp.nama_program_studi,
  c.kode_course,
  c.nama_course,
  cr.nama_class_room,
  cs.hari,
  cs.jam_mulai,
  cs.jam_selesai,
  r.nama_room,
  b.nama_building,
  s.nama_semester
FROM class_schedules cs
JOIN class_rooms cr ON cs.id_class_room = cr.id_class_room
JOIN courses c ON cr.id_course = c.id_course
JOIN study_programs sp ON cr.id_program_studi = sp.id_program_studi
JOIN semesters s ON cr.id_semester = s.id_semester
LEFT JOIN rooms r ON cs.id_room = r.id_room
LEFT JOIN buildings b ON r.id_building = b.id_building
WHERE cs.is_active = 1 AND cs.deleted_at IS NULL;

-- View: Kurikulum Aktif dengan Detail
CREATE OR REPLACE VIEW `v_kurikulum_aktif` AS
SELECT 
  cur.id_kurikulum,
  cur.kode_kurikulum,
  cur.nama_kurikulum,
  sp.nama_program_studi,
  cur.jumlah_sks_lulus,
  cur.jumlah_semester_normal,
  s.nama_semester as semester_berlaku,
  COUNT(cc.id_course_curriculum) as jumlah_mata_kuliah
FROM curriculums cur
JOIN study_programs sp ON cur.id_program_studi = sp.id_program_studi
JOIN semesters s ON cur.id_semester_berlaku = s.id_semester
LEFT JOIN course_curriculums cc ON cur.id_kurikulum = cc.id_kurikulum AND cc.is_active = 1
WHERE cur.is_active = 1 AND cur.deleted_at IS NULL
GROUP BY cur.id_kurikulum;

-- ============================================================================
-- SECTION 7: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Function: Get total mata kuliah in kurikulum
CREATE FUNCTION `fn_count_courses_in_curriculum`(p_id_kurikulum INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_count INT;
  
  SELECT COUNT(*)
  INTO v_count
  FROM course_curriculums
  WHERE id_kurikulum = p_id_kurikulum
    AND is_active = 1
    AND deleted_at IS NULL;
  
  RETURN v_count;
END$$

-- Function: Get total SKS in kurikulum
CREATE FUNCTION `fn_sum_sks_in_curriculum`(p_id_kurikulum INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_sum INT;
  
  SELECT COALESCE(SUM(sks_total), 0)
  INTO v_sum
  FROM course_curriculums
  WHERE id_kurikulum = p_id_kurikulum
    AND is_active = 1
    AND deleted_at IS NULL;
  
  RETURN v_sum;
END$$

-- Procedure: Create class room
CREATE PROCEDURE `sp_create_class_room`(
  IN p_id_program_studi INT,
  IN p_id_semester CHAR(5),
  IN p_id_course INT,
  IN p_nama_class_room VARCHAR(10),
  IN p_kapasitas SMALLINT
)
BEGIN
  DECLARE v_sks_total TINYINT;
  DECLARE v_sks_tm TINYINT;
  DECLARE v_sks_prak TINYINT;
  
  -- Get SKS from course
  SELECT sks_total, sks_tatap_muka, sks_praktikum
  INTO v_sks_total, v_sks_tm, v_sks_prak
  FROM courses
  WHERE id_course = p_id_course;
  
  -- Insert class room
  INSERT INTO class_rooms (
    id_program_studi, id_semester, id_course, nama_class_room,
    sks_total, sks_tatap_muka, sks_praktikum, kapasitas
  ) VALUES (
    p_id_program_studi, p_id_semester, p_id_course, p_nama_class_room,
    v_sks_total, v_sks_tm, v_sks_prak, p_kapasitas
  );
END$$

-- Procedure: Update jumlah mahasiswa in class room
CREATE PROCEDURE `sp_update_jumlah_mahasiswa_kelas`(
  IN p_id_class_room INT
)
BEGIN
  DECLARE v_jumlah INT;
  
  -- Count from enrollment service (will be cross-service call)
  -- For now, just set to 0
  SET v_jumlah = 0;
  
  UPDATE class_rooms
  SET jumlah_mahasiswa = v_jumlah,
      updated_at = NOW()
  WHERE id_class_room = p_id_class_room;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 8: TRIGGERS
-- ============================================================================

DELIMITER $$

-- Trigger: Auto update timestamp
CREATE TRIGGER `trg_update_class_room_timestamp`
BEFORE UPDATE ON `class_rooms`
FOR EACH ROW
BEGIN
  SET NEW.updated_at = NOW();
END$$

-- Trigger: Validate schedule time
CREATE TRIGGER `trg_validate_schedule_time`
BEFORE INSERT ON `class_schedules`
FOR EACH ROW
BEGIN
  IF NEW.jam_selesai <= NEW.jam_mulai THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Jam selesai harus lebih besar dari jam mulai';
  END IF;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 9: INDEXES OPTIMIZATION
-- ============================================================================

ALTER TABLE `courses`
  ADD INDEX `idx_kode_nama` (`kode_course`, `nama_course`),
  ADD INDEX `idx_prodi_jenis` (`id_program_studi`, `jenis_course`);

ALTER TABLE `class_rooms`
  ADD INDEX `idx_semester_prodi` (`id_semester`, `id_program_studi`),
  ADD INDEX `idx_course_semester` (`id_course`, `id_semester`);

ALTER TABLE `class_schedules`
  ADD INDEX `idx_hari_jam` (`hari`, `jam_mulai`);

-- ============================================================================
-- END OF ACADEMIC SERVICE SCHEMA
-- ============================================================================

SELECT 'Academic Service Database Created Successfully!' as Status,
       'Total Tables: 21 (2 ref + 19 main)' as Info;
