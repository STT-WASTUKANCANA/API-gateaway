-- ============================================================================
-- SAMPLE DATA FOR ALL SERVICES
-- Purpose: Insert dummy data for API development and testing
-- Note: 5 rows per main table
-- ============================================================================

-- ============================================================================
-- CLEAR EXISTING SAMPLE DATA (TRUNCATE TABLES)
-- WARNING: This will delete all existing data in these tables!
-- ============================================================================

-- Disable foreign key checks temporarily
SET FOREIGN_KEY_CHECKS = 0;

-- Disable SQL_MODE strict checks to allow easier data insertion
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO';

-- SERVICE 8: SUPPORT
USE simak_support;
TRUNCATE TABLE `system_logs`;
TRUNCATE TABLE `api_keys`;
TRUNCATE TABLE `banners`;
TRUNCATE TABLE `tickets`;

-- SERVICE 7: LMS
USE simak_lms;
TRUNCATE TABLE `documents`;
TRUNCATE TABLE `assignments`;
TRUNCATE TABLE `course_materials`;
TRUNCATE TABLE `rps_documents`;

-- SERVICE 6: MBKM
USE simak_mbkm;
TRUNCATE TABLE `mbkm_activities`;
TRUNCATE TABLE `mbkm_student_registrations`;
TRUNCATE TABLE `ref_mbkm_partners`;
TRUNCATE TABLE `mbkm_periods`;

-- SERVICE 5: ENROLLMENT
USE simak_enrollment;
TRUNCATE TABLE `grades`;
TRUNCATE TABLE `enrollments`;
TRUNCATE TABLE `krs_periods`;

-- SERVICE 4: ACADEMIC
USE simak_academic;
TRUNCATE TABLE `rooms`;
TRUNCATE TABLE `buildings`;
TRUNCATE TABLE `curriculums`;
TRUNCATE TABLE `courses`;
TRUNCATE TABLE `study_programs`;
TRUNCATE TABLE `semesters`;
TRUNCATE TABLE `academic_years`;

-- SERVICE 3: STUDENT
USE simak_student;
TRUNCATE TABLE `student_registrations`;
TRUNCATE TABLE `students`;

-- SERVICE 2: HRM
USE simak_hrm;
TRUNCATE TABLE `staff`;
TRUNCATE TABLE `dosen`;

-- Re-enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Restore SQL_MODE
SET SQL_MODE=@OLD_SQL_MODE;

-- ============================================================================
-- SERVICE 1: MASTER DATA (Reference tables already have initial data)
-- ============================================================================
-- Master data sudah memiliki initial data yang cukup
-- Tidak perlu data dummy tambahan

-- ============================================================================
-- SERVICE 2: HRM - HUMAN RESOURCE MANAGEMENT
-- ============================================================================
USE simak_hrm;

-- Insert Dosen (5 records)
INSERT INTO `dosen` (`nidn`, `nama_dosen`, `gelar_depan`, `gelar_belakang`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `id_agama`, `nik`, `email_institusi`, `telepon_seluler`, `password`, `is_active`) VALUES
('0101018901', 'Budi Santoso', 'Dr.', 'M.Kom', 'L', 'Jakarta', '1989-01-01', 1, '3201010189010001', 'budi.santoso@kampus.ac.id', '081234567801', '$2y$10$hash1', 1),
('0202028902', 'Siti Nurhaliza', 'Dr.', 'M.T', 'P', 'Bandung', '1989-02-02', 1, '3202020289020002', 'siti.nurhaliza@kampus.ac.id', '081234567802', '$2y$10$hash2', 1),
('0303038903', 'Ahmad Wijaya', 'Prof. Dr.', 'M.Si', 'L', 'Surabaya', '1989-03-03', 1, '3203030389030003', 'ahmad.wijaya@kampus.ac.id', '081234567803', '$2y$10$hash3', 1),
('0404048904', 'Rina Kusuma', NULL, 'M.Pd', 'P', 'Yogyakarta', '1989-04-04', 1, '3204040489040004', 'rina.kusuma@kampus.ac.id', '081234567804', '$2y$10$hash4', 1),
('0505058905', 'Dedi Hermawan', 'Ir.', 'M.T', 'L', 'Semarang', '1989-05-05', 1, '3205050589050005', 'dedi.hermawan@kampus.ac.id', '081234567805', '$2y$10$hash5', 1);

