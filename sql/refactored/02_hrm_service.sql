-- ============================================================================
-- SIMAK HUMAN RESOURCE MANAGEMENT SERVICE
-- Database: simak_hrm
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Service untuk mengelola data dosen, pegawai, dan struktural
-- Dependencies: simak_masterdata (ref_agama, ref_wilayah, dll)
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_hrm`;

-- Create database
CREATE DATABASE `simak_hrm` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_hrm`;

-- ============================================================================
-- SECTION 1: REFERENCE TABLES (HRM SPECIFIC)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_ikatan_kerja
-- Source: ikatan_kerja_dosen
-- Description: Master data ikatan kerja dosen (PNS, CPNS, Honorer, dll)
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_ikatan_kerja` (
  `id_ikatan_kerja` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_ikatan_kerja` VARCHAR(10) NOT NULL,
  `nama_ikatan_kerja` VARCHAR(128) NOT NULL,
  `keterangan` VARCHAR(255) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_ikatan_kerja`),
  UNIQUE KEY `uk_kode_ikatan_kerja` (`kode_ikatan_kerja`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data ikatan kerja dosen';

-- Initial data
INSERT INTO `ref_ikatan_kerja` (`kode_ikatan_kerja`, `nama_ikatan_kerja`, `keterangan`) VALUES
('PNS', 'Pegawai Negeri Sipil', 'Dosen PNS'),
('CPNS', 'Calon Pegawai Negeri Sipil', 'Dosen CPNS'),
('TETAP', 'Dosen Tetap Yayasan', 'Dosen tetap non PNS'),
('HONORER', 'Dosen Honorer', 'Dosen tidak tetap'),
('KONTRAK', 'Dosen Kontrak', 'Dosen dengan kontrak tertentu'),
('LB', 'Dosen Luar Biasa', 'Dosen tidak tetap dari luar institusi');

-- ----------------------------------------------------------------------------
-- Table: ref_jabatan_fungsional
-- Source: jabfung
-- Description: Master data jabatan fungsional dosen
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jabatan_fungsional` (
  `id_jabatan_fungsional` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jabatan_fungsional` VARCHAR(10) NOT NULL,
  `nama_jabatan_fungsional` VARCHAR(128) NOT NULL,
  `urutan` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jabatan_fungsional`),
  UNIQUE KEY `uk_kode_jabatan_fungsional` (`kode_jabatan_fungsional`),
  KEY `idx_urutan` (`urutan`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jabatan fungsional dosen';

-- Initial data
INSERT INTO `ref_jabatan_fungsional` (`kode_jabatan_fungsional`, `nama_jabatan_fungsional`, `urutan`) VALUES
('TS', 'Tenaga Pengajar', 1),
('AA', 'Asisten Ahli', 2),
('L', 'Lektor', 3),
('LK', 'Lektor Kepala', 4),
('GB', 'Guru Besar', 5);

-- ----------------------------------------------------------------------------
-- Table: ref_pangkat_golongan
-- Source: pangkat_golongan
-- Description: Master data pangkat golongan PNS
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_pangkat_golongan` (
  `id_pangkat_golongan` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_golongan` VARCHAR(10) NOT NULL,
  `nama_pangkat` VARCHAR(128) NOT NULL,
  `golongan_ruang` VARCHAR(10) NOT NULL,
  `urutan` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_pangkat_golongan`),
  UNIQUE KEY `uk_kode_golongan` (`kode_golongan`),
  KEY `idx_urutan` (`urutan`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data pangkat golongan PNS';

-- Initial data
INSERT INTO `ref_pangkat_golongan` (`kode_golongan`, `nama_pangkat`, `golongan_ruang`, `urutan`) VALUES
('I/a', 'Juru Muda', 'I/a', 1),
('I/b', 'Juru Muda Tingkat I', 'I/b', 2),
('I/c', 'Juru', 'I/c', 3),
('I/d', 'Juru Tingkat I', 'I/d', 4),
('II/a', 'Pengatur Muda', 'II/a', 5),
('II/b', 'Pengatur Muda Tingkat I', 'II/b', 6),
('II/c', 'Pengatur', 'II/c', 7),
('II/d', 'Pengatur Tingkat I', 'II/d', 8),
('III/a', 'Penata Muda', 'III/a', 9),
('III/b', 'Penata Muda Tingkat I', 'III/b', 10),
('III/c', 'Penata', 'III/c', 11),
('III/d', 'Penata Tingkat I', 'III/d', 12),
('IV/a', 'Pembina', 'IV/a', 13),
('IV/b', 'Pembina Tingkat I', 'IV/b', 14),
('IV/c', 'Pembina Utama Muda', 'IV/c', 15),
('IV/d', 'Pembina Utama Madya', 'IV/d', 16),
('IV/e', 'Pembina Utama', 'IV/e', 17);

-- ----------------------------------------------------------------------------
-- Table: ref_lembaga_pengangkat
-- Source: lembaga_pengangkat
-- Description: Master data lembaga pengangkat pegawai
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_lembaga_pengangkat` (
  `id_lembaga_pengangkat` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_lembaga` VARCHAR(10) NOT NULL,
  `nama_lembaga_pengangkat` VARCHAR(255) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_lembaga_pengangkat`),
  UNIQUE KEY `uk_kode_lembaga` (`kode_lembaga`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data lembaga pengangkat';

-- Initial data
INSERT INTO `ref_lembaga_pengangkat` (`kode_lembaga`, `nama_lembaga_pengangkat`) VALUES
('KEMENAG', 'Kementerian Agama'),
('KEMDIKBUD', 'Kementerian Pendidikan dan Kebudayaan'),
('YAYASAN', 'Yayasan'),
('LAINNYA', 'Lembaga Lainnya');

-- ----------------------------------------------------------------------------
-- Table: ref_status_keaktifan_pegawai
-- Source: status_keaktifan_pegawai
-- Description: Master data status keaktifan pegawai
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_status_keaktifan_pegawai` (
  `id_status_keaktifan` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_status_keaktifan` VARCHAR(10) NOT NULL,
  `nama_status_keaktifan` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_status_keaktifan`),
  UNIQUE KEY `uk_kode_status_keaktifan` (`kode_status_keaktifan`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data status keaktifan pegawai';

-- Initial data
INSERT INTO `ref_status_keaktifan_pegawai` (`kode_status_keaktifan`, `nama_status_keaktifan`) VALUES
('AKTIF', 'Aktif'),
('CUTI', 'Cuti'),
('TUGAS', 'Tugas Belajar'),
('PENSIUN', 'Pensiun'),
('KELUAR', 'Keluar'),
('MENINGGAL', 'Meninggal Dunia');

-- ----------------------------------------------------------------------------
-- Table: ref_status_kepegawaian
-- Source: status_kepegawaian
-- Description: Master data status kepegawaian
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_status_kepegawaian` (
  `id_status_kepegawaian` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_status_kepegawaian` VARCHAR(10) NOT NULL,
  `nama_status_kepegawaian` VARCHAR(128) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_status_kepegawaian`),
  UNIQUE KEY `uk_kode_status_kepegawaian` (`kode_status_kepegawaian`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data status kepegawaian';

-- Initial data
INSERT INTO `ref_status_kepegawaian` (`kode_status_kepegawaian`, `nama_status_kepegawaian`) VALUES
('PNS', 'PNS'),
('CPNS', 'CPNS'),
('PPPK', 'PPPK'),
('NON_PNS', 'Non PNS/Swasta');

-- ----------------------------------------------------------------------------
-- Table: ref_jabatan_struktural
-- Source: wastu_jabatan_struktural
-- Description: Master data jabatan struktural
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jabatan_struktural` (
  `id_jabatan_struktural` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jabatan_struktural` VARCHAR(20) NOT NULL,
  `nama_jabatan_struktural` VARCHAR(128) NOT NULL,
  `level_jabatan` TINYINT(3) NOT NULL DEFAULT 0 COMMENT '1=Rektor, 2=Dekan, 3=Kaprodi, dll',
  `parent_id` INT(11) NULL COMMENT 'Untuk hierarki jabatan',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jabatan_struktural`),
  UNIQUE KEY `uk_kode_jabatan_struktural` (`kode_jabatan_struktural`),
  KEY `idx_level_jabatan` (`level_jabatan`),
  KEY `idx_parent_id` (`parent_id`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_jabatan_struktural_parent` FOREIGN KEY (`parent_id`) REFERENCES `ref_jabatan_struktural` (`id_jabatan_struktural`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jabatan struktural';

-- Initial data
INSERT INTO `ref_jabatan_struktural` (`kode_jabatan_struktural`, `nama_jabatan_struktural`, `level_jabatan`, `parent_id`) VALUES
('REKTOR', 'Rektor', 1, NULL),
('WAKIL_REKTOR_1', 'Wakil Rektor I (Akademik)', 2, 1),
('WAKIL_REKTOR_2', 'Wakil Rektor II (Administrasi)', 2, 1),
('WAKIL_REKTOR_3', 'Wakil Rektor III (Kemahasiswaan)', 2, 1),
('DEKAN', 'Dekan', 3, NULL),
('WAKIL_DEKAN_1', 'Wakil Dekan I', 4, 5),
('WAKIL_DEKAN_2', 'Wakil Dekan II', 4, 5),
('KAPRODI', 'Ketua Program Studi', 5, NULL),
('SEKPRODI', 'Sekretaris Program Studi', 6, 8);

-- ============================================================================
-- SECTION 2: DOSEN TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: dosen
-- Source: dosen
-- Description: Master data dosen (biodata lengkap)
-- ----------------------------------------------------------------------------
CREATE TABLE `dosen` (
  `id_dosen` INT(11) NOT NULL AUTO_INCREMENT,
  `nidn` VARCHAR(25) NULL UNIQUE,
  `nip` VARCHAR(18) NULL,
  `nik` CHAR(16) NULL,
  `niy_nigk` VARCHAR(30) NULL,
  `nuptk` CHAR(16) NULL,
  `nama_dosen` VARCHAR(255) NOT NULL,
  `gelar_depan` VARCHAR(50) NULL,
  `gelar_belakang` VARCHAR(100) NULL,
  `jenis_kelamin` ENUM('L','P') NOT NULL,
  `tempat_lahir` VARCHAR(100) NULL,
  `tanggal_lahir` DATE NULL,
  `id_agama` INT(11) NULL COMMENT 'FK to masterdata.ref_agama',
  
  -- Alamat
  `alamat_jalan` VARCHAR(255) NULL,
  `alamat_rt` VARCHAR(3) NULL,
  `alamat_rw` VARCHAR(3) NULL,
  `alamat_dusun` VARCHAR(100) NULL,
  `alamat_kelurahan` VARCHAR(100) NULL,
  `id_kelurahan` INT(11) NULL COMMENT 'FK to masterdata.ref_subdistricts',
  `kode_pos` VARCHAR(10) NULL,
  
  -- Kontak
  `telepon_rumah` VARCHAR(20) NULL,
  `telepon_seluler` VARCHAR(20) NULL,
  `email_pribadi` VARCHAR(100) NULL,
  `email_institusi` VARCHAR(100) NULL,
  
  -- Data Keluarga
  `nama_ibu_kandung` VARCHAR(255) NULL,
  `status_perkawinan` ENUM('BELUM_MENIKAH','MENIKAH','CERAI_HIDUP','CERAI_MATI') NULL,
  `nama_pasangan` VARCHAR(255) NULL,
  `nip_pasangan` VARCHAR(18) NULL,
  `id_pekerjaan_pasangan` INT(11) NULL COMMENT 'FK to masterdata.ref_pekerjaan',
  `tanggal_mulai_pns` DATE NULL,
  
  -- Kepegawaian
  `id_ikatan_kerja` INT(11) NULL,
  `id_status_kepegawaian` INT(11) NULL,
  `id_status_keaktifan` INT(11) NULL,
  `id_jabatan_fungsional` INT(11) NULL,
  `id_pangkat_golongan` INT(11) NULL,
  `id_lembaga_pengangkat` INT(11) NULL,
  
  -- SK & Sertifikasi
  `nomor_sk_cpns` VARCHAR(100) NULL,
  `tanggal_sk_cpns` DATE NULL,
  `nomor_sk_pengangkatan` VARCHAR(100) NULL,
  `tanggal_sk_pengangkatan` DATE NULL,
  `tanggal_mulai_tugas` DATE NULL,
  
  -- Lainnya
  `npwp` VARCHAR(20) NULL,
  `kewarganegaraan` CHAR(5) NULL DEFAULT 'ID' COMMENT 'FK to masterdata.ref_negara',
  `foto` VARCHAR(255) NULL,
  
  -- System fields
  `password` VARCHAR(255) NULL COMMENT 'Hashed password untuk login',
  `id_level_user` TINYINT(4) DEFAULT 3 COMMENT 'Level akses: 1=Admin, 2=Dosen, 3=User',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  `created_by` INT(11) NULL,
  `updated_by` INT(11) NULL,
  
  PRIMARY KEY (`id_dosen`),
  UNIQUE KEY `uk_nidn` (`nidn`),
  UNIQUE KEY `uk_nip` (`nip`),
  KEY `idx_nik` (`nik`),
  KEY `idx_nama_dosen` (`nama_dosen`),
  KEY `idx_email_institusi` (`email_institusi`),
  KEY `idx_jenis_kelamin` (`jenis_kelamin`),
  KEY `idx_ikatan_kerja` (`id_ikatan_kerja`),
  KEY `idx_status_keaktifan` (`id_status_keaktifan`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_dosen_ikatan_kerja` FOREIGN KEY (`id_ikatan_kerja`) REFERENCES `ref_ikatan_kerja` (`id_ikatan_kerja`) ON UPDATE CASCADE,
  CONSTRAINT `fk_dosen_status_kepegawaian` FOREIGN KEY (`id_status_kepegawaian`) REFERENCES `ref_status_kepegawaian` (`id_status_kepegawaian`) ON UPDATE CASCADE,
  CONSTRAINT `fk_dosen_status_keaktifan` FOREIGN KEY (`id_status_keaktifan`) REFERENCES `ref_status_keaktifan_pegawai` (`id_status_keaktifan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_dosen_jabatan_fungsional` FOREIGN KEY (`id_jabatan_fungsional`) REFERENCES `ref_jabatan_fungsional` (`id_jabatan_fungsional`) ON UPDATE CASCADE,
  CONSTRAINT `fk_dosen_pangkat_golongan` FOREIGN KEY (`id_pangkat_golongan`) REFERENCES `ref_pangkat_golongan` (`id_pangkat_golongan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_dosen_lembaga_pengangkat` FOREIGN KEY (`id_lembaga_pengangkat`) REFERENCES `ref_lembaga_pengangkat` (`id_lembaga_pengangkat`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data dosen';

-- ----------------------------------------------------------------------------
-- Table: dosen_penugasan
-- Source: dosen_pt
-- Description: Penugasan dosen di program studi
-- ----------------------------------------------------------------------------
CREATE TABLE `dosen_penugasan` (
  `id_penugasan` INT(11) NOT NULL AUTO_INCREMENT,
  `id_dosen` INT(11) NOT NULL,
  `id_program_studi` INT(11) NOT NULL COMMENT 'FK to academic.study_programs',
  `id_tahun_ajaran` VARCHAR(5) NOT NULL COMMENT 'FK to academic.academic_year',
  `nomor_surat_tugas` VARCHAR(100) NULL,
  `tanggal_surat_tugas` DATE NULL,
  `tanggal_mulai_tugas` DATE NULL,
  `is_homebase` TINYINT(1) NOT NULL DEFAULT 0 COMMENT 'Apakah prodi homebase',
  
  -- Keaktifan per bulan (12 bulan)
  `aktif_bulan_01` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_02` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_03` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_04` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_05` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_06` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_07` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_08` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_09` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_10` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_11` TINYINT(1) NOT NULL DEFAULT 0,
  `aktif_bulan_12` TINYINT(1) NOT NULL DEFAULT 0,
  
  -- Jika keluar
  `id_jenis_keluar` INT(11) NULL COMMENT 'FK to masterdata.ref_jenis_keluar',
  `tanggal_keluar` DATE NULL,
  `keterangan_keluar` TEXT NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_penugasan`),
  UNIQUE KEY `uk_dosen_prodi_tahun` (`id_dosen`, `id_program_studi`, `id_tahun_ajaran`),
  KEY `idx_id_dosen` (`id_dosen`),
  KEY `idx_id_program_studi` (`id_program_studi`),
  KEY `idx_id_tahun_ajaran` (`id_tahun_ajaran`),
  KEY `idx_is_homebase` (`is_homebase`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_penugasan_dosen` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Penugasan dosen di program studi';

-- ----------------------------------------------------------------------------
-- Table: dosen_mengajar
-- Source: ajar_dosen
-- Description: Data dosen mengajar di kelas kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `dosen_mengajar` (
  `id_mengajar` INT(11) NOT NULL AUTO_INCREMENT,
  `id_penugasan` INT(11) NOT NULL COMMENT 'FK to dosen_penugasan',
  `id_kelas_kuliah` INT(11) NOT NULL COMMENT 'FK to academic.class_rooms',
  `id_substansi_kuliah` INT(11) NULL COMMENT 'FK to academic.course_substance',
  
  -- SKS Details
  `sks_substansi_total` TINYINT(5) NOT NULL DEFAULT 0,
  `sks_tatap_muka` TINYINT(5) NOT NULL DEFAULT 0,
  `sks_praktikum` TINYINT(5) NOT NULL DEFAULT 0,
  `sks_praktikum_lapangan` TINYINT(5) NOT NULL DEFAULT 0,
  `sks_simulasi` TINYINT(5) NOT NULL DEFAULT 0,
  
  -- Pertemuan
  `jumlah_pertemuan_rencana` TINYINT(2) NOT NULL DEFAULT 16,
  `jumlah_pertemuan_realisasi` TINYINT(2) NOT NULL DEFAULT 0,
  
  `id_jenis_evaluasi` INT(11) NULL COMMENT 'FK to masterdata.ref_jenis_evaluasi',
  `is_koordinator` TINYINT(1) NOT NULL DEFAULT 0 COMMENT 'Dosen koordinator mata kuliah',
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_mengajar`),
  UNIQUE KEY `uk_penugasan_kelas` (`id_penugasan`, `id_kelas_kuliah`),
  KEY `idx_id_penugasan` (`id_penugasan`),
  KEY `idx_id_kelas_kuliah` (`id_kelas_kuliah`),
  KEY `idx_is_koordinator` (`is_koordinator`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_mengajar_penugasan` FOREIGN KEY (`id_penugasan`) REFERENCES `dosen_penugasan` (`id_penugasan`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Data dosen mengajar di kelas';

-- ----------------------------------------------------------------------------
-- Table: dosen_ketersediaan_mengajar
-- Source: wastu_kebersediaan_mengajar
-- Description: Ketersediaan waktu dosen untuk mengajar
-- ----------------------------------------------------------------------------
CREATE TABLE `dosen_ketersediaan_mengajar` (
  `id_ketersediaan` INT(11) NOT NULL AUTO_INCREMENT,
  `id_dosen` INT(11) NOT NULL,
  `id_tahun_ajaran` VARCHAR(5) NOT NULL,
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semester',
  
  -- Hari dan jam mengajar
  `hari` ENUM('SENIN','SELASA','RABU','KAMIS','JUMAT','SABTU','MINGGU') NOT NULL,
  `jam_mulai` TIME NOT NULL,
  `jam_selesai` TIME NOT NULL,
  
  `status_ketersediaan` ENUM('TERSEDIA','MENGAJAR','RAPAT','TIDAK_TERSEDIA') NOT NULL DEFAULT 'TERSEDIA',
  `keterangan` TEXT NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_ketersediaan`),
  KEY `idx_id_dosen` (`id_dosen`),
  KEY `idx_tahun_semester` (`id_tahun_ajaran`, `id_semester`),
  KEY `idx_hari` (`hari`),
  KEY `idx_status` (`status_ketersediaan`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_ketersediaan_dosen` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Ketersediaan waktu dosen mengajar';

-- ============================================================================
-- SECTION 3: STAFF & STRUCTURAL TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: staff
-- Source: wastu_user_staff
-- Description: Data pegawai/staff non-dosen
-- ----------------------------------------------------------------------------
CREATE TABLE `staff` (
  `id_staff` INT(11) NOT NULL AUTO_INCREMENT,
  `nip` VARCHAR(18) NULL UNIQUE,
  `nik` CHAR(16) NULL,
  `nama_staff` VARCHAR(255) NOT NULL,
  `jenis_kelamin` ENUM('L','P') NOT NULL,
  `tempat_lahir` VARCHAR(100) NULL,
  `tanggal_lahir` DATE NULL,
  `id_agama` INT(11) NULL COMMENT 'FK to masterdata.ref_agama',
  
  -- Alamat
  `alamat_jalan` VARCHAR(255) NULL,
  `alamat_rt` VARCHAR(3) NULL,
  `alamat_rw` VARCHAR(3) NULL,
  `id_kelurahan` INT(11) NULL COMMENT 'FK to masterdata.ref_subdistricts',
  `kode_pos` VARCHAR(10) NULL,
  
  -- Kontak
  `telepon` VARCHAR(20) NULL,
  `email` VARCHAR(100) NULL,
  
  -- Kepegawaian
  `id_status_kepegawaian` INT(11) NULL,
  `id_status_keaktifan` INT(11) NULL,
  `id_pangkat_golongan` INT(11) NULL,
  `unit_kerja` VARCHAR(100) NULL,
  `jabatan` VARCHAR(100) NULL,
  
  -- SK
  `nomor_sk_pengangkatan` VARCHAR(100) NULL,
  `tanggal_sk_pengangkatan` DATE NULL,
  `tanggal_mulai_tugas` DATE NULL,
  
  `npwp` VARCHAR(20) NULL,
  `foto` VARCHAR(255) NULL,
  
  -- System fields
  `password` VARCHAR(255) NULL,
  `id_level_user` TINYINT(4) DEFAULT 5 COMMENT 'Level akses staff',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_staff`),
  UNIQUE KEY `uk_nip_staff` (`nip`),
  KEY `idx_nama_staff` (`nama_staff`),
  KEY `idx_unit_kerja` (`unit_kerja`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_staff_status_kepegawaian` FOREIGN KEY (`id_status_kepegawaian`) REFERENCES `ref_status_kepegawaian` (`id_status_kepegawaian`) ON UPDATE CASCADE,
  CONSTRAINT `fk_staff_status_keaktifan` FOREIGN KEY (`id_status_keaktifan`) REFERENCES `ref_status_keaktifan_pegawai` (`id_status_keaktifan`) ON UPDATE CASCADE,
  CONSTRAINT `fk_staff_pangkat_golongan` FOREIGN KEY (`id_pangkat_golongan`) REFERENCES `ref_pangkat_golongan` (`id_pangkat_golongan`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Data pegawai/staff non-dosen';

-- ----------------------------------------------------------------------------
-- Table: pejabat_struktural
-- Source: wastu_ketua_wakil_sekertaris
-- Description: Pejabat struktural (Rektor, Dekan, Kaprodi, dll)
-- ----------------------------------------------------------------------------
CREATE TABLE `pejabat_struktural` (
  `id_pejabat` INT(11) NOT NULL AUTO_INCREMENT,
  `id_jabatan_struktural` INT(11) NOT NULL,
  `id_dosen` INT(11) NULL COMMENT 'Jika pejabat adalah dosen',
  `id_staff` INT(11) NULL COMMENT 'Jika pejabat adalah staff',
  `id_program_studi` INT(11) NULL COMMENT 'Untuk kaprodi/sekprodi, FK to academic.study_programs',
  
  -- SK Jabatan
  `nomor_sk_jabatan` VARCHAR(100) NOT NULL,
  `tanggal_sk_jabatan` DATE NOT NULL,
  `tanggal_mulai_jabatan` DATE NOT NULL,
  `tanggal_selesai_jabatan` DATE NULL,
  
  `periode_jabatan` VARCHAR(20) NULL COMMENT 'Misal: 2020-2024',
  `status_jabatan` ENUM('AKTIF','SELESAI','DIBERHENTIKAN') NOT NULL DEFAULT 'AKTIF',
  `keterangan` TEXT NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_pejabat`),
  KEY `idx_id_jabatan_struktural` (`id_jabatan_struktural`),
  KEY `idx_id_dosen` (`id_dosen`),
  KEY `idx_id_staff` (`id_staff`),
  KEY `idx_status_jabatan` (`status_jabatan`),
  KEY `idx_is_active` (`is_active`),
  
  CONSTRAINT `fk_pejabat_jabatan` FOREIGN KEY (`id_jabatan_struktural`) REFERENCES `ref_jabatan_struktural` (`id_jabatan_struktural`) ON UPDATE CASCADE,
  CONSTRAINT `fk_pejabat_dosen` FOREIGN KEY (`id_dosen`) REFERENCES `dosen` (`id_dosen`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_pejabat_staff` FOREIGN KEY (`id_staff`) REFERENCES `staff` (`id_staff`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Pejabat struktural institusi';

-- ============================================================================
-- SECTION 4: VIEWS FOR BACKWARD COMPATIBILITY & REPORTING
-- ============================================================================

-- View: Daftar dosen aktif dengan jabatan fungsional
CREATE OR REPLACE VIEW `v_dosen_aktif` AS
SELECT 
  d.id_dosen,
  d.nidn,
  d.nip,
  d.nama_dosen,
  CONCAT_WS(' ', d.gelar_depan, d.nama_dosen, d.gelar_belakang) as nama_lengkap,
  d.jenis_kelamin,
  d.email_institusi,
  d.telepon_seluler,
  ik.nama_ikatan_kerja,
  jf.nama_jabatan_fungsional,
  pg.nama_pangkat,
  pg.golongan_ruang,
  sk.nama_status_keaktifan
FROM dosen d
LEFT JOIN ref_ikatan_kerja ik ON d.id_ikatan_kerja = ik.id_ikatan_kerja
LEFT JOIN ref_jabatan_fungsional jf ON d.id_jabatan_fungsional = jf.id_jabatan_fungsional
LEFT JOIN ref_pangkat_golongan pg ON d.id_pangkat_golongan = pg.id_pangkat_golongan
LEFT JOIN ref_status_keaktifan_pegawai sk ON d.id_status_keaktifan = sk.id_status_keaktifan
WHERE d.is_active = 1 AND d.deleted_at IS NULL;

-- View: Dosen mengajar per semester
CREATE OR REPLACE VIEW `v_dosen_mengajar` AS
SELECT 
  dm.id_mengajar,
  d.id_dosen,
  d.nidn,
  d.nama_dosen,
  CONCAT_WS(' ', d.gelar_depan, d.nama_dosen, d.gelar_belakang) as nama_lengkap,
  dp.id_program_studi,
  dp.id_tahun_ajaran,
  dm.id_kelas_kuliah,
  dm.sks_tatap_muka,
  dm.is_koordinator,
  dm.jumlah_pertemuan_rencana,
  dm.jumlah_pertemuan_realisasi
FROM dosen_mengajar dm
JOIN dosen_penugasan dp ON dm.id_penugasan = dp.id_penugasan
JOIN dosen d ON dp.id_dosen = d.id_dosen
WHERE dm.is_active = 1 AND dm.deleted_at IS NULL;

-- View: Pejabat struktural aktif
CREATE OR REPLACE VIEW `v_pejabat_struktural` AS
SELECT 
  p.id_pejabat,
  js.nama_jabatan_struktural,
  js.level_jabatan,
  COALESCE(
    CONCAT_WS(' ', d.gelar_depan, d.nama_dosen, d.gelar_belakang),
    s.nama_staff
  ) as nama_pejabat,
  COALESCE(d.nidn, s.nip) as nomor_identitas,
  p.periode_jabatan,
  p.status_jabatan,
  p.tanggal_mulai_jabatan,
  p.tanggal_selesai_jabatan
FROM pejabat_struktural p
JOIN ref_jabatan_struktural js ON p.id_jabatan_struktural = js.id_jabatan_struktural
LEFT JOIN dosen d ON p.id_dosen = d.id_dosen
LEFT JOIN staff s ON p.id_staff = s.id_staff
WHERE p.is_active = 1 AND p.deleted_at IS NULL;

-- ============================================================================
-- SECTION 5: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Function: Get total SKS mengajar dosen per semester
CREATE FUNCTION `fn_get_total_sks_mengajar`(
  p_id_dosen INT,
  p_id_tahun_ajaran VARCHAR(5)
)
RETURNS DECIMAL(5,2)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_total_sks DECIMAL(5,2);
  
  SELECT COALESCE(SUM(dm.sks_tatap_muka + dm.sks_praktikum + 
                      dm.sks_praktikum_lapangan + dm.sks_simulasi), 0)
  INTO v_total_sks
  FROM dosen_mengajar dm
  JOIN dosen_penugasan dp ON dm.id_penugasan = dp.id_penugasan
  WHERE dp.id_dosen = p_id_dosen
    AND dp.id_tahun_ajaran = p_id_tahun_ajaran
    AND dm.is_active = 1
    AND dm.deleted_at IS NULL;
  
  RETURN v_total_sks;
END$$

-- Procedure: Update status keaktifan dosen
CREATE PROCEDURE `sp_update_status_dosen`(
  IN p_id_dosen INT,
  IN p_id_status_keaktifan INT,
  IN p_keterangan TEXT
)
BEGIN
  UPDATE dosen 
  SET id_status_keaktifan = p_id_status_keaktifan,
      updated_at = NOW()
  WHERE id_dosen = p_id_dosen;
  
  -- Log perubahan status (jika ada tabel log)
  -- INSERT INTO log_perubahan_status ...
END$$

-- Procedure: Assign dosen ke kelas kuliah
CREATE PROCEDURE `sp_assign_dosen_mengajar`(
  IN p_id_penugasan INT,
  IN p_id_kelas_kuliah INT,
  IN p_sks_tm TINYINT,
  IN p_sks_prak TINYINT,
  IN p_is_koordinator TINYINT
)
BEGIN
  INSERT INTO dosen_mengajar (
    id_penugasan, id_kelas_kuliah, 
    sks_tatap_muka, sks_praktikum, 
    is_koordinator
  ) VALUES (
    p_id_penugasan, p_id_kelas_kuliah,
    p_sks_tm, p_sks_prak,
    p_is_koordinator
  )
  ON DUPLICATE KEY UPDATE
    sks_tatap_muka = p_sks_tm,
    sks_praktikum = p_sks_prak,
    is_koordinator = p_is_koordinator,
    updated_at = NOW();
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 6: TRIGGERS
-- ============================================================================

DELIMITER $$

-- Trigger: Validate NIDN format
CREATE TRIGGER `trg_validate_nidn_before_insert`
BEFORE INSERT ON `dosen`
FOR EACH ROW
BEGIN
  IF NEW.nidn IS NOT NULL AND LENGTH(NEW.nidn) < 8 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'NIDN harus minimal 8 karakter';
  END IF;
END$$

CREATE TRIGGER `trg_validate_nidn_before_update`
BEFORE UPDATE ON `dosen`
FOR EACH ROW
BEGIN
  IF NEW.nidn IS NOT NULL AND LENGTH(NEW.nidn) < 8 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'NIDN harus minimal 8 karakter';
  END IF;
END$$

-- Trigger: Auto update gelar lengkap saat insert/update
CREATE TRIGGER `trg_update_nama_lengkap_dosen_insert`
BEFORE INSERT ON `dosen`
FOR EACH ROW
BEGIN
  -- Bisa digunakan untuk validasi atau normalisasi data
  IF NEW.email_institusi IS NULL OR NEW.email_institusi = '' THEN
    SET NEW.email_institusi = CONCAT(LOWER(REPLACE(NEW.nama_dosen, ' ', '.')), '@institusi.ac.id');
  END IF;
END$$

-- Trigger: Validate pejabat struktural must be either dosen OR staff (not both, not neither)
CREATE TRIGGER `trg_validate_pejabat_before_insert`
BEFORE INSERT ON `pejabat_struktural`
FOR EACH ROW
BEGIN
  IF (NEW.id_dosen IS NULL AND NEW.id_staff IS NULL) OR 
     (NEW.id_dosen IS NOT NULL AND NEW.id_staff IS NOT NULL) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Pejabat harus memiliki salah satu: id_dosen atau id_staff (tidak boleh keduanya atau kosong semua)';
  END IF;
END$$

CREATE TRIGGER `trg_validate_pejabat_before_update`
BEFORE UPDATE ON `pejabat_struktural`
FOR EACH ROW
BEGIN
  IF (NEW.id_dosen IS NULL AND NEW.id_staff IS NULL) OR 
     (NEW.id_dosen IS NOT NULL AND NEW.id_staff IS NOT NULL) THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Pejabat harus memiliki salah satu: id_dosen atau id_staff (tidak boleh keduanya atau kosong semua)';
  END IF;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 7: INDEXES OPTIMIZATION
-- ============================================================================

-- Additional composite indexes untuk query yang sering digunakan
ALTER TABLE `dosen` 
  ADD INDEX `idx_nama_nidn` (`nama_dosen`, `nidn`),
  ADD INDEX `idx_status_aktif` (`id_status_keaktifan`, `is_active`);

ALTER TABLE `dosen_penugasan`
  ADD INDEX `idx_prodi_tahun_aktif` (`id_program_studi`, `id_tahun_ajaran`, `is_active`);

ALTER TABLE `dosen_mengajar`
  ADD INDEX `idx_kelas_koordinator` (`id_kelas_kuliah`, `is_koordinator`);

-- ============================================================================
-- SECTION 8: INITIAL DATA (OPTIONAL)
-- ============================================================================

-- Sample data untuk testing (uncomment jika diperlukan)
/*
INSERT INTO dosen (nidn, nip, nama_dosen, jenis_kelamin, email_institusi) VALUES
('0001018901', '199001012020121001', 'Dr. Ahmad Fauzi', 'L', 'ahmad.fauzi@institusi.ac.id'),
('0002028902', '199002022020122002', 'Dr. Siti Nurhaliza', 'P', 'siti.nurhaliza@institusi.ac.id');
*/

-- ============================================================================
-- END OF HRM SERVICE SCHEMA
-- ============================================================================

-- Grant privileges (adjust as needed)
-- CREATE USER IF NOT EXISTS 'simak_hrm'@'localhost' IDENTIFIED BY 'YourSecurePassword';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON simak_hrm.* TO 'simak_hrm'@'localhost';
-- FLUSH PRIVILEGES;

SELECT 'HRM Service Database Created Successfully!' as Status,
       'Total Tables: 13' as Info;
