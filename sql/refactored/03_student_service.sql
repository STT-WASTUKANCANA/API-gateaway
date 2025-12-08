-- ============================================================================
-- SIMAK STUDENT SERVICE
-- Database: simak_student
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Service untuk mengelola data mahasiswa, PMB, dan aktivitas
-- Dependencies: simak_masterdata, simak_hrm
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_student`;

-- Create database
CREATE DATABASE `simak_student` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_student`;

-- ============================================================================
-- SECTION 1: REFERENCE TABLES (STUDENT SPECIFIC)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_status_mahasiswa
-- Source: status_mahasiswa
-- Description: Master data status mahasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_status_mahasiswa` (
  `id_status_mahasiswa` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_status` VARCHAR(10) NOT NULL,
  `nama_status_mahasiswa` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_status_mahasiswa`),
  UNIQUE KEY `uk_kode_status` (`kode_status`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data status mahasiswa';

-- Initial data
INSERT INTO `ref_status_mahasiswa` (`kode_status`, `nama_status_mahasiswa`) VALUES
('AKTIF', 'Aktif Kuliah'),
('CUTI', 'Cuti Akademik'),
('NONAKTIF', 'Non Aktif'),
('LULUS', 'Lulus'),
('DO', 'Drop Out'),
('MUNDUR', 'Mengundurkan Diri'),
('MENINGGAL', 'Meninggal Dunia'),
('PINDAH', 'Pindah Perguruan Tinggi'),
('SKORSING', 'Skorsing');

-- ----------------------------------------------------------------------------
-- Table: ref_jalur_pendaftaran
-- Description: Master data jalur penerimaan mahasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jalur_pendaftaran` (
  `id_jalur_pendaftaran` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jalur` VARCHAR(10) NOT NULL,
  `nama_jalur_pendaftaran` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `kuota` INT(11) NULL DEFAULT 0,
  `biaya_pendaftaran` DECIMAL(15,2) NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jalur_pendaftaran`),
  UNIQUE KEY `uk_kode_jalur` (`kode_jalur`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jalur penerimaan mahasiswa';

-- Initial data
INSERT INTO `ref_jalur_pendaftaran` (`kode_jalur`, `nama_jalur_pendaftaran`) VALUES
('SNMPTN', 'Seleksi Nasional Masuk Perguruan Tinggi Negeri'),
('SBMPTN', 'Seleksi Bersama Masuk Perguruan Tinggi Negeri'),
('MANDIRI', 'Jalur Mandiri'),
('PRESTASI', 'Jalur Prestasi'),
('BEASISWA', 'Jalur Beasiswa'),
('ALIH_JNJ', 'Alih Jenjang'),
('PINDAHAN', 'Mahasiswa Pindahan');

-- ----------------------------------------------------------------------------
-- Table: ref_beasiswa
-- Source: wastu_beasiswa
-- Description: Master data beasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_beasiswa` (
  `id_beasiswa` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_beasiswa` VARCHAR(20) NOT NULL,
  `nama_beasiswa` VARCHAR(255) NOT NULL,
  `jenis_beasiswa` ENUM('PENUH','SEBAGIAN','BANTUAN') NOT NULL DEFAULT 'SEBAGIAN',
  `penyelenggara` VARCHAR(255) NULL,
  `nominal_beasiswa` DECIMAL(15,2) NULL DEFAULT 0,
  `durasi_bulan` INT(11) NULL COMMENT 'Durasi beasiswa dalam bulan',
  `syarat_ipk_minimal` DECIMAL(3,2) NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_beasiswa`),
  UNIQUE KEY `uk_kode_beasiswa` (`kode_beasiswa`),
  KEY `idx_jenis_beasiswa` (`jenis_beasiswa`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data beasiswa';

-- Initial data
INSERT INTO `ref_beasiswa` (`kode_beasiswa`, `nama_beasiswa`, `jenis_beasiswa`, `penyelenggara`) VALUES
('NONE', 'Tidak Ada Beasiswa', 'BANTUAN', 'Internal'),
('BIDIKMISI', 'Bidikmisi/KIP Kuliah', 'PENUH', 'Pemerintah'),
('PPA', 'Peningkatan Prestasi Akademik', 'SEBAGIAN', 'Pemerintah'),
('BBM', 'Bantuan Belajar Mahasiswa', 'SEBAGIAN', 'Internal'),
('PRESTASI', 'Beasiswa Prestasi', 'SEBAGIAN', 'Internal');

-- ============================================================================
-- SECTION 2: MAHASISWA TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: students
-- Merged from: mahasiswa, mahasiswa_pmb
-- Description: Master data biodata mahasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `students` (
  `id_student` INT(11) NOT NULL AUTO_INCREMENT,
  `nisn` VARCHAR(20) NULL UNIQUE,
  `nik` CHAR(16) NULL UNIQUE,
  `nama_mahasiswa` VARCHAR(255) NOT NULL,
  `jenis_kelamin` ENUM('L','P') NOT NULL,
  `tempat_lahir` VARCHAR(100) NULL,
  `tanggal_lahir` DATE NULL,
  `golongan_darah` ENUM('A','B','AB','O','-') NULL,
  
  -- Data Agama & Kewarganegaraan
  `id_agama` INT(11) NULL COMMENT 'FK to masterdata.ref_agama',
  `id_kebutuhan_khusus` INT(11) NULL COMMENT 'FK to masterdata.ref_kebutuhan_khusus',
  `kewarganegaraan` CHAR(5) NULL DEFAULT 'ID' COMMENT 'FK to masterdata.ref_negara',
  
  -- Alamat Mahasiswa
  `alamat_jalan` VARCHAR(255) NULL,
  `alamat_rt` VARCHAR(3) NULL,
  `alamat_rw` VARCHAR(3) NULL,
  `alamat_dusun` VARCHAR(100) NULL,
  `alamat_kelurahan` VARCHAR(100) NULL,
  `id_kelurahan` INT(11) NULL COMMENT 'FK to masterdata.ref_subdistricts',
  `id_kecamatan` INT(11) NULL COMMENT 'FK to masterdata.ref_districts',
  `id_kota` INT(11) NULL COMMENT 'FK to masterdata.ref_cities',
  `id_provinsi` INT(11) NULL COMMENT 'FK to masterdata.ref_provinces',
  `kode_pos` VARCHAR(10) NULL,
  
  -- Tempat Tinggal & Transportasi
  `id_jenis_tinggal` INT(11) NULL COMMENT 'FK to masterdata.ref_jenis_tinggal',
  `id_alat_transportasi` INT(11) NULL COMMENT 'FK to masterdata.ref_alat_transportasi',
  
  -- Kontak
  `telepon_rumah` VARCHAR(20) NULL,
  `telepon_seluler` VARCHAR(20) NULL,
  `email_pribadi` VARCHAR(100) NULL,
  
  -- KPS/KIP
  `penerima_kps` TINYINT(1) NULL DEFAULT 0,
  `nomor_kps` VARCHAR(40) NULL,
  
  -- Data Orang Tua - Ayah
  `nama_ayah` VARCHAR(255) NULL,
  `nik_ayah` VARCHAR(16) NULL,
  `tempat_lahir_ayah` VARCHAR(100) NULL,
  `tanggal_lahir_ayah` DATE NULL,
  `id_pendidikan_ayah` INT(11) NULL COMMENT 'FK to masterdata.ref_jenjang_pendidikan',
  `id_pekerjaan_ayah` INT(11) NULL COMMENT 'FK to masterdata.ref_pekerjaan',
  `id_penghasilan_ayah` INT(11) NULL COMMENT 'FK to masterdata.ref_penghasilan',
  `id_kebutuhan_khusus_ayah` INT(11) NULL COMMENT 'FK to masterdata.ref_kebutuhan_khusus',
  `alamat_ayah` TEXT NULL,
  `rt_ayah` VARCHAR(3) NULL,
  `rw_ayah` VARCHAR(3) NULL,
  `kode_pos_ayah` VARCHAR(10) NULL,
  
  -- Data Orang Tua - Ibu
  `nama_ibu_kandung` VARCHAR(255) NULL,
  `nik_ibu` VARCHAR(16) NULL,
  `tempat_lahir_ibu` VARCHAR(100) NULL,
  `tanggal_lahir_ibu` DATE NULL,
  `id_pendidikan_ibu` INT(11) NULL COMMENT 'FK to masterdata.ref_jenjang_pendidikan',
  `id_pekerjaan_ibu` INT(11) NULL COMMENT 'FK to masterdata.ref_pekerjaan',
  `id_penghasilan_ibu` INT(11) NULL COMMENT 'FK to masterdata.ref_penghasilan',
  `id_kebutuhan_khusus_ibu` INT(11) NULL COMMENT 'FK to masterdata.ref_kebutuhan_khusus',
  `alamat_ibu` TEXT NULL,
  `rt_ibu` VARCHAR(3) NULL,
  `rw_ibu` VARCHAR(3) NULL,
  `kode_pos_ibu` VARCHAR(10) NULL,
  
  -- Data Wali (jika ada)
  `nama_wali` VARCHAR(255) NULL,
  `tanggal_lahir_wali` DATE NULL,
  `id_pendidikan_wali` INT(11) NULL,
  `id_pekerjaan_wali` INT(11) NULL,
  `id_penghasilan_wali` INT(11) NULL,
  
  -- Lainnya
  `ukuran_almamater` VARCHAR(5) NULL COMMENT 'S, M, L, XL, XXL',
  `npwp` VARCHAR(20) NULL,
  `foto` VARCHAR(255) NULL,
  
  -- Social Media
  `facebook` VARCHAR(100) NULL,
  `instagram` VARCHAR(100) NULL,
  `twitter` VARCHAR(100) NULL,
  
  -- System fields
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  `created_by` INT(11) NULL,
  `updated_by` INT(11) NULL,
  
  PRIMARY KEY (`id_student`),
  UNIQUE KEY `uk_nisn` (`nisn`),
  UNIQUE KEY `uk_nik` (`nik`),
  KEY `idx_nama_mahasiswa` (`nama_mahasiswa`),
  KEY `idx_jenis_kelamin` (`jenis_kelamin`),
  KEY `idx_tanggal_lahir` (`tanggal_lahir`),
  KEY `idx_id_provinsi` (`id_provinsi`),
  KEY `idx_id_kota` (`id_kota`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data biodata mahasiswa';

-- ----------------------------------------------------------------------------
-- Table: student_registrations
-- Merged from: mahasiswa_pt, mahasiswa_pt_email, mahasiswa_pt_pmb
-- Description: Data registrasi mahasiswa di program studi
-- ----------------------------------------------------------------------------
CREATE TABLE `student_registrations` (
  `id_registration` INT(11) NOT NULL AUTO_INCREMENT,
  `id_student` INT(11) NOT NULL,
  `id_program_studi` INT(11) NOT NULL COMMENT 'FK to academic.study_programs',
  `nim` VARCHAR(24) NOT NULL UNIQUE,
  `id_feeder` VARCHAR(255) NULL COMMENT 'ID dari feeder PDDIKTI',
  
  -- Pendaftaran
  `id_jalur_pendaftaran` INT(11) NULL,
  `kode_pendaftaran` VARCHAR(20) NULL,
  `tanggal_masuk` DATE NULL,
  `semester_mulai` VARCHAR(5) NULL COMMENT 'FK to academic.semester',
  
  -- Asal Sekolah/Kampus
  `id_sekolah_asal` INT(11) NULL COMMENT 'FK to academic.satuan_pendidikan',
  `asal_sekolah_nama` VARCHAR(255) NULL,
  `nomor_skhun` VARCHAR(50) NULL,
  `pernah_paud` TINYINT(1) NULL DEFAULT 0,
  `pernah_tk` TINYINT(1) NULL DEFAULT 0,
  
  -- Transfer/Pindahan
  `is_pindahan` TINYINT(1) NOT NULL DEFAULT 0,
  `nama_pt_asal` VARCHAR(255) NULL,
  `nama_prodi_asal` VARCHAR(255) NULL,
  `sks_diakui` TINYINT(3) NULL DEFAULT 0,
  
  -- Beasiswa
  `id_beasiswa` INT(11) NULL,
  
  -- Wali Dosen
  `id_dosen_wali` INT(11) NULL COMMENT 'FK to hrm.dosen',
  
  -- Kelas & Kurikulum
  `id_kurikulum` INT(11) NULL COMMENT 'FK to academic.curriculum',
  `id_kelas` VARCHAR(5) NULL COMMENT 'FK to academic.classes (home base)',
  
  -- Status
  `id_status_mahasiswa` INT(11) NOT NULL DEFAULT 1 COMMENT 'FK to ref_status_mahasiswa',
  
  -- Jika Keluar/Lulus
  `id_jenis_keluar` INT(11) NULL COMMENT 'FK to masterdata.ref_jenis_keluar',
  `tanggal_keluar` DATE NULL,
  `keterangan_keluar` TEXT NULL,
  
  -- Kelulusan
  `jalur_skripsi` TINYINT(1) NULL COMMENT '1=Skripsi, 2=Non Skripsi',
  `judul_tugas_akhir` TEXT NULL,
  `tanggal_mulai_bimbingan` DATE NULL,
  `tanggal_selesai_bimbingan` DATE NULL,
  `nomor_sk_yudisium` VARCHAR(50) NULL,
  `tanggal_sk_yudisium` DATE NULL,
  `ipk` DECIMAL(3,2) NULL,
  `nomor_seri_ijazah` VARCHAR(50) NULL,
  `nomor_transkrip_nilai` VARCHAR(50) NULL,
  `nomor_sertifikat_profesi` VARCHAR(50) NULL,
  
  -- Kontak
  `email_student` VARCHAR(100) NULL COMMENT 'Email institusi mahasiswa',
  `pin` VARCHAR(50) NULL COMMENT 'PIN untuk akses tertentu',
  
  -- Pesan & Kesan Alumni
  `pesan` TEXT NULL,
  `kesan` TEXT NULL,
  
  -- System fields
  `password` VARCHAR(255) NULL COMMENT 'Hashed password untuk login',
  `id_level_user` TINYINT(4) DEFAULT 4 COMMENT 'Level akses: 4=Mahasiswa',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  `created_by` INT(11) NULL,
  `updated_by` INT(11) NULL,
  
  PRIMARY KEY (`id_registration`),
  UNIQUE KEY `uk_nim` (`nim`),
  KEY `idx_id_student` (`id_student`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  KEY `idx_semester_mulai` (`semester_mulai`),
  KEY `idx_id_status_mahasiswa` (`id_status_mahasiswa`),
  KEY `idx_id_dosen_wali` (`id_dosen_wali`),
  KEY `idx_id_kelas` (`id_kelas`),
  KEY `idx_email_student` (`email_student`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_registration_student` FOREIGN KEY (`id_student`) REFERENCES `students` (`id_student`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_registration_jalur` FOREIGN KEY (`id_jalur_pendaftaran`) REFERENCES `ref_jalur_pendaftaran` (`id_jalur_pendaftaran`) ON UPDATE CASCADE,
  CONSTRAINT `fk_registration_beasiswa` FOREIGN KEY (`id_beasiswa`) REFERENCES `ref_beasiswa` (`id_beasiswa`) ON UPDATE CASCADE,
  CONSTRAINT `fk_registration_status` FOREIGN KEY (`id_status_mahasiswa`) REFERENCES `ref_status_mahasiswa` (`id_status_mahasiswa`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Data registrasi mahasiswa di program studi';

-- ----------------------------------------------------------------------------
-- Table: student_semester_activities
-- Source: kuliah_mahasiswa
-- Description: Aktivitas kuliah mahasiswa per semester
-- ----------------------------------------------------------------------------
CREATE TABLE `student_semester_activities` (
  `id_activity` INT(11) NOT NULL AUTO_INCREMENT,
  `id_registration` INT(11) NOT NULL,
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semester',
  
  -- Nilai Semester
  `ips` DECIMAL(3,2) NULL DEFAULT 0.00 COMMENT 'Indeks Prestasi Semester',
  `sks_semester` TINYINT(3) NULL DEFAULT 0,
  `bobot_semester` SMALLINT(5) NULL DEFAULT 0,
  
  -- Nilai Kumulatif
  `ipk` DECIMAL(3,2) NULL DEFAULT 0.00 COMMENT 'Indeks Prestasi Kumulatif',
  `sks_total` TINYINT(3) NULL DEFAULT 0,
  `bobot_total` SMALLINT(5) NULL DEFAULT 0,
  
  -- Status Mahasiswa di Semester Ini
  `id_status_mahasiswa` INT(11) NOT NULL COMMENT 'FK to ref_status_mahasiswa',
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_activity`),
  UNIQUE KEY `uk_registration_semester` (`id_registration`, `id_semester`),
  KEY `idx_id_registration` (`id_registration`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_ipk` (`ipk`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_activity_registration` FOREIGN KEY (`id_registration`) REFERENCES `student_registrations` (`id_registration`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_activity_status` FOREIGN KEY (`id_status_mahasiswa`) REFERENCES `ref_status_mahasiswa` (`id_status_mahasiswa`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Aktivitas kuliah mahasiswa per semester';

-- ----------------------------------------------------------------------------
-- Table: student_semester_registrations
-- Source: regmhs
-- Description: Registrasi/herregistrasi mahasiswa per semester
-- ----------------------------------------------------------------------------
CREATE TABLE `student_semester_registrations` (
  `id_semester_registration` BIGINT(20) NOT NULL AUTO_INCREMENT,
  `id_registration` INT(11) NOT NULL,
  `id_tahun_ajaran` VARCHAR(5) NOT NULL COMMENT 'FK to academic.academic_year',
  `nim` VARCHAR(24) NOT NULL,
  `tanggal_registrasi` DATE NOT NULL,
  
  -- Status Pembayaran
  `status_pembayaran` ENUM('BELUM_BAYAR','DISPENSASI','LUNAS') NOT NULL DEFAULT 'BELUM_BAYAR',
  `keterangan` VARCHAR(255) NULL,
  
  -- Validasi
  `is_validated` TINYINT(1) NOT NULL DEFAULT 0,
  `validated_at` TIMESTAMP NULL,
  `validated_by` INT(11) NULL COMMENT 'ID user yang validasi',
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_semester_registration`),
  UNIQUE KEY `uk_registration_tahun` (`id_registration`, `id_tahun_ajaran`),
  KEY `idx_id_registration` (`id_registration`),
  KEY `idx_nim` (`nim`),
  KEY `idx_id_tahun_ajaran` (`id_tahun_ajaran`),
  KEY `idx_status_pembayaran` (`status_pembayaran`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_sem_reg_registration` FOREIGN KEY (`id_registration`) REFERENCES `student_registrations` (`id_registration`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Registrasi mahasiswa per semester';

-- ----------------------------------------------------------------------------
-- Table: student_leaves
-- Source: wastu_cuti
-- Description: Data cuti akademik mahasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `student_leaves` (
  `id_leave` INT(11) NOT NULL AUTO_INCREMENT,
  `id_registration` INT(11) NOT NULL,
  `id_semester` CHAR(5) NOT NULL,
  
  -- Detail Cuti
  `jenis_cuti` ENUM('AKADEMIK','SAKIT','KELUARGA','LAINNYA') NOT NULL DEFAULT 'AKADEMIK',
  `alasan_cuti` TEXT NOT NULL,
  `tanggal_pengajuan` DATE NOT NULL,
  `tanggal_mulai_cuti` DATE NOT NULL,
  `tanggal_selesai_cuti` DATE NULL,
  `durasi_semester` TINYINT(2) NOT NULL DEFAULT 1 COMMENT 'Durasi cuti dalam semester',
  
  -- File Pendukung
  `file_pengajuan` VARCHAR(255) NULL,
  `file_surat_keterangan` VARCHAR(255) NULL,
  
  -- Approval
  `status_pengajuan` ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `tanggal_approval` TIMESTAMP NULL,
  `approved_by` INT(11) NULL COMMENT 'ID dosen/staff yang approve',
  `catatan_approval` TEXT NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_leave`),
  KEY `idx_id_registration` (`id_registration`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_status_pengajuan` (`status_pengajuan`),
  KEY `idx_tanggal_pengajuan` (`tanggal_pengajuan`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_leave_registration` FOREIGN KEY (`id_registration`) REFERENCES `student_registrations` (`id_registration`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Data cuti akademik mahasiswa';

-- ----------------------------------------------------------------------------
-- Table: student_leave_details
-- Source: wastu_cuti_detail
-- Description: Detail semester cuti mahasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `student_leave_details` (
  `id_leave_detail` INT(11) NOT NULL AUTO_INCREMENT,
  `id_leave` INT(11) NOT NULL,
  `id_semester` CHAR(5) NOT NULL,
  `keterangan` TEXT NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_leave_detail`),
  KEY `idx_id_leave` (`id_leave`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_leave_detail_leave` FOREIGN KEY (`id_leave`) REFERENCES `student_leaves` (`id_leave`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Detail semester cuti mahasiswa';

-- ----------------------------------------------------------------------------
-- Table: student_sispor
-- Source: wastu_sispor_user
-- Description: Data mahasiswa pengguna sistem informasi olahraga/organisasi
-- ----------------------------------------------------------------------------
CREATE TABLE `student_sispor` (
  `id_sispor` INT(11) NOT NULL AUTO_INCREMENT,
  `id_registration` INT(11) NOT NULL,
  `nama_user` VARCHAR(255) NOT NULL,
  `username` VARCHAR(50) NOT NULL UNIQUE,
  `password` VARCHAR(255) NOT NULL,
  `role_sispor` INT(11) NOT NULL COMMENT 'Role dalam organisasi',
  `division` INT(11) NOT NULL COMMENT 'Divisi organisasi',
  `is_kepala_divisi` TINYINT(1) NOT NULL DEFAULT 0,
  `child_division` VARCHAR(100) NULL COMMENT 'Sub divisi',
  `is_struktural` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1=Struktural, 0=Anggota',
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_sispor`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_id_registration` (`id_registration`),
  KEY `idx_role_sispor` (`role_sispor`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_sispor_registration` FOREIGN KEY (`id_registration`) REFERENCES `student_registrations` (`id_registration`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Data mahasiswa pengguna sistem informasi olahraga/organisasi';

-- ============================================================================
-- SECTION 3: VIEWS FOR REPORTING & BACKWARD COMPATIBILITY
-- ============================================================================

-- View: Mahasiswa Aktif dengan Detail
CREATE OR REPLACE VIEW `v_mahasiswa_aktif` AS
SELECT 
  sr.id_registration,
  sr.nim,
  s.nama_mahasiswa,
  s.jenis_kelamin,
  s.tempat_lahir,
  s.tanggal_lahir,
  s.telepon_seluler,
  s.email_pribadi,
  sr.email_student,
  sr.id_program_studi,
  sr.semester_mulai,
  sr.id_kelas,
  sr.ipk,
  rsm.nama_status_mahasiswa,
  TIMESTAMPDIFF(YEAR, s.tanggal_lahir, CURDATE()) as usia,
  CONCAT_WS(', ', s.alamat_jalan, s.alamat_kelurahan) as alamat_singkat
FROM student_registrations sr
JOIN students s ON sr.id_student = s.id_student
JOIN ref_status_mahasiswa rsm ON sr.id_status_mahasiswa = rsm.id_status_mahasiswa
WHERE sr.is_active = 1 
  AND sr.deleted_at IS NULL
  AND rsm.kode_status = 'AKTIF';

-- View: Mahasiswa dengan Data Orang Tua
CREATE OR REPLACE VIEW `v_mahasiswa_ortu` AS
SELECT 
  sr.nim,
  s.nama_mahasiswa,
  s.nama_ayah,
  s.telepon_seluler as telp_mahasiswa,
  s.nama_ibu_kandung,
  CONCAT_WS(', ', s.alamat_ayah, s.rt_ayah, s.rw_ayah) as alamat_ortu,
  sr.id_program_studi
FROM students s
JOIN student_registrations sr ON s.id_student = sr.id_student
WHERE sr.is_active = 1 AND sr.deleted_at IS NULL;

-- View: Rekap Mahasiswa per Status
CREATE OR REPLACE VIEW `v_rekap_status_mahasiswa` AS
SELECT 
  rsm.nama_status_mahasiswa,
  COUNT(sr.id_registration) as jumlah_mahasiswa,
  sr.id_program_studi
FROM student_registrations sr
JOIN ref_status_mahasiswa rsm ON sr.id_status_mahasiswa = rsm.id_status_mahasiswa
WHERE sr.is_active = 1 AND sr.deleted_at IS NULL
GROUP BY rsm.nama_status_mahasiswa, sr.id_program_studi;

-- View: Mahasiswa Lulus
CREATE OR REPLACE VIEW `v_mahasiswa_lulus` AS
SELECT 
  sr.nim,
  s.nama_mahasiswa,
  sr.id_program_studi,
  sr.ipk,
  sr.tanggal_sk_yudisium,
  sr.nomor_seri_ijazah,
  sr.judul_tugas_akhir,
  YEAR(sr.tanggal_sk_yudisium) as tahun_lulus
FROM student_registrations sr
JOIN students s ON sr.id_student = s.id_student
JOIN ref_status_mahasiswa rsm ON sr.id_status_mahasiswa = rsm.id_status_mahasiswa
WHERE rsm.kode_status = 'LULUS'
  AND sr.deleted_at IS NULL;

-- View: Penerima Beasiswa
CREATE OR REPLACE VIEW `v_penerima_beasiswa` AS
SELECT 
  sr.nim,
  s.nama_mahasiswa,
  sr.id_program_studi,
  rb.nama_beasiswa,
  rb.jenis_beasiswa,
  rb.nominal_beasiswa,
  sr.ipk
FROM student_registrations sr
JOIN students s ON sr.id_student = s.id_student
JOIN ref_beasiswa rb ON sr.id_beasiswa = rb.id_beasiswa
WHERE sr.id_beasiswa IS NOT NULL
  AND rb.kode_beasiswa != 'NONE'
  AND sr.is_active = 1
  AND sr.deleted_at IS NULL;

-- ============================================================================
-- SECTION 4: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Function: Calculate age from birth date
CREATE FUNCTION `fn_calculate_age`(p_birth_date DATE)
RETURNS INT
DETERMINISTIC
BEGIN
  RETURN TIMESTAMPDIFF(YEAR, p_birth_date, CURDATE());
END$$

-- Function: Get total mahasiswa aktif by program studi
CREATE FUNCTION `fn_count_active_students`(p_id_program_studi INT)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_count INT;
  
  SELECT COUNT(*)
  INTO v_count
  FROM student_registrations sr
  JOIN ref_status_mahasiswa rsm ON sr.id_status_mahasiswa = rsm.id_status_mahasiswa
  WHERE sr.id_program_studi = p_id_program_studi
    AND rsm.kode_status = 'AKTIF'
    AND sr.is_active = 1
    AND sr.deleted_at IS NULL;
  
  RETURN v_count;
END$$

-- Procedure: Update IPK mahasiswa
CREATE PROCEDURE `sp_update_ipk`(
  IN p_id_registration INT,
  IN p_id_semester CHAR(5)
)
BEGIN
  DECLARE v_total_bobot DECIMAL(10,2);
  DECLARE v_total_sks INT;
  DECLARE v_ipk DECIMAL(3,2);
  
  -- Hitung total bobot dan SKS dari semua semester
  SELECT 
    COALESCE(SUM(bobot_total), 0),
    COALESCE(SUM(sks_total), 0)
  INTO v_total_bobot, v_total_sks
  FROM student_semester_activities
  WHERE id_registration = p_id_registration
    AND is_active = 1
    AND deleted_at IS NULL;
  
  -- Hitung IPK
  IF v_total_sks > 0 THEN
    SET v_ipk = v_total_bobot / v_total_sks;
  ELSE
    SET v_ipk = 0.00;
  END IF;
  
  -- Update IPK di student_registrations
  UPDATE student_registrations
  SET ipk = v_ipk,
      updated_at = NOW()
  WHERE id_registration = p_id_registration;
  
END$$

-- Procedure: Register mahasiswa semester
CREATE PROCEDURE `sp_register_semester`(
  IN p_id_registration INT,
  IN p_id_tahun_ajaran VARCHAR(5),
  IN p_nim VARCHAR(24)
)
BEGIN
  INSERT INTO student_semester_registrations (
    id_registration, id_tahun_ajaran, nim, tanggal_registrasi, status_pembayaran
  ) VALUES (
    p_id_registration, p_id_tahun_ajaran, p_nim, CURDATE(), 'BELUM_BAYAR'
  )
  ON DUPLICATE KEY UPDATE
    tanggal_registrasi = CURDATE(),
    updated_at = NOW();
END$$

-- Procedure: Approve cuti mahasiswa
CREATE PROCEDURE `sp_approve_cuti`(
  IN p_id_leave INT,
  IN p_approved_by INT,
  IN p_status ENUM('APPROVED','REJECTED'),
  IN p_catatan TEXT
)
BEGIN
  UPDATE student_leaves
  SET status_pengajuan = p_status,
      tanggal_approval = NOW(),
      approved_by = p_approved_by,
      catatan_approval = p_catatan,
      updated_at = NOW()
  WHERE id_leave = p_id_leave;
  
  -- Jika approved, update status mahasiswa jadi CUTI
  IF p_status = 'APPROVED' THEN
    UPDATE student_registrations sr
    JOIN student_leaves sl ON sr.id_registration = sl.id_registration
    SET sr.id_status_mahasiswa = (SELECT id_status_mahasiswa FROM ref_status_mahasiswa WHERE kode_status = 'CUTI')
    WHERE sl.id_leave = p_id_leave;
  END IF;
END$$

-- Procedure: Graduate student
CREATE PROCEDURE `sp_graduate_student`(
  IN p_id_registration INT,
  IN p_tanggal_yudisium DATE,
  IN p_nomor_sk VARCHAR(50),
  IN p_nomor_ijazah VARCHAR(50)
)
BEGIN
  DECLARE v_id_status_lulus INT;
  
  -- Get ID status LULUS
  SELECT id_status_mahasiswa INTO v_id_status_lulus
  FROM ref_status_mahasiswa
  WHERE kode_status = 'LULUS';
  
  -- Update student registration
  UPDATE student_registrations
  SET id_status_mahasiswa = v_id_status_lulus,
      tanggal_sk_yudisium = p_tanggal_yudisium,
      nomor_sk_yudisium = p_nomor_sk,
      nomor_seri_ijazah = p_nomor_ijazah,
      updated_at = NOW()
  WHERE id_registration = p_id_registration;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 5: TRIGGERS
-- ============================================================================

DELIMITER $$

-- Trigger: Auto generate email student saat insert
CREATE TRIGGER `trg_generate_email_student`
BEFORE INSERT ON `student_registrations`
FOR EACH ROW
BEGIN
  IF NEW.email_student IS NULL OR NEW.email_student = '' THEN
    SET NEW.email_student = CONCAT(NEW.nim, '@student.institusi.ac.id');
  END IF;
END$$

-- Trigger: Validate NIM format
CREATE TRIGGER `trg_validate_nim_insert`
BEFORE INSERT ON `student_registrations`
FOR EACH ROW
BEGIN
  IF LENGTH(NEW.nim) < 6 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'NIM harus minimal 6 karakter';
  END IF;
END$$

CREATE TRIGGER `trg_validate_nim_update`
BEFORE UPDATE ON `student_registrations`
FOR EACH ROW
BEGIN
  IF LENGTH(NEW.nim) < 6 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'NIM harus minimal 6 karakter';
  END IF;
END$$

-- Trigger: Update timestamp pada student_semester_activities
CREATE TRIGGER `trg_update_activity_timestamp`
BEFORE UPDATE ON `student_semester_activities`
FOR EACH ROW
BEGIN
  SET NEW.updated_at = NOW();
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 6: INDEXES OPTIMIZATION
-- ============================================================================

-- Additional composite indexes
ALTER TABLE `students`
  ADD INDEX `idx_nama_nik` (`nama_mahasiswa`, `nik`),
  ADD INDEX `idx_provinsi_kota` (`id_provinsi`, `id_kota`);

ALTER TABLE `student_registrations`
  ADD INDEX `idx_prodi_status` (`id_program_studi`, `id_status_mahasiswa`),
  ADD INDEX `idx_nim_aktif` (`nim`, `is_active`),
  ADD INDEX `idx_tahun_lulus` (`tanggal_sk_yudisium`);

ALTER TABLE `student_semester_activities`
  ADD INDEX `idx_semester_ipk` (`id_semester`, `ipk`);

ALTER TABLE `student_semester_registrations`
  ADD INDEX `idx_tahun_status` (`id_tahun_ajaran`, `status_pembayaran`);

-- ============================================================================
-- END OF STUDENT SERVICE SCHEMA
-- ============================================================================

-- Grant privileges (adjust as needed)
-- CREATE USER IF NOT EXISTS 'simak_student'@'localhost' IDENTIFIED BY 'YourSecurePassword';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON simak_student.* TO 'simak_student'@'localhost';
-- FLUSH PRIVILEGES;

SELECT 'Student Service Database Created Successfully!' as Status,
       'Total Tables: 13 (3 ref + 10 main)' as Info;