-- Insert Staff (5 records)
INSERT INTO `staff` (`nip`, `nama_staff`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `id_agama`, `nik`, `email`, `telepon`, `unit_kerja`, `jabatan`, `password`, `is_active`) VALUES
('199001012015041001', 'Yudi Prasetyo', 'L', 'Jakarta', '1990-01-01', 1, '3201010190010001', 'yudi.prasetyo@kampus.ac.id', '081234567901', 'Akademik', 'Staff Akademik', '$2y$10$hash6', 1),
('199002022015042002', 'Dewi Lestari', 'P', 'Bandung', '1990-02-02', 1, '3202020290020002', 'dewi.lestari@kampus.ac.id', '081234567902', 'Keuangan', 'Staff Keuangan', '$2y$10$hash7', 1),
('199003032015043003', 'Hendra Saputra', 'L', 'Surabaya', '1990-03-03', 1, '3203030390030003', 'hendra.saputra@kampus.ac.id', '081234567903', 'Kemahasiswaan', 'Staff Kemahasiswaan', '$2y$10$hash8', 1),
('199004042015044004', 'Fitri Handayani', 'P', 'Yogyakarta', '1990-04-04', 1, '3204040490040004', 'fitri.handayani@kampus.ac.id', '081234567904', 'IT', 'Staff IT', '$2y$10$hash9', 1),
('199005052015045005', 'Agus Setiawan', 'L', 'Semarang', '1990-05-05', 1, '3205050590050005', 'agus.setiawan@kampus.ac.id', '081234567905', 'Perpustakaan', 'Staff Perpustakaan', '$2y$10$hash10', 1);

-- ============================================================================
-- SERVICE 3: STUDENT - MAHASISWA & PMB
-- ============================================================================
USE simak_student;

-- Insert Students (5 records)
INSERT INTO `students` (`nama_mahasiswa`, `jenis_kelamin`, `tempat_lahir`, `tanggal_lahir`, `id_agama`, `nik`, `email_pribadi`, `telepon_seluler`) VALUES
('Andi Nugraha', 'L', 'Jakarta', '2006-01-15', 1, '3201011506060001', '2024010001@student.kampus.ac.id', '081234560001'),
('Bella Safitri', 'P', 'Bandung', '2006-02-20', 1, '3202022006060002', '2024010002@student.kampus.ac.id', '081234560002'),
('Candra Wijaya', 'L', 'Surabaya', '2006-03-25', 1, '3203032506060003', '2024010003@student.kampus.ac.id', '081234560003'),
('Diana Puspita', 'P', 'Yogyakarta', '2006-04-10', 1, '3204041006060004', '2024010004@student.kampus.ac.id', '081234560004'),
('Eko Prasetyo', 'L', 'Semarang', '2006-05-05', 1, '3205050506060005', '2024010005@student.kampus.ac.id', '081234560005');

-- Insert Student Registrations (5 records)
-- Note: Uses actual column names from student_registrations
-- Mapping for `id_jalur_pendaftaran`: 1=SNMPTN,2=SBMPTN,3=MANDIRI,4=PRESTASI
INSERT INTO `student_registrations` (`id_student`, `id_program_studi`, `nim`, `id_jalur_pendaftaran`, `kode_pendaftaran`, `tanggal_masuk`, `semester_mulai`, `id_status_mahasiswa`, `ipk`, `is_active`) VALUES
(1, 1, '2024010001', 1, 'PMB/2024/001', '2024-07-01', '20241', 1, 0.00, 1),
(2, 1, '2024010002', 2, 'PMB/2024/002', '2024-07-02', '20241', 1, 0.00, 1),
(3, 2, '2024010003', 3, 'PMB/2024/003', '2024-07-03', '20241', 1, 0.00, 1),
(4, 2, '2024010004', 4, 'PMB/2024/004', '2024-07-04', '20241', 1, 0.00, 1),
(5, 3, '2024010005', 3, 'PMB/2024/005', '2024-07-05', '20241', 1, 0.00, 1);

-- ============================================================================
-- SERVICE 4: ACADEMIC - AKADEMIK
-- ============================================================================
USE simak_academic;

