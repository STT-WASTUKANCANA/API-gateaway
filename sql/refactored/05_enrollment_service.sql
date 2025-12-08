-- ============================================================================
-- SIMAK ENROLLMENT SERVICE (KRS)
-- Database: simak_enrollment
-- Version: 1.0
-- Created: 2025-11-11
-- Description: Service untuk mengelola KRS, nilai, konversi, dan absensi
-- Dependencies: simak_masterdata, simak_academic, simak_student, simak_hrm
-- ============================================================================

-- Drop database if exists
DROP DATABASE IF EXISTS `simak_enrollment`;

-- Create database
CREATE DATABASE `simak_enrollment` 
  DEFAULT CHARACTER SET utf8mb4 
  COLLATE utf8mb4_unicode_ci;

USE `simak_enrollment`;

-- ============================================================================
-- SECTION 1: REFERENCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: ref_request_types
-- Description: Master data tipe request nilai
-- ----------------------------------------------------------------------------
CREATE TABLE `ref_request_types` (
  `id_request_type` INT(11) NOT NULL AUTO_INCREMENT,
  `kode_type` VARCHAR(10) NOT NULL,
  `nama_type` VARCHAR(100) NOT NULL,
  `keterangan` TEXT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_request_type`),
  UNIQUE KEY `uk_kode_type` (`kode_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Master data tipe request nilai';

-- Initial data
INSERT INTO `ref_request_types` (`kode_type`, `nama_type`, `keterangan`) VALUES
('KONVERSI', 'Konversi Nilai', 'Request konversi nilai dari kampus lain'),
('SUSULAN', 'Ujian Susulan', 'Request ujian susulan'),
('PERBAIKAN', 'Perbaikan Nilai', 'Request perbaikan nilai');

-- ============================================================================
-- SECTION 2: KRS PERIOD MANAGEMENT
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: krs_periods
-- Source: wastu_aktif_krs
-- Description: Periode aktif KRS
-- ----------------------------------------------------------------------------
CREATE TABLE `krs_periods` (
  `id_krs_period` INT(11) NOT NULL AUTO_INCREMENT,
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  `tanggal_mulai_krs` DATE NOT NULL,
  `tanggal_selesai_krs` DATE NOT NULL,
  `is_active` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = periode aktif',
  `keterangan` TEXT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  PRIMARY KEY (`id_krs_period`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_is_active` (`is_active`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Periode aktif KRS';

-- ============================================================================
-- SECTION 3: KRS (KARTU RENCANA STUDI)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: enrollments
-- Source: krs_new
-- Description: Data KRS mahasiswa (Kartu Rencana Studi)
-- ----------------------------------------------------------------------------
CREATE TABLE `enrollments` (
  `id_enrollment` INT(11) NOT NULL AUTO_INCREMENT,
  `id_student_registration` INT(11) NOT NULL COMMENT 'FK to student.student_registrations',
  `id_class_room` INT(11) NOT NULL COMMENT 'FK to academic.class_rooms',
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  `id_kurikulum` INT(11) NOT NULL COMMENT 'FK to academic.curriculums',
  
  -- Course Info (denormalized for performance)
  `id_course` INT(11) NOT NULL COMMENT 'FK to academic.courses',
  `id_program_studi` INT(11) NOT NULL COMMENT 'FK to academic.study_programs',
  `semester_ke` TINYINT(2) NOT NULL COMMENT 'Semester ke berapa (1-8)',
  `sks` TINYINT(2) NOT NULL,
  
  -- Dosen Pengajar
  `id_dosen` INT(11) NULL COMMENT 'FK to hrm.dosen',
  
  -- Validasi
  `nomor_validasi` VARCHAR(30) NULL,
  `tanggal_validasi` DATE NULL,
  `validated_by` INT(11) NULL COMMENT 'ID dosen wali atau kaprodi',
  
  -- Status
  `status_enrollment` ENUM('DRAFT','APPROVED','REJECTED','CANCELLED') NOT NULL DEFAULT 'DRAFT',
  `allow_absensi` TINYINT(1) NOT NULL DEFAULT 0 COMMENT '1 = bisa absen',
  
  -- Timestamps
  `tanggal_krs` DATE NOT NULL,
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` TIMESTAMP NULL DEFAULT NULL,
  
  PRIMARY KEY (`id_enrollment`),
  UNIQUE KEY `uk_student_class_room` (`id_student_registration`, `id_class_room`, `id_semester`),
  KEY `idx_id_student_registration` (`id_student_registration`),
  KEY `idx_id_class_room` (`id_class_room`),
  KEY `idx_id_semester` (`id_semester`),
  KEY `idx_id_course` (`id_course`),
  KEY `idx_id_dosen` (`id_dosen`),
  KEY `idx_status_enrollment` (`status_enrollment`),
  KEY `idx_tanggal_krs` (`tanggal_krs`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Data KRS mahasiswa';

-- ----------------------------------------------------------------------------
-- Table: enrollment_notes
-- Source: krs_new_note
-- Description: Catatan KRS mahasiswa per semester
-- ----------------------------------------------------------------------------
CREATE TABLE `enrollment_notes` (
  `id_enrollment_note` INT(11) NOT NULL AUTO_INCREMENT,
  `id_student_registration` INT(11) NOT NULL COMMENT 'FK to student.student_registrations',
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  
  -- Catatan
  `catatan_dosen_wali` TEXT NULL COMMENT 'Catatan dari dosen wali',
  `catatan_mahasiswa` TEXT NULL COMMENT 'Catatan dari mahasiswa',
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_enrollment_note`),
  UNIQUE KEY `uk_student_semester` (`id_student_registration`, `id_semester`),
  KEY `idx_id_student_registration` (`id_student_registration`),
  KEY `idx_id_semester` (`id_semester`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Catatan KRS mahasiswa';

-- ============================================================================
-- SECTION 4: NILAI (GRADES)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: grades
-- Description: Nilai mahasiswa per mata kuliah
-- ----------------------------------------------------------------------------
CREATE TABLE `grades` (
  `id_grade` INT(11) NOT NULL AUTO_INCREMENT,
  `id_enrollment` INT(11) NOT NULL,
  `id_student_registration` INT(11) NOT NULL COMMENT 'FK to student.student_registrations',
  `id_class_room` INT(11) NOT NULL COMMENT 'FK to academic.class_rooms',
  
  -- Komponen Nilai
  `nilai_tugas` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_quiz` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_uts` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_uas` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_praktikum` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_laporan` DECIMAL(5,2) NULL DEFAULT 0.00,
  
  -- Nilai Akhir
  `nilai_angka` DECIMAL(5,2) NULL DEFAULT 0.00 COMMENT 'Nilai akhir 0-100',
  `nilai_huruf` CHAR(2) NULL COMMENT 'A, AB, B, BC, C, D, E',
  `nilai_indeks` DECIMAL(3,2) NULL COMMENT '4.00, 3.50, 3.00, 2.50, 2.00, 1.00, 0.00',
  
  -- Status
  `is_lulus` TINYINT(1) NULL DEFAULT NULL COMMENT '1=Lulus, 0=Tidak Lulus',
  `status_nilai` ENUM('DRAFT','FINAL','APPROVED') NOT NULL DEFAULT 'DRAFT',
  
  -- Approval
  `approved_by` INT(11) NULL COMMENT 'ID dosen atau admin',
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_grade`),
  UNIQUE KEY `uk_enrollment` (`id_enrollment`),
  KEY `idx_id_student_registration` (`id_student_registration`),
  KEY `idx_id_class_room` (`id_class_room`),
  KEY `idx_nilai_huruf` (`nilai_huruf`),
  KEY `idx_status_nilai` (`status_nilai`),
  
  CONSTRAINT `fk_grade_enrollment` FOREIGN KEY (`id_enrollment`) REFERENCES `enrollments` (`id_enrollment`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Nilai mahasiswa';

-- ----------------------------------------------------------------------------
-- Table: grade_histories
-- Description: History perubahan nilai
-- ----------------------------------------------------------------------------
CREATE TABLE `grade_histories` (
  `id_grade_history` INT(11) NOT NULL AUTO_INCREMENT,
  `id_grade` INT(11) NOT NULL,
  `nilai_angka_old` DECIMAL(5,2) NULL,
  `nilai_angka_new` DECIMAL(5,2) NULL,
  `nilai_huruf_old` CHAR(2) NULL,
  `nilai_huruf_new` CHAR(2) NULL,
  `alasan_perubahan` TEXT NULL,
  `changed_by` INT(11) NULL,
  `changed_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_grade_history`),
  KEY `idx_id_grade` (`id_grade`),
  CONSTRAINT `fk_grade_history_grade` FOREIGN KEY (`id_grade`) REFERENCES `grades` (`id_grade`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='History perubahan nilai';

-- ============================================================================
-- SECTION 5: NILAI KHUSUS (SKRIPSI, KONVERSI, dll)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: thesis_examiner_grades
-- Source: wastu_nilai_penguji_skripsi
-- Description: Nilai penguji skripsi/tugas akhir
-- ----------------------------------------------------------------------------
CREATE TABLE `thesis_examiner_grades` (
  `id_thesis_grade` INT(11) NOT NULL AUTO_INCREMENT,
  `id_student_registration` INT(11) NOT NULL COMMENT 'FK to student.student_registrations',
  `id_semester` CHAR(5) NOT NULL COMMENT 'FK to academic.semesters',
  
  -- Nilai dari masing-masing penguji (4 penguji)
  `nilai_penguji_1` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_penguji_2` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_penguji_3` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_penguji_4` DECIMAL(5,2) NULL DEFAULT 0.00,
  
  -- Nilai Akhir
  `nilai_rata_rata` DECIMAL(5,2) NULL DEFAULT 0.00,
  `nilai_huruf` CHAR(2) NULL,
  
  -- Status
  `status_approval` ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `approved_by` INT(11) NULL,
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_thesis_grade`),
  UNIQUE KEY `uk_student_semester` (`id_student_registration`, `id_semester`),
  KEY `idx_id_student_registration` (`id_student_registration`),
  KEY `idx_status_approval` (`status_approval`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Nilai penguji skripsi';

-- ----------------------------------------------------------------------------
-- Table: grade_requests
-- Source: wastu_request_nilai
-- Description: Request nilai (konversi, susulan, perbaikan)
-- ----------------------------------------------------------------------------
CREATE TABLE `grade_requests` (
  `id_request` INT(11) NOT NULL AUTO_INCREMENT,
  `id_request_type` INT(11) NOT NULL COMMENT 'FK to ref_request_types',
  `id_student_registration` INT(11) NOT NULL COMMENT 'FK to student.student_registrations',
  `id_enrollment` INT(11) NULL COMMENT 'FK to enrollments (untuk susulan/perbaikan)',
  
  -- Data Konversi (jika kategori = KONVERSI)
  `kode_pt_asal` VARCHAR(20) NULL COMMENT 'Kode PT asal (untuk konversi)',
  `nama_pt_asal` VARCHAR(255) NULL,
  `kode_mk_asal` VARCHAR(20) NULL,
  `nama_mk_asal` VARCHAR(255) NULL,
  `sks_mk_asal` TINYINT(2) NULL,
  
  -- Nilai Request
  `nilai_angka` DECIMAL(5,2) NULL,
  `nilai_huruf` CHAR(2) NULL,
  `nilai_indeks` DECIMAL(3,2) NULL,
  
  -- Dokumen Pendukung
  `file_transkrip` VARCHAR(255) NULL,
  `file_sertifikat` VARCHAR(255) NULL,
  `keterangan` TEXT NULL,
  
  -- Status
  `status_request` ENUM('PENDING','APPROVED','REJECTED') NOT NULL DEFAULT 'PENDING',
  `alasan_reject` TEXT NULL,
  `approved_by` INT(11) NULL,
  `approved_at` TIMESTAMP NULL DEFAULT NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_request`),
  KEY `idx_id_request_type` (`id_request_type`),
  KEY `idx_id_student_registration` (`id_student_registration`),
  KEY `idx_id_enrollment` (`id_enrollment`),
  KEY `idx_status_request` (`status_request`),
  
  CONSTRAINT `fk_request_type` FOREIGN KEY (`id_request_type`) REFERENCES `ref_request_types` (`id_request_type`),
  CONSTRAINT `fk_request_enrollment` FOREIGN KEY (`id_enrollment`) REFERENCES `enrollments` (`id_enrollment`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Request nilai konversi, susulan, perbaikan';

-- ============================================================================
-- SECTION 6: ABSENSI
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Table: attendances
-- Description: Absensi mahasiswa per pertemuan
-- ----------------------------------------------------------------------------
CREATE TABLE `attendances` (
  `id_attendance` INT(11) NOT NULL AUTO_INCREMENT,
  `id_enrollment` INT(11) NOT NULL,
  `id_class_room` INT(11) NOT NULL COMMENT 'FK to academic.class_rooms',
  `pertemuan_ke` TINYINT(2) NOT NULL COMMENT 'Pertemuan ke 1-16',
  `tanggal_pertemuan` DATE NOT NULL,
  
  -- Status Kehadiran
  `status_kehadiran` ENUM('HADIR','IZIN','SAKIT','ALPHA') NOT NULL DEFAULT 'HADIR',
  `keterangan` TEXT NULL,
  
  -- Topik Perkuliahan
  `topik_pertemuan` VARCHAR(255) NULL,
  
  `created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` TIMESTAMP NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  
  PRIMARY KEY (`id_attendance`),
  UNIQUE KEY `uk_enrollment_pertemuan` (`id_enrollment`, `pertemuan_ke`),
  KEY `idx_id_enrollment` (`id_enrollment`),
  KEY `idx_id_class_room` (`id_class_room`),
  KEY `idx_tanggal_pertemuan` (`tanggal_pertemuan`),
  KEY `idx_status_kehadiran` (`status_kehadiran`),
  
  CONSTRAINT `fk_attendance_enrollment` FOREIGN KEY (`id_enrollment`) REFERENCES `enrollments` (`id_enrollment`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci 
COMMENT='Absensi mahasiswa';

-- ============================================================================
-- SECTION 7: VIEWS FOR REPORTING
-- ============================================================================

-- View: KRS Mahasiswa dengan Detail Lengkap
CREATE OR REPLACE VIEW `v_krs_mahasiswa` AS
SELECT 
  e.id_enrollment,
  e.id_student_registration,
  e.id_semester,
  e.id_course,
  e.id_class_room,
  e.sks,
  e.status_enrollment,
  e.tanggal_krs,
  e.nomor_validasi,
  e.tanggal_validasi,
  
  -- Aggregated attendance stats
  (SELECT COUNT(*) FROM attendances a WHERE a.id_enrollment = e.id_enrollment AND a.status_kehadiran = 'HADIR') as total_hadir,
  (SELECT COUNT(*) FROM attendances a WHERE a.id_enrollment = e.id_enrollment AND a.status_kehadiran = 'ALPHA') as total_alpha,
  
  -- Grade info
  g.nilai_angka,
  g.nilai_huruf,
  g.nilai_indeks,
  g.is_lulus,
  g.status_nilai
FROM enrollments e
LEFT JOIN grades g ON e.id_enrollment = g.id_enrollment
WHERE e.deleted_at IS NULL;

-- View: Rekap Nilai per Mahasiswa per Semester
CREATE OR REPLACE VIEW `v_rekap_nilai_semester` AS
SELECT 
  e.id_student_registration,
  e.id_semester,
  COUNT(e.id_enrollment) as total_mata_kuliah,
  SUM(e.sks) as total_sks,
  SUM(CASE WHEN g.is_lulus = 1 THEN e.sks ELSE 0 END) as sks_lulus,
  SUM(CASE WHEN g.nilai_indeks IS NOT NULL THEN e.sks * g.nilai_indeks ELSE 0 END) as total_bobot,
  ROUND(
    SUM(CASE WHEN g.nilai_indeks IS NOT NULL THEN e.sks * g.nilai_indeks ELSE 0 END) / 
    NULLIF(SUM(CASE WHEN g.nilai_indeks IS NOT NULL THEN e.sks ELSE 0 END), 0),
    2
  ) as ips
FROM enrollments e
LEFT JOIN grades g ON e.id_enrollment = g.id_enrollment
WHERE e.deleted_at IS NULL AND e.status_enrollment = 'APPROVED'
GROUP BY e.id_student_registration, e.id_semester;

-- View: Rekap Absensi per Mahasiswa per Kelas
CREATE OR REPLACE VIEW `v_rekap_absensi` AS
SELECT 
  e.id_enrollment,
  e.id_student_registration,
  e.id_class_room,
  COUNT(a.id_attendance) as total_pertemuan,
  SUM(CASE WHEN a.status_kehadiran = 'HADIR' THEN 1 ELSE 0 END) as total_hadir,
  SUM(CASE WHEN a.status_kehadiran = 'IZIN' THEN 1 ELSE 0 END) as total_izin,
  SUM(CASE WHEN a.status_kehadiran = 'SAKIT' THEN 1 ELSE 0 END) as total_sakit,
  SUM(CASE WHEN a.status_kehadiran = 'ALPHA' THEN 1 ELSE 0 END) as total_alpha,
  ROUND(
    (SUM(CASE WHEN a.status_kehadiran = 'HADIR' THEN 1 ELSE 0 END) * 100.0) / 
    NULLIF(COUNT(a.id_attendance), 0),
    2
  ) as persentase_kehadiran
FROM enrollments e
LEFT JOIN attendances a ON e.id_enrollment = a.id_enrollment
WHERE e.deleted_at IS NULL
GROUP BY e.id_enrollment, e.id_student_registration, e.id_class_room;

-- View: Request Nilai Pending
CREATE OR REPLACE VIEW `v_request_nilai_pending` AS
SELECT 
  gr.id_request,
  rt.nama_type as jenis_request,
  gr.id_student_registration,
  gr.kode_pt_asal,
  gr.nama_pt_asal,
  gr.kode_mk_asal,
  gr.nama_mk_asal,
  gr.sks_mk_asal,
  gr.nilai_angka,
  gr.nilai_huruf,
  gr.status_request,
  gr.created_at
FROM grade_requests gr
JOIN ref_request_types rt ON gr.id_request_type = rt.id_request_type
WHERE gr.status_request = 'PENDING'
ORDER BY gr.created_at ASC;

-- ============================================================================
-- SECTION 8: STORED PROCEDURES & FUNCTIONS
-- ============================================================================

DELIMITER $$

-- Function: Calculate Grade Letter from Angka
CREATE FUNCTION `fn_get_grade_letter`(p_nilai_angka DECIMAL(5,2))
RETURNS CHAR(2)
DETERMINISTIC
BEGIN
  DECLARE v_huruf CHAR(2);
  
  IF p_nilai_angka >= 85 THEN SET v_huruf = 'A';
  ELSEIF p_nilai_angka >= 80 THEN SET v_huruf = 'AB';
  ELSEIF p_nilai_angka >= 75 THEN SET v_huruf = 'B';
  ELSEIF p_nilai_angka >= 70 THEN SET v_huruf = 'BC';
  ELSEIF p_nilai_angka >= 65 THEN SET v_huruf = 'C';
  ELSEIF p_nilai_angka >= 50 THEN SET v_huruf = 'D';
  ELSE SET v_huruf = 'E';
  END IF;
  
  RETURN v_huruf;
END$$

-- Function: Calculate Indeks from Huruf
CREATE FUNCTION `fn_get_grade_indeks`(p_nilai_huruf CHAR(2))
RETURNS DECIMAL(3,2)
DETERMINISTIC
BEGIN
  DECLARE v_indeks DECIMAL(3,2);
  
  CASE p_nilai_huruf
    WHEN 'A' THEN SET v_indeks = 4.00;
    WHEN 'AB' THEN SET v_indeks = 3.50;
    WHEN 'B' THEN SET v_indeks = 3.00;
    WHEN 'BC' THEN SET v_indeks = 2.50;
    WHEN 'C' THEN SET v_indeks = 2.00;
    WHEN 'D' THEN SET v_indeks = 1.00;
    ELSE SET v_indeks = 0.00;
  END CASE;
  
  RETURN v_indeks;
END$$

-- Function: Check if student passes
CREATE FUNCTION `fn_is_lulus`(p_nilai_huruf CHAR(2))
RETURNS TINYINT(1)
DETERMINISTIC
BEGIN
  IF p_nilai_huruf IN ('A', 'AB', 'B', 'BC', 'C') THEN
    RETURN 1;
  ELSE
    RETURN 0;
  END IF;
END$$

-- Procedure: Calculate IPS (Indeks Prestasi Semester)
CREATE PROCEDURE `sp_calculate_ips`(
  IN p_id_student_registration INT,
  IN p_id_semester CHAR(5),
  OUT p_ips DECIMAL(4,2),
  OUT p_total_sks INT
)
BEGIN
  DECLARE v_total_bobot DECIMAL(10,2);
  
  -- Calculate total bobot and SKS
  SELECT 
    COALESCE(SUM(e.sks * g.nilai_indeks), 0),
    COALESCE(SUM(CASE WHEN g.nilai_indeks IS NOT NULL THEN e.sks ELSE 0 END), 0)
  INTO v_total_bobot, p_total_sks
  FROM enrollments e
  JOIN grades g ON e.id_enrollment = g.id_enrollment
  WHERE e.id_student_registration = p_id_student_registration
    AND e.id_semester = p_id_semester
    AND e.status_enrollment = 'APPROVED'
    AND e.deleted_at IS NULL;
  
  -- Calculate IPS
  IF p_total_sks > 0 THEN
    SET p_ips = ROUND(v_total_bobot / p_total_sks, 2);
  ELSE
    SET p_ips = 0.00;
  END IF;
END$$

-- Procedure: Finalize Grade (auto calculate huruf, indeks, lulus)
CREATE PROCEDURE `sp_finalize_grade`(
  IN p_id_grade INT
)
BEGIN
  DECLARE v_nilai_angka DECIMAL(5,2);
  DECLARE v_nilai_huruf CHAR(2);
  DECLARE v_nilai_indeks DECIMAL(3,2);
  DECLARE v_is_lulus TINYINT(1);
  
  -- Get nilai_angka
  SELECT nilai_angka INTO v_nilai_angka
  FROM grades
  WHERE id_grade = p_id_grade;
  
  -- Calculate huruf, indeks, lulus
  SET v_nilai_huruf = fn_get_grade_letter(v_nilai_angka);
  SET v_nilai_indeks = fn_get_grade_indeks(v_nilai_huruf);
  SET v_is_lulus = fn_is_lulus(v_nilai_huruf);
  
  -- Update grade
  UPDATE grades
  SET nilai_huruf = v_nilai_huruf,
      nilai_indeks = v_nilai_indeks,
      is_lulus = v_is_lulus,
      status_nilai = 'FINAL',
      updated_at = NOW()
  WHERE id_grade = p_id_grade;
END$$

-- Procedure: Approve Enrollment (KRS)
CREATE PROCEDURE `sp_approve_enrollment`(
  IN p_id_enrollment INT,
  IN p_validated_by INT,
  IN p_nomor_validasi VARCHAR(30)
)
BEGIN
  UPDATE enrollments
  SET status_enrollment = 'APPROVED',
      nomor_validasi = p_nomor_validasi,
      tanggal_validasi = CURDATE(),
      validated_by = p_validated_by,
      allow_absensi = 1,
      updated_at = NOW()
  WHERE id_enrollment = p_id_enrollment;
END$$

-- Procedure: Record Attendance
CREATE PROCEDURE `sp_record_attendance`(
  IN p_id_enrollment INT,
  IN p_id_class_room INT,
  IN p_pertemuan_ke TINYINT,
  IN p_tanggal_pertemuan DATE,
  IN p_status_kehadiran ENUM('HADIR','IZIN','SAKIT','ALPHA'),
  IN p_topik_pertemuan VARCHAR(255)
)
BEGIN
  INSERT INTO attendances (
    id_enrollment,
    id_class_room,
    pertemuan_ke,
    tanggal_pertemuan,
    status_kehadiran,
    topik_pertemuan
  ) VALUES (
    p_id_enrollment,
    p_id_class_room,
    p_pertemuan_ke,
    p_tanggal_pertemuan,
    p_status_kehadiran,
    p_topik_pertemuan
  )
  ON DUPLICATE KEY UPDATE
    status_kehadiran = p_status_kehadiran,
    topik_pertemuan = p_topik_pertemuan,
    updated_at = NOW();
END$$

-- Procedure: Approve Grade Request
CREATE PROCEDURE `sp_approve_grade_request`(
  IN p_id_request INT,
  IN p_approved_by INT,
  IN p_status ENUM('APPROVED','REJECTED'),
  IN p_alasan_reject TEXT
)
BEGIN
  UPDATE grade_requests
  SET status_request = p_status,
      approved_by = p_approved_by,
      approved_at = NOW(),
      alasan_reject = p_alasan_reject,
      updated_at = NOW()
  WHERE id_request = p_id_request;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 9: TRIGGERS
-- ============================================================================

DELIMITER $$

-- Trigger: Auto finalize grade when nilai_angka updated
CREATE TRIGGER `trg_auto_finalize_grade`
BEFORE UPDATE ON `grades`
FOR EACH ROW
BEGIN
  IF NEW.nilai_angka != OLD.nilai_angka AND NEW.nilai_angka IS NOT NULL THEN
    SET NEW.nilai_huruf = fn_get_grade_letter(NEW.nilai_angka);
    SET NEW.nilai_indeks = fn_get_grade_indeks(NEW.nilai_huruf);
    SET NEW.is_lulus = fn_is_lulus(NEW.nilai_huruf);
  END IF;
END$$

-- Trigger: Record grade history on update
CREATE TRIGGER `trg_grade_history`
AFTER UPDATE ON `grades`
FOR EACH ROW
BEGIN
  IF OLD.nilai_angka != NEW.nilai_angka OR OLD.nilai_huruf != NEW.nilai_huruf THEN
    INSERT INTO grade_histories (
      id_grade,
      nilai_angka_old,
      nilai_angka_new,
      nilai_huruf_old,
      nilai_huruf_new
    ) VALUES (
      NEW.id_grade,
      OLD.nilai_angka,
      NEW.nilai_angka,
      OLD.nilai_huruf,
      NEW.nilai_huruf
    );
  END IF;
END$$

-- Trigger: Auto calculate thesis average
CREATE TRIGGER `trg_calculate_thesis_average`
BEFORE UPDATE ON `thesis_examiner_grades`
FOR EACH ROW
BEGIN
  DECLARE v_avg DECIMAL(5,2);
  
  -- Calculate average from 4 examiners
  SET v_avg = (
    COALESCE(NEW.nilai_penguji_1, 0) + 
    COALESCE(NEW.nilai_penguji_2, 0) + 
    COALESCE(NEW.nilai_penguji_3, 0) + 
    COALESCE(NEW.nilai_penguji_4, 0)
  ) / 4;
  
  SET NEW.nilai_rata_rata = v_avg;
  SET NEW.nilai_huruf = fn_get_grade_letter(v_avg);
END$$

-- Trigger: Validate enrollment period
CREATE TRIGGER `trg_validate_enrollment_period`
BEFORE INSERT ON `enrollments`
FOR EACH ROW
BEGIN
  DECLARE v_period_active INT;
  
  -- Check if KRS period is active for this semester
  SELECT COUNT(*) INTO v_period_active
  FROM krs_periods
  WHERE id_semester = NEW.id_semester
    AND is_active = 1
    AND CURDATE() BETWEEN tanggal_mulai_krs AND tanggal_selesai_krs
    AND deleted_at IS NULL;
  
  IF v_period_active = 0 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Periode KRS belum dibuka atau sudah ditutup';
  END IF;
END$$

DELIMITER ;

-- ============================================================================
-- SECTION 10: INDEXES OPTIMIZATION
-- ============================================================================

ALTER TABLE `enrollments`
  ADD INDEX `idx_semester_student` (`id_semester`, `id_student_registration`),
  ADD INDEX `idx_prodi_semester` (`id_program_studi`, `id_semester`);

ALTER TABLE `grades`
  ADD INDEX `idx_student_nilai` (`id_student_registration`, `nilai_huruf`);

ALTER TABLE `attendances`
  ADD INDEX `idx_class_tanggal` (`id_class_room`, `tanggal_pertemuan`);

-- ============================================================================
-- END OF ENROLLMENT SERVICE SCHEMA
-- ============================================================================

SELECT 'Enrollment Service Database Created Successfully!' as Status,
       'Total Tables: 10 (1 ref + 9 main)' as Info;
