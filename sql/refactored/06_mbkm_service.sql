-- ============================================================================
-- SIMAK MBKM SERVICE
-- Database: simak_mbkm
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Service untuk mengelola program MBKM (Merdeka Belajar Kampus Merdeka)
-- Dependencies: simak_masterdata, simak_academic, simak_student, simak_hrm
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_mbkm`;

-- Create database
CREATE DATABASE `simak_mbkm` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_mbkm`;

-- ============================================================================
-- SECTION 1: REFERENCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_mbkm_categories
-- Description: Master data kategori program MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_mbkm_categories` (
  `id_mbkm_category` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_category` VARCHAR(20) NOT NULL,
  `nama_category` VARCHAR(100) NOT NULL,
  `deskripsi` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_mbkm_category`),
  UNIQUE KEY `uk_kode_category` (`kode_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data kategori MBKM';

-- Initial data
INSERT INTO `ref_mbkm_categories` (`kode_category`, `nama_category`, `deskripsi`) VALUES
('MAGANG', 'Magang/Praktik Kerja', 'Program magang di industri atau instansi'),
('STUDI_INDEPENDEN', 'Studi Independen', 'Pembelajaran di luar kampus dengan bimbingan'),
('KAMPUS_MENGAJAR', 'Kampus Mengajar', 'Mengajar di sekolah daerah 3T'),
('PROYEK_KEMANUSIAAN', 'Proyek Kemanusiaan', 'Kegiatan sosial kemanusiaan'),
('WIRAUSAHA', 'Kegiatan Wirausaha', 'Membangun startup atau bisnis'),
('RISET', 'Riset/Penelitian', 'Riset di laboratorium atau lembaga riset'),
('PERTUKARAN_MAHASISWA', 'Pertukaran Mahasiswa', 'Student exchange program'),
('MEMBANGUN_DESA', 'Membangun Desa/KKN Tematik', 'Pemberdayaan masyarakat desa');