-- Insert Academic Year (1 record)
INSERT INTO `academic_years` (`kode_tahun_ajaran`, `nama_tahun_ajaran`, `tahun_mulai`, `tahun_selesai`, `tanggal_mulai`, `tanggal_selesai`, `is_active`) VALUES
('2024/2025', 'Tahun Ajaran 2024/2025', 2024, 2025, '2024-08-01', '2025-07-31', 1);

-- Insert Semesters (5 records)
INSERT INTO `semesters` (`id_semester`, `nama_semester`, `semester_ke`, `id_tahun_ajaran`, `tanggal_mulai`, `tanggal_selesai`, `is_active`) VALUES
('20241', 'Semester Ganjil 2024/2025', 1, 1, '2024-08-01', '2024-12-31', 1),
('20242', 'Semester Genap 2024/2025', 2, 1, '2025-01-01', '2025-07-31', 0),
('20231', 'Semester Ganjil 2023/2024', 1, 1, '2023-08-01', '2023-12-31', 0),
('20232', 'Semester Genap 2023/2024', 2, 1, '2024-01-01', '2024-07-31', 0),
('20221', 'Semester Ganjil 2022/2023', 1, 1, '2022-08-01', '2022-12-31', 0);

-- Insert Study Programs (5 records)
-- Note: id_jenis_program_studi: 1=REG (Reguler), 2=KLS_KRYWN, 3=EKSTENSI, etc
INSERT INTO `study_programs` (`kode_program_studi`, `nama_program_studi`, `id_jenjang_pendidikan`, `id_jenis_program_studi`, `sks_lulus`, `gelar_lulusan`, `status_akreditasi`, `is_active`) VALUES
('IF-S1', 'Teknik Informatika', 1, 1, 144, 'S.Kom', 'B', 1),
('SI-S1', 'Sistem Informasi', 1, 1, 144, 'S.Kom', 'B', 1),
('TI-S1', 'Teknik Industri', 1, 1, 144, 'S.T', 'B', 1),
('TE-S1', 'Teknik Elektro', 1, 1, 144, 'S.T', 'C', 1),
('TM-S1', 'Teknik Mesin', 1, 1, 144, 'S.T', 'B', 1);

-- Insert Courses (5 records)
INSERT INTO `courses` (`kode_course`, `nama_course`, `id_program_studi`, `id_jenjang_pendidikan`, `sks_tatap_muka`, `sks_praktikum`, `sks_total`, `jenis_course`, `is_active`) VALUES
('IF101', 'Algoritma dan Pemrograman', 1, 1, 2, 1, 3, 'TEORI_PRAKTIKUM', 1),
('IF102', 'Struktur Data', 1, 1, 2, 1, 3, 'TEORI_PRAKTIKUM', 1),
('IF103', 'Basis Data', 1, 1, 2, 1, 3, 'TEORI_PRAKTIKUM', 1),
('IF104', 'Pemrograman Web', 1, 1, 2, 1, 3, 'TEORI_PRAKTIKUM', 1),
('IF105', 'Matematika Diskrit', 1, 1, 3, 0, 3, 'TEORI', 1);

-- Insert Curriculums (5 records)
INSERT INTO `curriculums` (`kode_kurikulum`, `nama_kurikulum`, `id_program_studi`, `id_jenjang_pendidikan`, `jumlah_sks_lulus`, `jumlah_sks_wajib`, `jumlah_sks_pilihan`, `id_semester_berlaku`, `is_active`) VALUES
('IF-2024', 'Kurikulum Informatika 2024', 1, 1, 144, 120, 24, '20241', 1),
('SI-2024', 'Kurikulum Sistem Informasi 2024', 2, 1, 144, 120, 24, '20241', 1),
('TI-2024', 'Kurikulum Teknik Industri 2024', 3, 1, 144, 120, 24, '20241', 1),
('TE-2024', 'Kurikulum Teknik Elektro 2024', 4, 1, 144, 120, 24, '20241', 1),
('TM-2024', 'Kurikulum Teknik Mesin 2024', 5, 1, 144, 120, 24, '20241', 1);

-- Insert Buildings (5 records)
INSERT INTO `buildings` (`kode_building`, `nama_building`, `jumlah_lantai`) VALUES
('GD-A', 'Gedung A (Rektorat)', 4),
('GD-B', 'Gedung B (Informatika)', 3),
('GD-C', 'Gedung C (Teknik)', 3),
('GD-D', 'Gedung D (Lab Komputer)', 2),
('GD-E', 'Gedung E (Perpustakaan)', 5);

