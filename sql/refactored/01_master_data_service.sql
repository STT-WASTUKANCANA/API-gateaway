-- ============================================================================
-- SIMAK MASTER DATA SERVICE
-- Database: simak_masterdata
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Centralized master/reference data service untuk semua service
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_masterdata`;

-- Create database
CREATE DATABASE `simak_masterdata` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_masterdata`;

-- ============================================================================
-- SECTION 1: REFERENCE DATA TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_agama
-- Merged from: agama, masterdata_agama
-- Description: Master data agama
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_agama` (
  `id_agama` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_agama` VARCHAR(10) NOT NULL,
  `nama_agama` VARCHAR(128) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_agama`),
  UNIQUE KEY `uk_kode_agama` (`kode_agama`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data agama';

-- Initial data
INSERT INTO `ref_agama` (`id_agama`, `kode_agama`, `nama_agama`) VALUES
(1, 'ISL', 'Islam'),
(2, 'KRS', 'Kristen'),
(3, 'KTL', 'Katolik'),
(4, 'HND', 'Hindu'),
(5, 'BDH', 'Buddha'),
(6, 'KHP', 'Khonghucu'),
(99, 'LNY', 'Lainnya');

-- ----------------------------------------------------------------------------
-- Table: ref_alat_transportasi
-- Merged from: wastu_alat_transport, masterdata_alat_transportasi
-- Description: Master data alat transportasi
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_alat_transportasi` (
  `id_alat_transportasi` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_alat_transportasi` VARCHAR(10) NOT NULL,
  `nama_alat_transportasi` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_alat_transportasi`),
  UNIQUE KEY `uk_kode_alat_transportasi` (`kode_alat_transportasi`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data alat transportasi';

-- Initial data
INSERT INTO `ref_alat_transportasi` (`kode_alat_transportasi`, `nama_alat_transportasi`) VALUES
('JLN', 'Jalan Kaki'),
('SPD', 'Sepeda'),
('MTR', 'Sepeda Motor'),
('MBL', 'Mobil Pribadi'),
('BIS', 'Bus'),
('ANG', 'Angkutan Umum'),
('LNY', 'Lainnya');

-- ----------------------------------------------------------------------------
-- Table: ref_jenis_tinggal
-- Merged from: wastu_jenis_tinggal, masterdata_jenis_tinggal
-- Description: Master data jenis tempat tinggal
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenis_tinggal` (
  `id_jenis_tinggal` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis_tinggal` VARCHAR(10) NOT NULL,
  `nama_jenis_tinggal` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenis_tinggal`),
  UNIQUE KEY `uk_kode_jenis_tinggal` (`kode_jenis_tinggal`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenis tempat tinggal';

-- Initial data
INSERT INTO `ref_jenis_tinggal` (`kode_jenis_tinggal`, `nama_jenis_tinggal`) VALUES
('SND', 'Bersama Orang Tua'),
('ASR', 'Asrama'),
('KNT', 'Kontrakkan/Kost'),
('SMR', 'Bersama Saudara/Kerabat'),
('LNY', 'Lainnya');

-- ----------------------------------------------------------------------------
-- Table: ref_jenjang_pendidikan
-- Merged from: jenjang_pendidikan, masterdata_jenjang_pendidikan, wastu_jenjang_pendidikan
-- Description: Master data jenjang pendidikan
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenjang_pendidikan` (
  `id_jenjang_didik` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenjang` VARCHAR(10) NOT NULL,
  `nama_jenjang_didik` VARCHAR(128) NOT NULL,
  `urutan` TINYINT(3) NOT NULL DEFAULT 0,
  `untuk_lembaga` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_organisasi` TINYINT(1) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenjang_didik`),
  UNIQUE KEY `uk_kode_jenjang` (`kode_jenjang`),
  KEY `idx_urutan` (`urutan`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenjang pendidikan';

-- Initial data
INSERT INTO `ref_jenjang_pendidikan` (`kode_jenjang`, `nama_jenjang_didik`, `urutan`) VALUES
('TK', 'Tidak Sekolah', 1),
('SD', 'SD Sederajat', 2),
('SMP', 'SMP Sederajat', 3),
('SMA', 'SMA Sederajat', 4),
('D1', 'Diploma I', 5),
('D2', 'Diploma II', 6),
('D3', 'Diploma III', 7),
('D4', 'Diploma IV', 8),
('S1', 'Strata 1', 9),
('S2', 'Strata 2', 10),
('S3', 'Strata 3', 11);

-- ----------------------------------------------------------------------------
-- Table: ref_kebutuhan_khusus
-- Merged from: wastu_kebutuhan_khusus, masterdata_kebutuhan_khusus
-- Description: Master data kebutuhan khusus
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_kebutuhan_khusus` (
  `id_kebutuhan_khusus` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_kebutuhan_khusus` VARCHAR(10) NOT NULL,
  `nama_kebutuhan_khusus` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_kebutuhan_khusus`),
  UNIQUE KEY `uk_kode_kebutuhan_khusus` (`kode_kebutuhan_khusus`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kebutuhan khusus';

-- Initial data
INSERT INTO `ref_kebutuhan_khusus` (`kode_kebutuhan_khusus`, `nama_kebutuhan_khusus`) VALUES
('NONE', 'Tidak Ada'),
('NETRA', 'Tunanetra'),
('RUNGU', 'Tunarungu'),
('GRAHITA', 'Tunagrahita'),
('DAKSA', 'Tunadaksa'),
('LARAS', 'Tunalaras'),
('WICARA', 'Tunawicara'),
('LAINNYA', 'Lainnya');

-- ----------------------------------------------------------------------------
-- Table: ref_negara
-- Merged from: negara, masterdata_negara
-- Description: Master data negara
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_negara` (
  `id_negara` CHAR(5) NOT NULL,
  `kode_negara` CHAR(3) NOT NULL COMMENT 'ISO 3166-1 alpha-3',
  `nama_negara` VARCHAR(100) NOT NULL,
  `nama_negara_en` VARCHAR(100) NULL,
  `benua` VARCHAR(50) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_negara`),
  UNIQUE KEY `uk_kode_negara` (`kode_negara`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_benua` (`benua`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data negara';

-- Initial data
INSERT INTO `ref_negara` (`id_negara`, `kode_negara`, `nama_negara`, `nama_negara_en`, `benua`) VALUES
('ID', 'IDN', 'Indonesia', 'Indonesia', 'Asia'),
('MY', 'MYS', 'Malaysia', 'Malaysia', 'Asia'),
('SG', 'SGP', 'Singapura', 'Singapore', 'Asia'),
('TH', 'THA', 'Thailand', 'Thailand', 'Asia'),
('US', 'USA', 'Amerika Serikat', 'United States', 'Amerika'),
('AU', 'AUS', 'Australia', 'Australia', 'Australia'),
('JP', 'JPN', 'Jepang', 'Japan', 'Asia'),
('CN', 'CHN', 'Tiongkok', 'China', 'Asia');

-- ----------------------------------------------------------------------------
-- Table: ref_pekerjaan
-- Merged from: pekerjaan, masterdata_pekerjaan
-- Description: Master data pekerjaan
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_pekerjaan` (
  `id_pekerjaan` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_pekerjaan` VARCHAR(10) NOT NULL,
  `nama_pekerjaan` VARCHAR(128) NOT NULL,
  `kategori` VARCHAR(50) NULL COMMENT 'Kategori pekerjaan: PNS, Swasta, Wiraswasta, dll',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_pekerjaan`),
  UNIQUE KEY `uk_kode_pekerjaan` (`kode_pekerjaan`),
  KEY `idx_kategori` (`kategori`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data pekerjaan';

-- Initial data
INSERT INTO `ref_pekerjaan` (`kode_pekerjaan`, `nama_pekerjaan`, `kategori`) VALUES
('TDK', 'Tidak Bekerja', 'Tidak Bekerja'),
('PNS', 'Pegawai Negeri Sipil', 'PNS'),
('TNI', 'TNI/Polri', 'TNI/Polri'),
('GRU', 'Guru/Dosen', 'Pendidikan'),
('SWT', 'Pegawai Swasta', 'Swasta'),
('WRS', 'Wiraswasta/Pengusaha', 'Wiraswasta'),
('PTN', 'Petani', 'Pertanian'),
('BRH', 'Buruh', 'Buruh'),
('PSN', 'Pensiunan', 'Pensiunan'),
('LNY', 'Lainnya', 'Lainnya');

-- ----------------------------------------------------------------------------
-- Table: ref_penghasilan
-- Merged from: penghasilan, masterdata_penghasilan
-- Description: Master data penghasilan
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_penghasilan` (
  `id_penghasilan` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_penghasilan` VARCHAR(10) NOT NULL,
  `nama_penghasilan` VARCHAR(128) NOT NULL,
  `range_min` DECIMAL(15,2) NULL DEFAULT 0,
  `range_max` DECIMAL(15,2) NULL DEFAULT 0,
  `urutan` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_penghasilan`),
  UNIQUE KEY `uk_kode_penghasilan` (`kode_penghasilan`),
  KEY `idx_urutan` (`urutan`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data penghasilan';

-- Initial data
INSERT INTO `ref_penghasilan` (`kode_penghasilan`, `nama_penghasilan`, `range_min`, `range_max`, `urutan`) VALUES
('P0', 'Tidak Berpenghasilan', 0, 0, 1),
('P1', 'Kurang dari Rp 500.000', 0, 500000, 2),
('P2', 'Rp 500.000 - Rp 1.000.000', 500000, 1000000, 3),
('P3', 'Rp 1.000.000 - Rp 2.000.000', 1000000, 2000000, 4),
('P4', 'Rp 2.000.000 - Rp 3.000.000', 2000000, 3000000, 5),
('P5', 'Rp 3.000.000 - Rp 5.000.000', 3000000, 5000000, 6),
('P6', 'Rp 5.000.000 - Rp 10.000.000', 5000000, 10000000, 7),
('P7', 'Lebih dari Rp 10.000.000', 10000000, 999999999, 8);

-- ============================================================================
-- SECTION 2: WILAYAH TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_wilayah
-- Merged from: wilayah, masterdata_wilayah
-- Description: Master data wilayah (generic)
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_wilayah` (
  `id_wilayah` CHAR(11) NOT NULL,
  `id_negara` CHAR(5) NOT NULL,
  `id_level_wilayah` INT(11) NOT NULL,
  `kode_wilayah` VARCHAR(20) NOT NULL,
  `nama_wilayah` VARCHAR(128) NOT NULL,
  `id_induk_wilayah` CHAR(11) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_wilayah`),
  KEY `idx_id_negara` (`id_negara`),
  KEY `idx_id_level_wilayah` (`id_level_wilayah`),
  KEY `idx_id_induk_wilayah` (`id_induk_wilayah`),
  KEY `idx_kode_wilayah` (`kode_wilayah`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_wilayah_negara` FOREIGN KEY (`id_negara`) REFERENCES `ref_negara` (`id_negara`) ON UPDATE CASCADE,
  CONSTRAINT `fk_wilayah_induk` FOREIGN KEY (`id_induk_wilayah`) REFERENCES `ref_wilayah` (`id_wilayah`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data wilayah';

-- ----------------------------------------------------------------------------
-- Table: ref_level_wilayah
-- Description: Level/tingkatan wilayah
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_level_wilayah` (
  `id_level_wilayah` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_level` VARCHAR(10) NOT NULL,
  `nama_level_wilayah` VARCHAR(50) NOT NULL,
  `urutan` TINYINT(3) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_level_wilayah`),
  UNIQUE KEY `uk_kode_level` (`kode_level`),
  KEY `idx_urutan` (`urutan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data level wilayah';

-- Add FK after ref_level_wilayah is created
ALTER TABLE `ref_wilayah` 
  ADD CONSTRAINT `fk_wilayah_level` 
  FOREIGN KEY (`id_level_wilayah`) REFERENCES `ref_level_wilayah` (`id_level_wilayah`) ON UPDATE CASCADE;

-- Initial data
INSERT INTO `ref_level_wilayah` (`kode_level`, `nama_level_wilayah`, `urutan`) VALUES
('PROV', 'Provinsi', 1),
('KAB', 'Kabupaten', 2),
('KOTA', 'Kota', 2),
('KEC', 'Kecamatan', 3),
('KEL', 'Kelurahan', 4),
('DESA', 'Desa', 4);

-- ----------------------------------------------------------------------------
-- Table: ref_provinces
-- Description: Master data provinsi Indonesia
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_provinces` (
  `id_provinsi` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_provinsi` VARCHAR(10) NOT NULL,
  `nama_provinsi` VARCHAR(128) NOT NULL,
  `id_negara` CHAR(5) NOT NULL DEFAULT 'ID',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_provinsi`),
  UNIQUE KEY `uk_kode_provinsi` (`kode_provinsi`),
  KEY `idx_id_negara` (`id_negara`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_provinsi_negara` FOREIGN KEY (`id_negara`) REFERENCES `ref_negara` (`id_negara`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data provinsi';

-- ----------------------------------------------------------------------------
-- Table: ref_cities
-- Description: Master data kabupaten/kota
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_cities` (
  `id_kota` INT(11) NOT NULL AUTO_INCREMENT,
  `id_provinsi` INT(11) NOT NULL,
  `kode_kota` VARCHAR(10) NOT NULL,
  `nama_kota` VARCHAR(128) NOT NULL,
  `jenis` ENUM('KABUPATEN','KOTA') NOT NULL DEFAULT 'KABUPATEN',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_kota`),
  UNIQUE KEY `uk_kode_kota` (`kode_kota`),
  KEY `idx_id_provinsi` (`id_provinsi`),
  KEY `idx_jenis` (`jenis`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_kota_provinsi` FOREIGN KEY (`id_provinsi`) REFERENCES `ref_provinces` (`id_provinsi`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kabupaten/kota';

-- ----------------------------------------------------------------------------
-- Table: ref_districts
-- Description: Master data kecamatan
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_districts` (
  `id_kecamatan` INT(11) NOT NULL AUTO_INCREMENT,
  `id_kota` INT(11) NOT NULL,
  `kode_kecamatan` VARCHAR(10) NOT NULL,
  `nama_kecamatan` VARCHAR(128) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_kecamatan`),
  UNIQUE KEY `uk_kode_kecamatan` (`kode_kecamatan`),
  KEY `idx_id_kota` (`id_kota`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_kecamatan_kota` FOREIGN KEY (`id_kota`) REFERENCES `ref_cities` (`id_kota`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kecamatan';

-- ----------------------------------------------------------------------------
-- Table: ref_subdistricts
-- Description: Master data kelurahan/desa
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_subdistricts` (
  `id_kelurahan` INT(11) NOT NULL AUTO_INCREMENT,
  `id_kecamatan` INT(11) NOT NULL,
  `kode_kelurahan` VARCHAR(10) NOT NULL,
  `nama_kelurahan` VARCHAR(128) NOT NULL,
  `jenis` ENUM('KELURAHAN','DESA') NOT NULL DEFAULT 'KELURAHAN',
  `kode_pos` VARCHAR(10) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_kelurahan`),
  UNIQUE KEY `uk_kode_kelurahan` (`kode_kelurahan`),
  KEY `idx_id_kecamatan` (`id_kecamatan`),
  KEY `idx_jenis` (`jenis`),
  KEY `idx_kode_pos` (`kode_pos`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_kelurahan_kecamatan` FOREIGN KEY (`id_kecamatan`) REFERENCES `ref_districts` (`id_kecamatan`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kelurahan/desa';

-- ============================================================================
-- SECTION 3: ACADEMIC REFERENCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_bentuk_pendidikan
-- Description: Master data bentuk pendidikan
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_bentuk_pendidikan` (
  `id_bentuk_pendidikan` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_bentuk_pendidikan` VARCHAR(10) NOT NULL,
  `nama_bentuk_pendidikan` VARCHAR(50) NOT NULL,
  `untuk_jenjang_paud` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_jenjang_tk` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_jenjang_sd` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_jenjang_smp` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_jenjang_sma` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_jenjang_tinggi` TINYINT(1) NOT NULL DEFAULT 0,
  `direktorat_pembina` VARCHAR(40) NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_bentuk_pendidikan`),
  UNIQUE KEY `uk_kode_bentuk_pendidikan` (`kode_bentuk_pendidikan`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data bentuk pendidikan';

-- Initial data
INSERT INTO `ref_bentuk_pendidikan` (`kode_bentuk_pendidikan`, `nama_bentuk_pendidikan`, `untuk_jenjang_tinggi`) VALUES
('UNIV', 'Universitas', 1),
('INST', 'Institut', 1),
('STIN', 'Sekolah Tinggi', 1),
('POLI', 'Politeknik', 1),
('AKAD', 'Akademi', 1);

-- ----------------------------------------------------------------------------
-- Table: ref_jenis_keluar
-- Description: Master data jenis keluar (mahasiswa/dosen)
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenis_keluar` (
  `id_jenis_keluar` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis_keluar` VARCHAR(10) NOT NULL,
  `nama_jenis_keluar` VARCHAR(128) NOT NULL,
  `keterangan` VARCHAR(255) NULL,
  `untuk_mahasiswa` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_dosen` TINYINT(1) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenis_keluar`),
  UNIQUE KEY `uk_kode_jenis_keluar` (`kode_jenis_keluar`),
  KEY `idx_untuk_mahasiswa` (`untuk_mahasiswa`),
  KEY `idx_untuk_dosen` (`untuk_dosen`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenis keluar';

-- Initial data
INSERT INTO `ref_jenis_keluar` (`kode_jenis_keluar`, `nama_jenis_keluar`, `untuk_mahasiswa`, `untuk_dosen`) VALUES
('L', 'Lulus', 1, 0),
('DO', 'Drop Out', 1, 0),
('MD', 'Mengundurkan Diri', 1, 1),
('MP', 'Meninggal Dunia', 1, 1),
('PS', 'Pindah Studi', 1, 0),
('PHB', 'Putus Hubungan Kerja', 0, 1),
('PEN', 'Pensiun', 0, 1);

-- ----------------------------------------------------------------------------
-- Table: ref_jenis_pendaftaran
-- Description: Master data jenis pendaftaran
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenis_pendaftaran` (
  `id_jenis_pendaftaran` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis_pendaftaran` VARCHAR(10) NOT NULL,
  `nama_jenis_pendaftaran` VARCHAR(128) NOT NULL,
  `untuk_sekolah` TINYINT(1) NOT NULL DEFAULT 0,
  `untuk_rombel` TINYINT(1) NOT NULL DEFAULT 0,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenis_pendaftaran`),
  UNIQUE KEY `uk_kode_jenis_pendaftaran` (`kode_jenis_pendaftaran`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenis pendaftaran';

-- Initial data
INSERT INTO `ref_jenis_pendaftaran` (`kode_jenis_pendaftaran`, `nama_jenis_pendaftaran`) VALUES
('SBP', 'SBMPTN'),
('SNM', 'SNMPTN'),
('MND', 'Mandiri'),
('PRE', 'Prestasi'),
('RAP', 'Rapor'),
('TPL', 'Tes Potensi Lokal');

-- ----------------------------------------------------------------------------
-- Table: ref_jenis_evaluasi
-- Description: Master data jenis evaluasi/penilaian
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenis_evaluasi` (
  `id_jenis_evaluasi` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis_evaluasi` VARCHAR(10) NOT NULL,
  `nama_jenis_evaluasi` VARCHAR(128) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenis_evaluasi`),
  UNIQUE KEY `uk_kode_jenis_evaluasi` (`kode_jenis_evaluasi`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenis evaluasi';

-- Initial data
INSERT INTO `ref_jenis_evaluasi` (`kode_jenis_evaluasi`, `nama_jenis_evaluasi`) VALUES
('ANG', 'Angka (0-100)'),
('HUR', 'Huruf (A-E)'),
('LLS', 'Lulus/Tidak Lulus'),
('SKA', 'Skala (1-4)');

-- ----------------------------------------------------------------------------
-- Table: ref_jenis_substansi
-- Description: Master data jenis substansi kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_jenis_substansi` (
  `id_jenis_substansi` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_jenis_substansi` VARCHAR(10) NOT NULL,
  `nama_jenis_substansi` VARCHAR(128) NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_jenis_substansi`),
  UNIQUE KEY `uk_kode_jenis_substansi` (`kode_jenis_substansi`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data jenis substansi kuliah';

-- Initial data
INSERT INTO `ref_jenis_substansi` (`kode_jenis_substansi`, `nama_jenis_substansi`) VALUES
('TEORI', 'Teori/Kuliah'),
('PRAK', 'Praktikum'),
('PRLA', 'Praktikum Lapangan'),
('SIM', 'Simulasi');

-- ============================================================================
-- SECTION 4: VIEWS FOR BACKWARD COMPATIBILITY
-- ============================================================================

-- View untuk kompatibilitas dengan sistem lama
CREATE OR REPLACE VIEW `agama` AS 
SELECT 
  `id_agama`,
  `nama_agama` as `nm_agama`
FROM `ref_agama`
WHERE `deleted_at` IS NULL;

CREATE OR REPLACE VIEW `masterdata_agama` AS 
SELECT * FROM `ref_agama` WHERE `deleted_at` IS NULL;

CREATE OR REPLACE VIEW `negara` AS 
SELECT 
  `id_negara`,
  `nama_negara` as `nm_negara`
FROM `ref_negara`
WHERE `deleted_at` IS NULL;

CREATE OR REPLACE VIEW `pekerjaan` AS 
SELECT 
  `id_pekerjaan`,
  `nama_pekerjaan` as `nm_pekerjaan`
FROM `ref_pekerjaan`
WHERE `deleted_at` IS NULL;

CREATE OR REPLACE VIEW `penghasilan` AS 
SELECT 
  `id_penghasilan`,
  `nama_penghasilan` as `nm_penghasilan`
FROM `ref_penghasilan`
WHERE `deleted_at` IS NULL;

-- ============================================================================
-- SECTION 5: INDEXES OPTIMIZATION
-- ============================================================================

-- Additional composite indexes for common queries
ALTER TABLE `ref_wilayah` 
  ADD INDEX `idx_negara_level` (`id_negara`, `id_level_wilayah`);

ALTER TABLE `ref_cities` 
  ADD INDEX `idx_provinsi_jenis` (`id_provinsi`, `jenis`);

-- ============================================================================
-- SECTION 6: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Function: Get full alamat from kelurahan ID
CREATE FUNCTION `fn_get_full_address`(p_id_kelurahan INT)
RETURNS VARCHAR(500)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_result VARCHAR(500);
  
  SELECT CONCAT_WS(', ',
    k.nama_kelurahan,
    d.nama_kecamatan,
    c.nama_kota,
    p.nama_provinsi
  ) INTO v_result
  FROM ref_subdistricts k
  JOIN ref_districts d ON k.id_kecamatan = d.id_kecamatan
  JOIN ref_cities c ON d.id_kota = c.id_kota
  JOIN ref_provinces p ON c.id_provinsi = p.id_provinsi
  WHERE k.id_kelurahan = p_id_kelurahan
  AND k.deleted_at IS NULL;
  
  RETURN v_result;
END$$

-- Procedure: Soft delete reference data
CREATE PROCEDURE `sp_soft_delete_reference`(
  IN p_table_name VARCHAR(64),
  IN p_id INT
)
BEGIN
  SET @sql = CONCAT('UPDATE ', p_table_name, ' SET deleted_at = NOW() WHERE id_', 
                    SUBSTRING(p_table_name, 5), ' = ', p_id);
  PREPARE stmt FROM @sql;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;
END$$

DELIMITER ;

-- ============================================================================
-- END OF MASTER DATA SERVICE SCHEMA
-- ============================================================================

-- Grant privileges (adjust username/password as needed)
-- CREATE USER IF NOT EXISTS 'simak_master'@'localhost' IDENTIFIED BY 'YourSecurePassword';
-- GRANT SELECT, INSERT, UPDATE ON simak_masterdata.* TO 'simak_master'@'localhost';
-- GRANT DELETE ON simak_masterdata.ref_* TO 'simak_master'@'localhost';
-- FLUSH PRIVILEGES;

SELECT 'Master Data Service Database Created Successfully!' as Status;