-- ----------------------------------------------------------------------------
-- Table: ref_mbkm_partners
-- Source: mbkm_mitra
-- Description: Master data mitra MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_mbkm_partners` (
  `id_partner` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_partner` VARCHAR(20) NULL,
  `nama_partner` VARCHAR(255) NOT NULL,
  `jenis_partner` ENUM('PERUSAHAAN','INSTANSI','UNIVERSITAS','STARTUP','LEMBAGA_RISET','NGO','LAINNYA') NOT NULL DEFAULT 'PERUSAHAAN',
  
  -- Kontak
  `alamat` TEXT NULL,
  `kota` VARCHAR(100) NULL,
  `provinsi` VARCHAR(100) NULL,
  `telepon` VARCHAR(20) NULL,
  `email` VARCHAR(100) NULL,
  `website` VARCHAR(255) NULL,
  
  -- Contact Person
  `nama_contact_person` VARCHAR(100) NULL,
  `jabatan_contact_person` VARCHAR(100) NULL,
  `telepon_contact_person` VARCHAR(20) NULL,
  `email_contact_person` VARCHAR(100) NULL,
  
  -- MOU
  `nomor_mou` VARCHAR(100) NULL,
  `tanggal_mou` DATE NULL,
  `tanggal_berakhir_mou` DATE NULL,
  
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_partner`),
  UNIQUE KEY `uk_kode_partner` (`kode_partner`),
  KEY `idx_nama_partner` (`nama_partner`),
  KEY `idx_jenis_partner` (`jenis_partner`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data mitra MBKM';

-- ============================================================================
-- SECTION 2: MBKM CONFIGURATION
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: mbkm_periods
-- Source: mbkm_template
-- Description: Periode pendaftaran MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_periods` (
  `id_mbkm_period` INT(11) NOT NULL AUTO_INCREMENT,
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  `nama_periode` VARCHAR(255) NOT NULL,
  `tanggal_buka_pendaftaran` DATETIME NOT NULL,
  `tanggal_tutup_pendaftaran` DATETIME NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = periode aktif',
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_mbkm_period`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Periode pendaftaran MBKM';

-- ----------------------------------------------------------------------------
-- Table: mbkm_eligible_courses
-- Source: mbkm_mata_kuliah
-- Description: Mata kuliah yang eligible untuk konversi MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_eligible_courses` (
  `id_mbkm_course` INT(11) NOT NULL AUTO_INCREMENT,
  `id_course` INT(11) NOT NULL COMMENT 'FK to academic.courses',
  `id_mbkm_category` INT(11) NULL COMMENT 'Spesifik untuk kategori tertentu',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_mbkm_course`),
  KEY `idx_id_course` (`id_course`),
  KEY `idx_id_mbkm_category` (`id_mbkm_category`),
  KEY `idx_is_active` (`is_active`),
  CONSTRAINT `fk_mbkm_course_category` FOREIGN KEY (`id_mbkm_category`) REFERENCES `ref_mbkm_categories` (`id_mbkm_category`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Mata kuliah eligible MBKM';

-- ============================================================================
-- SECTION 3: MBKM STUDENT REGISTRATION
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: mbkm_student_registrations
-- Source: mbkm_regmhs
-- Description: Registrasi mahasiswa peserta MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_student_registrations` (
  `id_mbkm_registration` INT(11) NOT NULL AUTO_INCREMENT,
  `id_student_registration` INT(11) NOT NULL COMMENT 'FK to student.student_registrations',
  `id_program_studi` INT(11) NOT NULL COMMENT 'FK to academic.study_programs',
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  `id_mbkm_period` INT(11) NOT NULL,
  
  -- Status
  `status_registration` ENUM('PENDING','APPROVED','REJECTED','CANCELLED') NOT NULL DEFAULT 'PENDING',
  `alasan_reject` TEXT NULL,
  
  -- Approval
  `approved_by` INT(11) NULL,
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_by` INT(11) NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_mbkm_registration`),
  UNIQUE KEY `uk_student_semester` (`id_student_registration`, `id_semester`),
  KEY `idx_id_student_registration` (`id_student_registration`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_status_registration` (`status_registration`),
  
  CONSTRAINT `fk_mbkm_reg_period` FOREIGN KEY (`id_mbkm_period`) REFERENCES `mbkm_periods` (`id_mbkm_period`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Registrasi mahasiswa MBKM';

-- ----------------------------------------------------------------------------
-- Table: mbkm_temporary_students
-- Source: mbkm_temporary_mhs
-- Description: Temporary data mahasiswa MBKM (untuk import atau draft)
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_temporary_students` (
  `id_temp` INT(11) NOT NULL AUTO_INCREMENT,
  `nim` VARCHAR(20) NOT NULL,
  `id_semester` CHAR(5) NOT NULL,
  `nama_mahasiswa` VARCHAR(255) NULL,
  `id_program_studi` INT(11) NULL,
  `status_validasi` ENUM('PENDING','VALID','INVALID') NOT NULL DEFAULT 'PENDING',
  `error_message` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_temp`),
  KEY `idx_nim` (`nim`),
  KEY `idx_status_validasi` (`status_validasi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Temporary data mahasiswa MBKM';

-- ============================================================================
-- SECTION 4: MBKM ACTIVITIES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: mbkm_activities
-- Source: mbkm_kategori
-- Description: Kegiatan MBKM mahasiswa
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_activities` (
  `id_mbkm_activity` INT(11) NOT NULL AUTO_INCREMENT,
  `id_mbkm_registration` INT(11) NOT NULL,
  `id_mbkm_category` INT(11) NOT NULL,
  `id_partner` INT(11) NULL,
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  
  -- Detail Aktivitas
  `judul_aktivitas` VARCHAR(255) NOT NULL,
  `deskripsi_aktivitas` TEXT NOT NULL,
  `tempat_aktivitas` VARCHAR(255) NULL,
  `alamat_aktivitas` TEXT NULL,
  
  -- Periode
  `tanggal_mulai` DATE NOT NULL,
  `tanggal_selesai` DATE NOT NULL,
  `durasi_minggu` TINYINT(3) NULL COMMENT 'Durasi dalam minggu',
  
  -- SKS
  `total_sks` TINYINT(2) NOT NULL DEFAULT 20 COMMENT 'Total SKS yang dikonversi',
  
  -- Pembimbing Lapangan (dari mitra)
  `nama_pembimbing_lapangan` VARCHAR(100) NULL,
  `jabatan_pembimbing_lapangan` VARCHAR(100) NULL,
  `telepon_pembimbing_lapangan` VARCHAR(20) NULL,
  `email_pembimbing_lapangan` VARCHAR(100) NULL,
  
  -- Dokumen
  `file_proposal` VARCHAR(255) NULL,
  `file_laporan` VARCHAR(255) NULL,
  `file_sertifikat` VARCHAR(255) NULL,
  
  -- Status
  `status_activity` ENUM('DRAFT','SUBMITTED','APPROVED','ONGOING','COMPLETED','CANCELLED') NOT NULL DEFAULT 'DRAFT',
  `status_nilai` ENUM('BELUM','PROSES','SELESAI') NOT NULL DEFAULT 'BELUM',
  
  -- Approval
  `approved_by` INT(11) NULL,
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_mbkm_activity`),
  KEY `idx_id_mbkm_registration` (`id_mbkm_registration`),
  KEY `idx_id_mbkm_category` (`id_mbkm_category`),
  KEY `idx_id_partner` (`id_partner`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_status_activity` (`status_activity`),
  
  CONSTRAINT `fk_mbkm_activity_registration` FOREIGN KEY (`id_mbkm_registration`) REFERENCES `mbkm_student_registrations` (`id_mbkm_registration`) ON DELETE CASCADE,
  CONSTRAINT `fk_mbkm_activity_category` FOREIGN KEY (`id_mbkm_category`) REFERENCES `ref_mbkm_categories` (`id_mbkm_category`),
  CONSTRAINT `fk_mbkm_activity_partner` FOREIGN KEY (`id_partner`) REFERENCES `ref_mbkm_partners` (`id_partner`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Kegiatan MBKM mahasiswa';

-- ============================================================================
-- SECTION 5: MBKM SUPERVISORS & COURSE CONVERSION
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: mbkm_supervisors
-- Source: mbkm_pembimbing
-- Description: Dosen pembimbing MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_supervisors` (
  `id_mbkm_supervisor` INT(11) NOT NULL AUTO_INCREMENT,
  `id_mbkm_activity` INT(11) NOT NULL,
  `id_dosen` INT(11) NOT NULL COMMENT 'FK to hrm.dosen',
  `jenis_pembimbing` ENUM('PEMBIMBING_UTAMA','PEMBIMBING_PENDAMPING') NOT NULL DEFAULT 'PEMBIMBING_UTAMA',
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_mbkm_supervisor`),
  KEY `idx_id_mbkm_activity` (`id_mbkm_activity`),
  KEY `idx_id_dosen` (`id_dosen`),
  CONSTRAINT `fk_mbkm_supervisor_activity` FOREIGN KEY (`id_mbkm_activity`) REFERENCES `mbkm_activities` (`id_mbkm_activity`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Dosen pembimbing MBKM';

-- ----------------------------------------------------------------------------
-- Table: mbkm_course_conversions
-- Source: mbkm_krs
-- Description: Konversi mata kuliah dari aktivitas MBKM
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_course_conversions` (
  `id_mbkm_conversion` INT(11) NOT NULL AUTO_INCREMENT,
  `id_mbkm_activity` INT(11) NOT NULL,
  `id_course` INT(11) NOT NULL COMMENT 'FK to academic.courses',
  `sks` TINYINT(2) NOT NULL,
  
  -- Nilai Konversi
  `nilai_angka` DECIMAL(5,2) NULL,
  `nilai_huruf` CHAR(2) NULL,
  `nilai_indeks` DECIMAL(3,2) NULL,
  
  -- Status
  `status_conversion` ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `alasan_reject` TEXT NULL,
  
  -- Approval
  `approved_by` INT(11) NULL,
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_mbkm_conversion`),
  UNIQUE KEY `uk_activity_course` (`id_mbkm_activity`, `id_course`),
  KEY `idx_id_mbkm_activity` (`id_mbkm_activity`),
  KEY `idx_id_course` (`id_course`),
  KEY `idx_status_conversion` (`status_conversion`),
  
  CONSTRAINT `fk_mbkm_conversion_activity` FOREIGN KEY (`id_mbkm_activity`) REFERENCES `mbkm_activities` (`id_mbkm_activity`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Konversi mata kuliah MBKM';

-- ============================================================================
-- SECTION 6: MBKM LOGBOOK & MONITORING
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: mbkm_logbooks
-- Description: Logbook kegiatan MBKM harian/mingguan
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_logbooks` (
  `id_logbook` INT(11) NOT NULL AUTO_INCREMENT,
  `id_mbkm_activity` INT(11) NOT NULL,
  `tanggal` DATE NOT NULL,
  `minggu_ke` TINYINT(3) NOT NULL,
  `judul_kegiatan` VARCHAR(255) NOT NULL,
  `deskripsi_kegiatan` TEXT NOT NULL,
  `jam_mulai` TIME NULL,
  `jam_selesai` TIME NULL,
  `foto_kegiatan` VARCHAR(255) NULL,
  
  -- Approval
  `is_approved` TINYINT(1) NOT NULL DEFAULT 0,
  `approved_by` INT(11) NULL COMMENT 'ID dosen pembimbing',
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  `catatan_pembimbing` TEXT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_logbook`),
  KEY `idx_id_mbkm_activity` (`id_mbkm_activity`),
  KEY `idx_tanggal` (`tanggal`),
  KEY `idx_minggu_ke` (`minggu_ke`),
  
  CONSTRAINT `fk_logbook_activity` FOREIGN KEY (`id_mbkm_activity`) REFERENCES `mbkm_activities` (`id_mbkm_activity`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Logbook kegiatan MBKM';

-- ----------------------------------------------------------------------------
-- Table: mbkm_monitorings
-- Description: Monitoring dan evaluasi MBKM oleh dosen pembimbing
-- ----------------------------------------------------------------------------
CREATE TABLE `mbkm_monitorings` (
  `id_monitoring` INT(11) NOT NULL AUTO_INCREMENT,
  `id_mbkm_activity` INT(11) NOT NULL,
  `id_dosen` INT(11) NOT NULL COMMENT 'Dosen pembimbing yang melakukan monitoring',
  `tanggal_monitoring` DATE NOT NULL,
  `minggu_ke` TINYINT(3) NOT NULL,
  
  -- Penilaian
  `aspek_kesiapan` TINYINT(3) NULL COMMENT 'Nilai 0-100',
  `aspek_kerjasama` TINYINT(3) NULL,
  `aspek_komunikasi` TINYINT(3) NULL,
  `aspek_profesionalisme` TINYINT(3) NULL,
  `aspek_teknis` TINYINT(3) NULL,
  
  -- Catatan
  `catatan_kemajuan` TEXT NULL,
  `kendala` TEXT NULL,
  `saran` TEXT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_monitoring`),
  KEY `idx_id_mbkm_activity` (`id_mbkm_activity`),
  KEY `idx_id_dosen` (`id_dosen`),
  KEY `idx_tanggal_monitoring` (`tanggal_monitoring`),
  
  CONSTRAINT `fk_monitoring_activity` FOREIGN KEY (`id_mbkm_activity`) REFERENCES `mbkm_activities` (`id_mbkm_activity`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Monitoring MBKM';

-- ============================================================================
-- SECTION 7: VIEWS FOR REPORTING
-- ============================================================================

-- View: MBKM Activities dengan Detail Lengkap
CREATE OR REPLACE VIEW `v_mbkm_activities` AS
SELECT 
  ma.id_mbkm_activity,
  ma.id_mbkm_registration,
  cat.nama_category as kategori_mbkm,
  p.nama_partner as mitra,
  ma.judul_aktivitas,
  ma.tanggal_mulai,
  ma.tanggal_selesai,
  ma.durasi_minggu,
  ma.total_sks,
  ma.status_activity,
  ma.status_nilai,
  
  -- Supervisors
  (SELECT GROUP_CONCAT(id_dosen SEPARATOR ',') 
   FROM mbkm_supervisors ms 
   WHERE ms.id_mbkm_activity = ma.id_mbkm_activity AND ms.is_active = 1) as dosen_pembimbing,
  
  -- Course Conversions
  (SELECT COUNT(*) 
   FROM mbkm_course_conversions mcc 
   WHERE mcc.id_mbkm_activity = ma.id_mbkm_activity) as jumlah_mk_konversi
   
FROM mbkm_activities ma
JOIN ref_mbkm_categories cat ON ma.id_mbkm_category = cat.id_mbkm_category
LEFT JOIN ref_mbkm_partners p ON ma.id_partner = p.id_partner
WHERE ma.deleted_at IS NULL;

-- View: Rekap MBKM per Program Studi
CREATE OR REPLACE VIEW `v_rekap_mbkm_prodi` AS
SELECT 
  msr.id_program_studi,
  msr.id_semester,
  cat.nama_category,
  COUNT(DISTINCT msr.id_mbkm_registration) as jumlah_peserta,
  COUNT(DISTINCT ma.id_mbkm_activity) as jumlah_aktivitas,
  SUM(ma.total_sks) as total_sks_konversi
FROM mbkm_student_registrations msr
LEFT JOIN mbkm_activities ma ON msr.id_mbkm_registration = ma.id_mbkm_registration
LEFT JOIN ref_mbkm_categories cat ON ma.id_mbkm_category = cat.id_mbkm_category
WHERE msr.status_registration = 'APPROVED' AND msr.deleted_at IS NULL
GROUP BY msr.id_program_studi, msr.id_semester, cat.id_mbkm_category;

-- View: Logbook dengan Approval Status
CREATE OR REPLACE VIEW `v_mbkm_logbook_status` AS
SELECT 
  ml.id_logbook,
  ml.id_mbkm_activity,
  ml.tanggal,
  ml.minggu_ke,
  ml.judul_kegiatan,
  ml.is_approved,
  ml.approved_at,
  ml.catatan_pembimbing,
  ma.judul_aktivitas,
  cat.nama_category
FROM mbkm_logbooks ml
JOIN mbkm_activities ma ON ml.id_mbkm_activity = ma.id_mbkm_activity
JOIN ref_mbkm_categories cat ON ma.id_mbkm_category = cat.id_mbkm_category
ORDER BY ml.tanggal DESC;

-- ============================================================================
-- SECTION 8: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Procedure: Register MBKM Student
CREATE PROCEDURE `sp_register_mbkm_student`(
  IN p_id_student_registration INT,
  IN p_id_program_studi INT,
  IN p_id_semester CHAR(5),
  IN p_id_mbkm_period INT,
  OUT p_id_mbkm_registration INT
)
BEGIN
  -- Insert registration
  INSERT INTO mbkm_student_registrations (
    id_student_registration,
    id_program_studi,
    id_semester,
    id_mbkm_period,
    status_registration
  ) VALUES (
    p_id_student_registration,
    p_id_program_studi,
    p_id_semester,
    p_id_mbkm_period,
    'PENDING'
  );
  
  SET p_id_mbkm_registration = LAST_INSERT_ID();
END$$

-- Procedure: Approve MBKM Activity
CREATE PROCEDURE `sp_approve_mbkm_activity`(
  IN p_id_mbkm_activity INT,
  IN p_approved_by INT,
  IN p_status ENUM('APPROVED','REJECTED'),
  IN p_alasan_reject TEXT
)
BEGIN
  IF p_status = 'APPROVED' THEN
    UPDATE mbkm_activities
    SET status_activity = 'APPROVED',
        approved_by = p_approved_by,
        approved_at = NOW(),
        updated_at = NOW()
    WHERE id_mbkm_activity = p_id_mbkm_activity;
  ELSE
    UPDATE mbkm_activities
    SET status_activity = 'CANCELLED',
        approved_by = p_approved_by,
        approved_at = NOW(),
        updated_at = NOW()
    WHERE id_mbkm_activity = p_id_mbkm_activity;
  END IF;
END$$

-- Procedure: Approve Course Conversion
CREATE PROCEDURE `sp_approve_course_conversion`(
  IN p_id_mbkm_conversion INT,
  IN p_approved_by INT,
  IN p_status ENUM('APPROVED','REJECTED'),
  IN p_alasan_reject TEXT
)
BEGIN
  UPDATE mbkm_course_conversions
  SET status_conversion = p_status,
      approved_by = p_approved_by,
      approved_at = NOW(),
      alasan_reject = p_alasan_reject,
      updated_at = NOW()
  WHERE id_mbkm_conversion = p_id_mbkm_conversion;
END$$

-- Procedure: Calculate MBKM Final Grade
CREATE PROCEDURE `sp_calculate_mbkm_grade`(
  IN p_id_mbkm_activity INT
)
BEGIN
  DECLARE v_nilai_rata DECIMAL(5,2);
  
  -- Calculate average from monitoring scores
  SELECT 
    ROUND((
      COALESCE(AVG(aspek_kesiapan), 0) +
      COALESCE(AVG(aspek_kerjasama), 0) +
      COALESCE(AVG(aspek_komunikasi), 0) +
      COALESCE(AVG(aspek_profesionalisme), 0) +
      COALESCE(AVG(aspek_teknis), 0)
    ) / 5, 2)
  INTO v_nilai_rata
  FROM mbkm_monitorings
  WHERE id_mbkm_activity = p_id_mbkm_activity;
  
  -- Update all course conversions with calculated grade
  UPDATE mbkm_course_conversions
  SET nilai_angka = v_nilai_rata,
      nilai_huruf = (
        CASE 
          WHEN v_nilai_rata >= 85 THEN 'A'
          WHEN v_nilai_rata >= 80 THEN 'AB'
          WHEN v_nilai_rata >= 75 THEN 'B'
          WHEN v_nilai_rata >= 70 THEN 'BC'
          WHEN v_nilai_rata >= 65 THEN 'C'
          WHEN v_nilai_rata >= 50 THEN 'D'
          ELSE 'E'
        END
      ),
      nilai_indeks = (
        CASE 
          WHEN v_nilai_rata >= 85 THEN 4.00
          WHEN v_nilai_rata >= 80 THEN 3.50
          WHEN v_nilai_rata >= 75 THEN 3.00
          WHEN v_nilai_rata >= 70 THEN 2.50
          WHEN v_nilai_rata >= 65 THEN 2.00
          WHEN v_nilai_rata >= 50 THEN 1.00
          ELSE 0.00
        END
      ),
      updated_at = NOW()
  WHERE id_mbkm_activity = p_id_mbkm_activity;
  
  -- Update activity status
  UPDATE mbkm_activities
  SET status_nilai = 'SELESAI',
      updated_at = NOW()
  WHERE id_mbkm_activity = p_id_mbkm_activity;
END$$

-- Function: Check MBKM Eligibility
CREATE FUNCTION `fn_check_mbkm_eligibility`(
  p_id_student_registration INT,
  p_id_semester CHAR(5)
)
RETURNS TINYINT(1)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE v_already_registered INT;
  
  -- Check if already registered in this semester
  SELECT COUNT(*) INTO v_already_registered
  FROM mbkm_student_registrations
  WHERE id_student_registration = p_id_student_registration
    AND id_semester = p_id_semester
    AND status_registration IN ('PENDING', 'APPROVED')
    AND deleted_at IS NULL;
  
  IF v_already_registered > 0 THEN
    RETURN 0; -- Not eligible (already registered)
  ELSE
    RETURN 1; -- Eligible
  END IF;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 9: TRIGGERS
-- ============================================================================

DELIMITER $$

-- Trigger: Auto calculate durasi minggu
CREATE TRIGGER `trg_calculate_duration`
BEFORE INSERT ON `mbkm_activities`
FOR EACH ROW
BEGIN
  IF NEW.tanggal_mulai IS NOT NULL AND NEW.tanggal_selesai IS NOT NULL THEN
    SET NEW.durasi_minggu = CEIL(DATEDIFF(NEW.tanggal_selesai, NEW.tanggal_mulai) / 7);
  END IF;
END$$

-- Trigger: Validate period before registration
CREATE TRIGGER `trg_validate_mbkm_period`
BEFORE INSERT ON `mbkm_student_registrations`
FOR EACH ROW
BEGIN
  DECLARE v_period_active INT;
  
  -- Check if MBKM period is active
  SELECT COUNT(*) INTO v_period_active
  FROM mbkm_periods
  WHERE id_mbkm_period = NEW.id_mbkm_period
    AND is_active = 1
    AND NOW() BETWEEN tanggal_buka_pendaftaran AND tanggal_tutup_pendaftaran
    AND deleted_at IS NULL;
  
  IF v_period_active = 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Periode pendaftaran MBKM belum dibuka atau sudah ditutup';
  END IF;
END$$

-- Trigger: Validate total SKS conversion
CREATE TRIGGER `trg_validate_sks_conversion`
BEFORE INSERT ON `mbkm_course_conversions`
FOR EACH ROW
BEGIN
  DECLARE v_total_sks INT;
  DECLARE v_max_sks INT;
  
  -- Get max SKS from activity
  SELECT total_sks INTO v_max_sks
  FROM mbkm_activities
  WHERE id_mbkm_activity = NEW.id_mbkm_activity;
  
  -- Get current total SKS
  SELECT COALESCE(SUM(sks), 0) INTO v_total_sks
  FROM mbkm_course_conversions
  WHERE id_mbkm_activity = NEW.id_mbkm_activity
    AND deleted_at IS NULL;
  
  -- Check if adding new SKS exceeds limit
  IF (v_total_sks + NEW.sks) > v_max_sks THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Total SKS konversi melebihi batas maksimal';
  END IF;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 10: INDEXES OPTIMIZATION
-- ============================================================================

ALTER TABLE `mbkm_activities`
  ADD INDEX `idx_semester_category` (`id_semester`, `id_mbkm_category`),
  ADD INDEX `idx_status_activity_nilai` (`status_activity`, `status_nilai`);

ALTER TABLE `mbkm_logbooks`
  ADD INDEX `idx_activity_minggu` (`id_mbkm_activity`, `minggu_ke`);

ALTER TABLE `mbkm_monitorings`
  ADD INDEX `idx_activity_minggu` (`id_mbkm_activity`, `minggu_ke`);

-- ============================================================================
-- END OF MBKM SERVICE SCHEMA
-- ============================================================================

SELECT 'MBKM Service Database Created Successfully!' as Status,
       'Total Tables: 12 (2 ref + 10 main)' as Info;