-- Insert Rooms (5 records)
INSERT INTO `rooms` (`kode_room`, `nama_room`, `id_building`, `kapasitas`) VALUES
('A101', 'Ruang Kelas A.1.01', 1, 40),
('B201', 'Lab Komputer B.2.01', 2, 35),
('C301', 'Ruang Kelas C.3.01', 3, 45),
('D101', 'Lab Hardware D.1.01', 4, 30),
('E201', 'Ruang Baca E.2.01', 5, 100);

-- ============================================================================
-- SERVICE 5: ENROLLMENT - KRS & NILAI
-- ============================================================================
USE simak_enrollment;

-- Temporarily disable triggers that validate dates
DROP TRIGGER IF EXISTS `trg_validate_enrollment_period`;

-- Insert KRS Periods (5 records)
INSERT INTO `krs_periods` (`id_semester`, `tanggal_mulai_krs`, `tanggal_selesai_krs`, `is_active`) VALUES
('20241', '2024-07-15', '2024-08-15', 1),
('20242', '2025-01-15', '2025-02-15', 0),
('20231', '2023-07-15', '2023-08-15', 0),
('20232', '2024-01-15', '2024-02-15', 0),
('20221', '2022-07-15', '2022-08-15', 0);

-- Insert Enrollments (5 records)
-- Note: Requires id_student_registration, id_course, etc
-- semester_ke = which semester student is currently in (1-8)
INSERT INTO `enrollments` (`id_student_registration`, `id_class_room`, `id_semester`, `id_kurikulum`, `id_course`, `id_program_studi`, `semester_ke`, `sks`, `tanggal_krs`, `status_enrollment`) VALUES
(1, 1, '20241', 1, 1, 1, 1, 3, '2024-08-01', 'APPROVED'),
(1, 2, '20241', 1, 2, 1, 1, 3, '2024-08-01', 'APPROVED'),
(2, 1, '20241', 1, 1, 1, 1, 3, '2024-08-01', 'APPROVED'),
(2, 3, '20241', 1, 3, 1, 1, 3, '2024-08-01', 'APPROVED'),
(3, 4, '20241', 2, 4, 2, 1, 3, '2024-08-01', 'APPROVED');

-- Insert Grades (5 records)
INSERT INTO `grades` (`id_enrollment`, `id_student_registration`, `id_class_room`, `nilai_tugas`, `nilai_quiz`, `nilai_uts`, `nilai_uas`, `nilai_praktikum`, `nilai_angka`, `nilai_huruf`, `nilai_indeks`, `status_nilai`) VALUES
(1, 1, 1, 85.00, 80.00, 75.00, 88.00, 90.00, 84.50, 'A', 4.00, 'APPROVED'),
(2, 1, 2, 78.00, 75.00, 80.00, 82.00, 85.00, 80.25, 'AB', 3.50, 'APPROVED'),
(3, 2, 1, 82.00, 78.00, 76.00, 85.00, 88.00, 81.50, 'AB', 3.50, 'APPROVED'),
(4, 2, 3, 70.00, 72.00, 75.00, 78.00, 80.00, 75.50, 'B', 3.00, 'APPROVED'),
(5, 3, 4, 88.00, 85.00, 90.00, 92.00, 95.00, 89.75, 'A', 4.00, 'APPROVED');

-- Recreate the enrollment period validation trigger
DELIMITER $$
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
-- SERVICE 6: MBKM
-- ============================================================================
USE simak_mbkm;

-- Temporarily disable triggers that validate dates
DROP TRIGGER IF EXISTS `trg_validate_mbkm_period`;

-- Insert MBKM Periods (5 records)
INSERT INTO `mbkm_periods` (`id_semester`, `nama_periode`, `tanggal_buka_pendaftaran`, `tanggal_tutup_pendaftaran`, `is_active`) VALUES
('20241', 'Periode MBKM Semester Ganjil 2024/2025', '2024-07-01', '2024-07-31', 1),
('20242', 'Periode MBKM Semester Genap 2024/2025', '2025-01-01', '2025-01-31', 0),
('20231', 'Periode MBKM Semester Ganjil 2023/2024', '2023-07-01', '2023-07-31', 0),
('20232', 'Periode MBKM Semester Genap 2023/2024', '2024-01-01', '2024-01-31', 0),
('20221', 'Periode MBKM Semester Ganjil 2022/2023', '2022-07-01', '2022-07-31', 0);

-- Insert MBKM Partners (5 records)
-- jenis_partner: PERUSAHAAN, INSTANSI, UNIVERSITAS, STARTUP, LEMBAGA_RISET, NGO, LAINNYA
INSERT INTO `ref_mbkm_partners` (`nama_partner`, `jenis_partner`, `alamat`, `kota`, `telepon`, `email`, `nomor_mou`, `tanggal_mou`, `tanggal_berakhir_mou`, `is_active`) VALUES
('PT. Teknologi Indonesia', 'PERUSAHAAN', 'Jl. Sudirman No. 123', 'Jakarta Selatan', '0211234567', 'info@tekindo.co.id', 'MOU/001/2024', '2024-01-01', '2026-12-31', 1),
('Dinas Pendidikan Kota Bandung', 'INSTANSI', 'Jl. Asia Afrika No. 45', 'Bandung', '0221234567', 'disdik@bandung.go.id', 'MOU/002/2024', '2024-01-15', '2026-12-31', 1),
('Yayasan Pendidikan Nusantara', 'NGO', 'Jl. Pemuda No. 67', 'Surabaya', '0311234567', 'info@ypn.or.id', 'MOU/003/2024', '2024-02-01', '2026-12-31', 1),
('PT. Digital Solusi', 'PERUSAHAAN', 'Jl. Malioboro No. 89', 'Yogyakarta', '0271234567', 'partnership@digitalsolusi.com', 'MOU/004/2024', '2024-03-01', '2026-12-31', 1),
('Startup Hub Indonesia', 'STARTUP', 'Jl. Pahlawan No. 12', 'Semarang', '0241234567', 'hello@startuphub.id', 'MOU/005/2024', '2024-04-01', '2026-12-31', 1);

-- Insert MBKM Student Registrations (5 records)
-- id_mbkm_period: references mbkm_periods (1=20241, 2=20242, etc)
INSERT INTO `mbkm_student_registrations` (`id_student_registration`, `id_program_studi`, `id_semester`, `id_mbkm_period`, `status_registration`) VALUES
(1, 1, '20241', 1, 'APPROVED'),
(2, 1, '20241', 1, 'APPROVED'),
(3, 2, '20241', 1, 'APPROVED'),
(4, 2, '20241', 1, 'PENDING'),
(5, 3, '20241', 1, 'APPROVED');

-- Insert MBKM Activities (5 records)
INSERT INTO `mbkm_activities` (`id_mbkm_registration`, `id_mbkm_category`, `id_partner`, `id_semester`, `judul_aktivitas`, `deskripsi_aktivitas`, `tanggal_mulai`, `tanggal_selesai`, `durasi_minggu`, `total_sks`, `status_activity`) VALUES
(1, 1, 1, '20241', 'Magang Frontend Developer', 'Magang di divisi IT sebagai frontend developer', '2024-08-15', '2024-12-15', 16, 20, 'ONGOING'),
(2, 2, 2, '20241', 'Studi Independen Data Science', 'Studi independen bidang data science dan AI', '2024-08-20', '2024-12-20', 16, 20, 'ONGOING'),
(3, 3, NULL, '20241', 'Kampus Mengajar Angkatan 5', 'Mengajar di SD Negeri 1 Bandung', '2024-09-01', '2024-12-31', 16, 20, 'ONGOING'),
(4, 6, 3, '20241', 'Riset AI untuk Pendidikan', 'Riset penerapan AI dalam pendidikan', '2024-08-25', '2024-12-25', 16, 20, 'ONGOING'),
(5, 5, 5, '20241', 'Program Wirausaha Digital', 'Membangun startup di bidang edtech', '2024-09-01', '2025-01-01', 17, 20, 'ONGOING');

-- Recreate the MBKM period validation trigger
DELIMITER $$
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
DELIMITER ;

-- ============================================================================
-- SERVICE 7: LMS - LEARNING MANAGEMENT SYSTEM
-- ============================================================================
USE simak_lms;

-- Insert RPS Documents (5 records)
INSERT INTO `rps_documents` (`id_course`, `id_semester`, `id_dosen_pengampu`, `cpl_prodi`, `cp_mk`, `deskripsi_mk`, `pustaka_utama`, `pustaka_pendukung`, `status_approval`) VALUES
(1, '20241', 1, 'Mampu menganalisis dan merancang algoritma', 'Mahasiswa mampu membuat program menggunakan bahasa pemrograman', 'Mata kuliah ini membahas dasar-dasar algoritma dan pemrograman', 'Munir, R. (2016). Algoritma dan Pemrograman. Informatika', 'Cormen, T. (2009). Introduction to Algorithms. MIT Press', 'APPROVED'),
(2, '20241', 2, 'Mampu merancang struktur data yang efisien', 'Mahasiswa mampu mengimplementasikan struktur data', 'Mata kuliah ini membahas berbagai struktur data', 'Karumanchi, N. (2016). Data Structures and Algorithms. CareerMonk', 'Goodrich, M. (2013). Data Structures and Algorithms. Wiley', 'APPROVED'),
(3, '20241', 1, 'Mampu merancang database yang efektif', 'Mahasiswa mampu membuat dan mengelola database', 'Mata kuliah ini membahas konsep dan praktik basis data', 'Ramakrishnan, R. (2003). Database Management Systems. McGraw-Hill', 'Silberschatz, A. (2010). Database System Concepts. McGraw-Hill', 'APPROVED'),
(4, '20241', 3, 'Mampu mengembangkan aplikasi web', 'Mahasiswa mampu membuat website dinamis', 'Mata kuliah ini membahas pengembangan aplikasi web', 'Nixon, R. (2018). Learning PHP, MySQL & JavaScript. O\'Reilly', 'Duckett, J. (2014). HTML and CSS. Wiley', 'DRAFT'),
(5, '20241', 4, 'Mampu berpikir logis dan matematis', 'Mahasiswa mampu menyelesaikan masalah diskrit', 'Mata kuliah ini membahas matematika diskrit', 'Rosen, K. (2012). Discrete Mathematics. McGraw-Hill', 'Grimaldi, R. (2003). Discrete Mathematics. Pearson', 'DRAFT');

-- Insert Course Materials (5 records)
INSERT INTO `course_materials` (`id_class_room`, `id_dosen`, `pertemuan_ke`, `judul_material`, `deskripsi`, `link_video`, `is_active`, `tanggal_publish`) VALUES
(1, 1, 1, 'Pengenalan Algoritma', 'Materi pertemuan 1 tentang konsep dasar algoritma', 'https://youtube.com/watch?v=example1', 1, '2024-08-15'),
(1, 1, 2, 'Flowchart dan Pseudocode', 'Materi pertemuan 2 tentang cara menggambar algoritma', 'https://youtube.com/watch?v=example2', 1, '2024-08-22'),
(2, 2, 1, 'Pengenalan Struktur Data', 'Materi pertemuan 1 tentang konsep struktur data', 'https://youtube.com/watch?v=example3', 1, '2024-08-16'),
(3, 1, 1, 'Konsep Database', 'Materi pertemuan 1 tentang database management system', 'https://youtube.com/watch?v=example4', 1, '2024-08-17'),
(4, 3, 1, 'HTML Dasar', 'Materi pertemuan 1 tentang HTML', 'https://youtube.com/watch?v=example5', 1, '2024-08-18');

-- Insert Assignments (5 records)
INSERT INTO `assignments` (`id_class_room`, `id_dosen`, `judul_assignment`, `deskripsi`, `file_soal`, `tanggal_buka`, `tanggal_tutup`, `is_active`) VALUES
(1, 1, 'Tugas 1 - Algoritma Sederhana', 'Buat flowchart untuk menghitung luas segitiga', 'tugas1_algo.pdf', '2024-08-20 00:00:00', '2024-08-27 23:59:59', 1),
(1, 1, 'Tugas 2 - Pseudocode', 'Buat pseudocode untuk sorting array', 'tugas2_algo.pdf', '2024-08-27 00:00:00', '2024-09-03 23:59:59', 1),
(2, 2, 'Tugas 1 - Stack dan Queue', 'Implementasi stack dan queue', 'tugas1_sd.pdf', '2024-08-21 00:00:00', '2024-08-28 23:59:59', 1),
(3, 1, 'Tugas 1 - ERD', 'Buat ERD untuk sistem perpustakaan', 'tugas1_db.pdf', '2024-08-22 00:00:00', '2024-08-29 23:59:59', 1),
(4, 3, 'Tugas 1 - HTML Form', 'Buat form pendaftaran dengan HTML', 'tugas1_web.pdf', '2024-08-23 00:00:00', '2024-08-30 23:59:59', 1);

-- Insert Documents (5 records)
-- jenis_dokumen: SK, SURAT, BERITA_ACARA, LAPORAN, PANDUAN, FORMULIR, LAINNYA
-- is_public: 1 = public, 0 = restricted
INSERT INTO `documents` (`judul_dokumen`, `deskripsi`, `jenis_dokumen`, `file_name`, `file_path`, `file_size`, `file_type`, `is_public`, `is_active`) VALUES
('Kalender Akademik 2024/2025', 'Kalender akademik tahun ajaran 2024/2025', 'PANDUAN', 'kalender_akademik_2024.pdf', 'docs/panduan/kalender_akademik_2024.pdf', 2048000, 'application/pdf', 1, 1),
('Panduan KRS Online', 'Panduan pengisian KRS secara online untuk mahasiswa', 'PANDUAN', 'panduan_krs.pdf', 'docs/panduan/panduan_krs.pdf', 1024000, 'application/pdf', 1, 1),
('SK Rektor Nomor 01/2024', 'Surat Keputusan Rektor tentang kalender akademik', 'SK', 'sk_rektor_01_2024.pdf', 'docs/sk/sk_rektor_01_2024.pdf', 512000, 'application/pdf', 0, 1),
('Berita Acara Wisuda 2024', 'Berita acara pelaksanaan wisuda periode I tahun 2024', 'BERITA_ACARA', 'ba_wisuda_2024.pdf', 'docs/ba/ba_wisuda_2024.pdf', 768000, 'application/pdf', 0, 1),
('Laporan Akreditasi Prodi', 'Laporan hasil akreditasi program studi', 'LAPORAN', 'laporan_akreditasi.pdf', 'docs/laporan/laporan_akreditasi.pdf', 3072000, 'application/pdf', 0, 1);

-- ============================================================================
-- SERVICE 8: SUPPORT - TICKETING & LOGGING
-- ============================================================================
USE simak_support;

-- Insert Tickets (5 records)
-- status_ticket: OPEN, IN_PROGRESS, WAITING_RESPONSE, RESOLVED, CLOSED, INVALID
-- priority: LOW, MEDIUM, HIGH, URGENT
INSERT INTO `tickets` (`kode_ticket`, `id_user`, `user_type`, `id_issue_category`, `judul_ticket`, `deskripsi`, `priority`, `status_ticket`) VALUES
('TK202411000001', 1, 'MAHASISWA', 1, 'Tidak bisa login ke SIMAK', 'Saya tidak bisa login ke sistem SIMAK sejak kemarin', 'HIGH', 'OPEN'),
('TK202411000002', 2, 'MAHASISWA', 1, 'Error saat mengisi KRS', 'Muncul error "Server timeout" saat submit KRS', 'URGENT', 'IN_PROGRESS'),
('TK202411000003', 3, 'MAHASISWA', 2, 'Pertanyaan jadwal UTS', 'Kapan jadwal UTS semester ini?', 'LOW', 'RESOLVED'),
('TK202411000004', 1, 'DOSEN', 3, 'Tidak bisa input nilai', 'Sistem tidak menyimpan nilai yang saya input', 'MEDIUM', 'OPEN'),
('TK202411000005', 2, 'DOSEN', 1, 'Website lambat', 'Website SIMAK sangat lambat sejak pagi ini', 'HIGH', 'IN_PROGRESS');

-- Insert Banners (5 records)
INSERT INTO `banners` (`judul`, `deskripsi`, `image_path`, `link_url`, `target_audience`, `tanggal_mulai`, `tanggal_selesai`, `is_active`) VALUES
('Selamat Datang Mahasiswa Baru 2024', 'Selamat bergabung di keluarga besar kampus kita', 'banners/welcome_2024.jpg', '/pendaftaran', 'MAHASISWA', '2024-08-01', '2024-08-31', 1),
('Pembukaan KRS Semester Ganjil', 'KRS dibuka tanggal 15-31 Agustus 2024', 'banners/krs_2024.jpg', '/krs', 'MAHASISWA', '2024-08-10', '2024-08-31', 1),
('Pelatihan Dosen Digital Learning', 'Workshop penggunaan LMS untuk dosen', 'banners/workshop_lms.jpg', '/workshop', 'DOSEN', '2024-09-01', '2024-09-15', 1),
('Info Beasiswa 2024', 'Pendaftaran beasiswa tersedia hingga 30 September', 'banners/beasiswa_2024.jpg', '/beasiswa', 'MAHASISWA', '2024-09-01', '2024-09-30', 1),
('Maintenance Sistem', 'Sistem akan maintenance pada 20-21 November', 'banners/maintenance.jpg', NULL, 'ALL', '2024-11-18', '2024-11-21', 1);

-- Insert API Keys (5 records)
-- rate_limit: requests per minute (default 100)
INSERT INTO `api_keys` (`app_name`, `api_key`, `api_secret`, `username`, `role`, `allowed_endpoints`, `rate_limit`, `is_active`) VALUES
('Mobile App Android', 'key_android_2024', 'secret_android_xyz123', 'mobile_android', 'MOBILE', '/api/students,/api/courses,/api/grades', 60, 1),
('Mobile App iOS', 'key_ios_2024', 'secret_ios_abc456', 'mobile_ios', 'MOBILE', '/api/students,/api/courses,/api/grades', 60, 1),
('Portal Mahasiswa', 'key_portal_2024', 'secret_portal_def789', 'portal_web', 'WEB', '/api/*', 100, 1),
('Integration LMS', 'key_lms_2024', 'secret_lms_ghi012', 'integration_lms', 'INTEGRATION', '/api/lms/*,/api/courses/*', 120, 1),
('Data Analytics', 'key_analytics_2024', 'secret_analytics_jkl345', 'analytics_service', 'INTERNAL', '/api/*', 200, 1);

-- Insert System Logs (5 records)
-- log_level: DEBUG, INFO, WARNING, ERROR, CRITICAL
INSERT INTO `system_logs` (`log_level`, `log_category`, `log_action`, `log_message`, `user_id`, `ip_address`, `browser`) VALUES
('INFO', 'AUTH', 'login', 'User login successful', 1, '192.168.1.100', 'Chrome 119.0'),
('WARNING', 'ENROLLMENT', 'krs_submit', 'KRS submit timeout - retrying', 2, '192.168.1.101', 'Firefox 120.0'),
('ERROR', 'DATABASE', 'connection_error', 'Connection pool exhausted', NULL, '192.168.1.1', 'System'),
('INFO', 'ACADEMIC', 'grade_submit', 'Grade submitted successfully', 3, '192.168.1.102', 'Safari 17.0'),
('CRITICAL', 'SYSTEM', 'disk_space', 'Disk space critically low', NULL, '192.168.1.1', 'System');

-- ============================================================================
-- SUMMARY
-- ============================================================================
SELECT 'Sample data inserted successfully!' as Status,
       '5 records per main table in each service' as Note;

-- Verify counts
SELECT 'HRM Service' as Service, 
       (SELECT COUNT(*) FROM simak_hrm.dosen) as Dosen,
       (SELECT COUNT(*) FROM simak_hrm.staff) as Staff;

SELECT 'Student Service' as Service,
       (SELECT COUNT(*) FROM simak_student.students) as Students,
       (SELECT COUNT(*) FROM simak_student.student_registrations) as Registrations;

SELECT 'Academic Service' as Service,
       (SELECT COUNT(*) FROM simak_academic.study_programs) as Programs,
       (SELECT COUNT(*) FROM simak_academic.courses) as Courses;

SELECT 'Enrollment Service' as Service,
       (SELECT COUNT(*) FROM simak_enrollment.enrollments) as KRS,
       (SELECT COUNT(*) FROM simak_enrollment.grades) as Grades;

SELECT 'MBKM Service' as Service,
       (SELECT COUNT(*) FROM simak_mbkm.mbkm_activities) as Activities;

SELECT 'LMS Service' as Service,
       (SELECT COUNT(*) FROM simak_lms.rps_documents) as RPS,
       (SELECT COUNT(*) FROM simak_lms.course_materials) as Materials;

SELECT 'Support Service' as Service,
       (SELECT COUNT(*) FROM simak_support.tickets) as Tickets,
       (SELECT COUNT(*) FROM simak_support.banners) as Banners;
