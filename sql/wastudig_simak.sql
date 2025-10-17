-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 03, 2025 at 09:27 PM
-- Server version: 10.11.14-MariaDB-cll-lve
-- PHP Version: 8.4.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `wastudig_simak`
--

-- --------------------------------------------------------

--
-- Table structure for table `agama`
--

CREATE TABLE `agama` (
  `id_agama` int(16) NOT NULL,
  `nm_agama` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ajar_dosen`
--

CREATE TABLE `ajar_dosen` (
  `id_ajar` int(11) NOT NULL,
  `id_reg_ptk` int(11) NOT NULL,
  `id_subst` int(11) NOT NULL,
  `id_kls` int(11) NOT NULL,
  `sks_subst_tot` tinyint(5) NOT NULL,
  `sks_tm_subst` tinyint(5) NOT NULL,
  `sks_prak_subst` tinyint(5) NOT NULL,
  `sks_prak_lap_subst` tinyint(5) NOT NULL,
  `sks_sim_subst` tinyint(5) NOT NULL,
  `jml_tm_renc` tinyint(2) NOT NULL,
  `jml_tm_real` tinyint(2) NOT NULL,
  `id_jns_eval` int(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `api_key`
--

CREATE TABLE `api_key` (
  `id` int(11) NOT NULL,
  `username` varchar(256) NOT NULL,
  `role` varchar(128) NOT NULL,
  `token` varchar(256) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `bentuk_pendidikan`
--

CREATE TABLE `bentuk_pendidikan` (
  `id_bp` int(16) NOT NULL,
  `nm_bp` varchar(50) NOT NULL,
  `a_jenj_paud` tinyint(1) NOT NULL,
  `a_jenj_tk` tinyint(1) NOT NULL,
  `a_jenj_sd` tinyint(1) NOT NULL,
  `a_jenj_smp` tinyint(1) NOT NULL,
  `a_jenj_sma` tinyint(1) NOT NULL,
  `a_jenj_tinggi` tinyint(1) NOT NULL,
  `dir_bina` varchar(40) NOT NULL,
  `a_aktif` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `daya_tampung`
--

CREATE TABLE `daya_tampung` (
  `id_smt` char(5) NOT NULL,
  `id_sms` int(11) NOT NULL,
  `target_mhs_baru` tinyint(6) NOT NULL,
  `calon_ikut_seleksi` tinyint(6) NOT NULL,
  `calon_lulus_seleksi` tinyint(6) NOT NULL,
  `daftar_sbg_mhs` tinyint(6) NOT NULL,
  `pst_undur_diri` tinyint(5) NOT NULL,
  `tgl_awal_kul` date NOT NULL,
  `tgl_akhir_kul` date NOT NULL,
  `jml_mgu_kul` tinyint(2) NOT NULL,
  `metode_kul` char(1) NOT NULL,
  `metode_kul_eks` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dosen`
--

CREATE TABLE `dosen` (
  `id_ptk` int(11) NOT NULL,
  `id_ikatan_kerja` char(1) DEFAULT NULL,
  `nm_ptk` varchar(50) DEFAULT NULL,
  `gelar` varchar(50) DEFAULT NULL COMMENT 'tambahan kolom gelar dosen',
  `nidn` varchar(25) DEFAULT NULL,
  `nip` varchar(18) DEFAULT NULL,
  `jk` char(1) DEFAULT NULL,
  `tmpt_lahir` varchar(20) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `nik` char(16) DEFAULT NULL,
  `niy_nigk` varchar(30) DEFAULT NULL,
  `nuptk` char(16) DEFAULT NULL,
  `id_stat_pegawai` int(16) DEFAULT NULL,
  `id_jns_ptk` tinyint(2) DEFAULT NULL,
  `id_bid_pengawas` int(32) DEFAULT NULL,
  `id_agama` int(11) DEFAULT NULL,
  `jln` varchar(80) DEFAULT NULL,
  `rt` tinyint(2) DEFAULT NULL,
  `rw` tinyint(2) DEFAULT NULL,
  `nm_dsn` varchar(40) DEFAULT NULL,
  `ds_kel` varchar(40) DEFAULT NULL,
  `id_wil` char(10) DEFAULT NULL,
  `kode_pos` char(5) DEFAULT NULL,
  `no_tel_rmh` varchar(20) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `email_institusi` varchar(50) NOT NULL,
  `id_sp` int(11) DEFAULT NULL,
  `id_stat_aktif` tinyint(2) DEFAULT NULL,
  `sk_cpns` varchar(40) DEFAULT NULL,
  `tgl_sk_cpns` date DEFAULT NULL,
  `sk_angkat` varchar(40) DEFAULT NULL,
  `tmt_sk_angkat` date DEFAULT NULL,
  `id_lemb_angkat` tinyint(2) DEFAULT NULL,
  `id_pangkat_gol` tinyint(2) DEFAULT NULL,
  `id_keahlian_lab` int(11) DEFAULT NULL,
  `id_sumber_gaji` tinyint(2) DEFAULT NULL,
  `nm_ibu_kandung` varchar(50) DEFAULT NULL,
  `stat_kawin` tinyint(1) DEFAULT NULL,
  `nm_suami_istri` varchar(50) DEFAULT NULL,
  `nip_suami_istri` char(18) DEFAULT NULL,
  `id_pekerjaan_suami_istri` int(32) DEFAULT NULL,
  `tmt_pns` date DEFAULT NULL,
  `a_lisensi_kepsek` tinyint(1) DEFAULT NULL,
  `jml_sekolah_binaan` int(16) DEFAULT NULL,
  `a_diklat_awas` tinyint(1) DEFAULT NULL,
  `akta_ijin_ajar` char(1) DEFAULT NULL,
  `nira` char(30) DEFAULT NULL,
  `stat_data` int(32) DEFAULT NULL,
  `mampu_handle_kk` int(32) DEFAULT NULL,
  `a_braille` tinyint(1) DEFAULT NULL,
  `a_bhs_isyarat` tinyint(1) DEFAULT NULL,
  `npwp` char(15) DEFAULT NULL,
  `kewarganegaraan` char(2) DEFAULT NULL,
  `password` char(32) DEFAULT NULL,
  `id_level` tinyint(4) DEFAULT 3,
  `id_jabatan_struktural` int(11) NOT NULL,
  `password_wkwk` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dosen_pt`
--

CREATE TABLE `dosen_pt` (
  `id_reg_ptk` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `id_sp` int(11) NOT NULL,
  `id_thn_ajaran` varchar(5) NOT NULL,
  `id_sms` int(11) NOT NULL,
  `no_srt_tgs` varchar(20) NOT NULL,
  `tgl_srt_tgs` date NOT NULL,
  `tmt_srt_tgs` date NOT NULL,
  `a_sp_homebase` tinyint(1) NOT NULL,
  `a_aktif_bln_1` tinyint(1) NOT NULL,
  `a_aktif_bln_2` tinyint(1) NOT NULL,
  `a_aktif_bln_3` tinyint(1) NOT NULL,
  `a_aktif_bln_4` tinyint(1) NOT NULL,
  `a_aktif_bln_5` tinyint(1) NOT NULL,
  `a_aktif_bln_6` tinyint(1) NOT NULL,
  `a_aktif_bln_7` tinyint(1) NOT NULL,
  `a_aktif_bln_8` tinyint(1) NOT NULL,
  `a_aktif_bln_9` tinyint(1) NOT NULL,
  `a_aktif_bln_10` tinyint(1) NOT NULL,
  `a_aktif_bln_11` tinyint(1) NOT NULL,
  `a_aktif_bln_12` tinyint(1) NOT NULL,
  `id_jns_keluar` char(1) NOT NULL,
  `tgl_ptk_keluar` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ikatan_kerja_dosen`
--

CREATE TABLE `ikatan_kerja_dosen` (
  `id_ikatan_kerja` char(1) NOT NULL,
  `nm_ikatan_kerja` varchar(50) NOT NULL,
  `ket_ikatan_kerja` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jabfung`
--

CREATE TABLE `jabfung` (
  `id_jabfung` tinyint(2) NOT NULL,
  `nm_jabfung` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_evaluasi`
--

CREATE TABLE `jenis_evaluasi` (
  `id_jns_eval` int(16) NOT NULL,
  `nm_jns_eval` varchar(25) NOT NULL,
  `ket_jns_eval` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_keluar`
--

CREATE TABLE `jenis_keluar` (
  `id_jns_keluar` char(1) NOT NULL,
  `ket_jns_keluar` varchar(40) NOT NULL,
  `a_pd` tinyint(1) NOT NULL,
  `a_ptk` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_pendaftaran`
--

CREATE TABLE `jenis_pendaftaran` (
  `id_jns_daftar` tinyint(1) NOT NULL,
  `nm_jns_daftar` varchar(20) NOT NULL,
  `u_daftar_sekolah` tinyint(1) NOT NULL,
  `u_daftar_rombel` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_sert`
--

CREATE TABLE `jenis_sert` (
  `id_jns_sert` tinyint(3) NOT NULL,
  `id_kk` int(32) NOT NULL,
  `nm_jns_sert` varchar(30) NOT NULL,
  `u_prof_guru` tinyint(1) NOT NULL,
  `u_kepsek` tinyint(1) NOT NULL,
  `u_laboran` tinyint(1) NOT NULL,
  `u_prof_dosen` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_sms`
--

CREATE TABLE `jenis_sms` (
  `id_jns_sms` tinyint(2) NOT NULL,
  `nm_jns_sms` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenis_subst`
--

CREATE TABLE `jenis_subst` (
  `id_jns_subst` char(5) NOT NULL,
  `nm_jns_subst` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jenjang_pendidikan`
--

CREATE TABLE `jenjang_pendidikan` (
  `id_jenj_didik` tinyint(2) NOT NULL,
  `nm_jenj_didik` varchar(25) NOT NULL,
  `u_jenj_lemb` tinyint(1) NOT NULL,
  `u_jenj_org` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jurusan`
--

CREATE TABLE `jurusan` (
  `id_jur` char(10) NOT NULL,
  `alias` varchar(4) NOT NULL,
  `nm_jur` varchar(60) NOT NULL,
  `nm_intl_jur` varchar(60) NOT NULL,
  `u_sma` tinyint(1) NOT NULL,
  `u_smk` tinyint(1) NOT NULL,
  `u_pt` tinyint(1) NOT NULL,
  `u_slb` tinyint(1) NOT NULL,
  `id_jenj_didik` tinyint(2) NOT NULL,
  `id_induk_jurusan` char(10) NOT NULL,
  `id_kel_bidang` varchar(20) NOT NULL,
  `id_kaprodi` int(4) NOT NULL COMMENT 'kolom tambahan (relasi dgn tabel dosen)',
  `id_sekprodi` int(4) NOT NULL COMMENT 'kolom tambahan (relasi dgn tabel dosen)',
  `id_level` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kelas_kuliah`
--

CREATE TABLE `kelas_kuliah` (
  `id_kls` int(11) NOT NULL,
  `id_sms` int(11) NOT NULL,
  `id_smt` char(5) NOT NULL,
  `id_mk` int(11) NOT NULL,
  `nm_kls` varchar(5) NOT NULL,
  `sks_mk` tinyint(2) NOT NULL,
  `sks_tm` tinyint(2) NOT NULL,
  `sks_prak` tinyint(2) NOT NULL,
  `sks_prak_lap` tinyint(2) NOT NULL,
  `sks_sim` tinyint(2) NOT NULL,
  `bahasan_case` varchar(200) NOT NULL,
  `tgl_mulai_koas` date NOT NULL,
  `tgl_selesai_koas` date NOT NULL,
  `id_mou` int(11) NOT NULL,
  `a_selenggara_pditt` tinyint(1) NOT NULL,
  `kuota_pditt` tinyint(4) NOT NULL,
  `a_pengguna_pditt` tinyint(1) NOT NULL,
  `id_kls_pditt` int(11) NOT NULL,
  `kategori` tinyint(4) NOT NULL DEFAULT 0 COMMENT 'identitas mbkm, 0 => umum 1 => mbkm'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kelas_kuliah_note`
--

CREATE TABLE `kelas_kuliah_note` (
  `id` int(11) NOT NULL,
  `id_kls` int(11) NOT NULL,
  `note` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `krs_new`
--

CREATE TABLE `krs_new` (
  `id_krs` int(11) NOT NULL,
  `id_mk` int(11) NOT NULL,
  `id_jurusan` varchar(6) NOT NULL,
  `id_kurikulum` varchar(5) NOT NULL,
  `nipd` varchar(15) NOT NULL,
  `id_tahun_ajaran` int(5) NOT NULL,
  `kode_kelas` varchar(5) NOT NULL,
  `smtr` int(1) NOT NULL,
  `sks` int(1) NOT NULL,
  `id_dosen` varchar(11) NOT NULL,
  `no_validasi` varchar(30) NOT NULL,
  `tanggal_validasi` date NOT NULL,
  `tanggal_krs` date NOT NULL,
  `a_absen` tinyint(1) NOT NULL DEFAULT 0,
  `id_kls` int(11) NOT NULL,
  `is_delete` int(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `krs_new_note`
--

CREATE TABLE `krs_new_note` (
  `id_krs_new_note` int(11) NOT NULL,
  `id_reg_pd` int(11) NOT NULL,
  `id_tahun_ajaran` varchar(5) NOT NULL,
  `catatan_dw` text NOT NULL,
  `catatan_mhs` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `kuliah_mahasiswa`
--

CREATE TABLE `kuliah_mahasiswa` (
  `id_smt` char(5) NOT NULL,
  `id_reg_pd` int(11) UNSIGNED NOT NULL COMMENT 'relasi mhs pt',
  `ips` double UNSIGNED NOT NULL,
  `sks_smt` tinyint(3) UNSIGNED NOT NULL COMMENT 'jumlah sks per semester',
  `ipk` double UNSIGNED NOT NULL,
  `sks_total` tinyint(3) UNSIGNED NOT NULL COMMENT 'jumlah seluruh sks',
  `id_stat_mhs` char(1) NOT NULL,
  `bobot_smt` smallint(3) UNSIGNED NOT NULL COMMENT 'jumlah bobot per semester',
  `bobot_total` smallint(3) UNSIGNED NOT NULL COMMENT 'jumlah seluruh bobot'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `kurikulum`
--

CREATE TABLE `kurikulum` (
  `id_kurikulum` int(11) NOT NULL,
  `nm_kurikulum` varchar(30) NOT NULL,
  `jml_sem_normal` tinyint(2) NOT NULL,
  `jml_sks_lulus` tinyint(3) NOT NULL,
  `jml_sks_wajib` tinyint(3) NOT NULL,
  `jml_sks_pilihan` tinyint(3) NOT NULL,
  `id_sms` int(11) NOT NULL,
  `id_jenj_didik` tinyint(2) NOT NULL,
  `id_smt_berlaku` char(5) NOT NULL,
  `aktif` int(1) NOT NULL COMMENT 'Kolom Tambahan | 1= aktif, 0= tidak aktif'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lembaga_pengangkat`
--

CREATE TABLE `lembaga_pengangkat` (
  `id_lemb_angkat` tinyint(2) NOT NULL,
  `nm_lemb_angkat` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `level_wilayah`
--

CREATE TABLE `level_wilayah` (
  `id_level_wil` int(16) NOT NULL,
  `nm_level_wilayah` varchar(15) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_pd` int(11) NOT NULL,
  `nm_pd` varchar(50) NOT NULL,
  `jk` char(4) DEFAULT 'L',
  `nisn` char(10) NOT NULL,
  `nik` char(16) NOT NULL,
  `tmpt_lahir` varchar(20) DEFAULT NULL,
  `tgl_lahir` date NOT NULL,
  `id_agama` int(16) DEFAULT NULL COMMENT 'join table masterdata_agama',
  `id_kk` int(32) DEFAULT NULL,
  `id_sp` int(11) DEFAULT NULL,
  `jln` varchar(80) DEFAULT NULL,
  `rt` tinyint(2) DEFAULT NULL,
  `rw` tinyint(2) DEFAULT NULL,
  `nm_dsn` varchar(40) DEFAULT NULL,
  `ds_kel` varchar(40) DEFAULT NULL,
  `id_wil_feeder` varchar(20) DEFAULT NULL COMMENT 'join table masterdata_wilayah',
  `id_kabupaten` int(11) DEFAULT NULL,
  `id_provinsi` int(11) DEFAULT NULL,
  `id_wil` char(8) DEFAULT NULL,
  `kode_pos` char(5) DEFAULT NULL,
  `id_jns_tinggal` tinyint(2) DEFAULT NULL COMMENT 'join table masterdata_jenis_tinggal',
  `id_alat_transport` tinyint(2) DEFAULT NULL COMMENT 'join table masterdata_alat_transportasi',
  `telepon_rumah` varchar(20) DEFAULT NULL,
  `telepon_seluler` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `id_kebutuhan_khusus_mahasiswa` int(11) NOT NULL COMMENT 'join table masterdata_kebutuhan_khusus',
  `a_terima_kps` tinyint(1) DEFAULT NULL,
  `no_kps` varchar(40) DEFAULT NULL,
  `stat_pd` char(1) DEFAULT NULL,
  `nm_ayah` varchar(50) DEFAULT NULL,
  `tgl_lahir_ayah` date DEFAULT NULL,
  `id_jenjang_pendidikan_ayah` tinyint(2) DEFAULT NULL COMMENT 'join table masterdata_jenjang_pendidikan',
  `id_pekerjaan_ayah` int(32) DEFAULT NULL COMMENT 'join table masterdata_pekerjaan',
  `id_penghasilan_ayah` int(32) DEFAULT NULL COMMENT 'join table masterdata_penghasilan',
  `id_kebutuhan_khusus_ayah` int(32) DEFAULT NULL COMMENT 'join table masterdata_kebutuhan_khusus',
  `nm_ibu_kandung` varchar(50) DEFAULT NULL,
  `tgl_lahir_ibu` date DEFAULT NULL,
  `id_jenjang_pendidikan_ibu` tinyint(2) DEFAULT NULL COMMENT 'join table masterdata_jenjang_pendidikan',
  `id_penghasilan_ibu` int(32) DEFAULT NULL COMMENT 'join table masterdata_penghasilan',
  `id_pekerjaan_ibu` int(32) DEFAULT NULL COMMENT 'join table masterdata_pekerjaan',
  `id_kebutuhan_khusus_ibu` int(32) DEFAULT NULL COMMENT 'join table masterdata_kebutuhan_khusus',
  `nm_wali` varchar(30) DEFAULT NULL,
  `tgl_lahir_wali` date DEFAULT NULL,
  `id_jenjang_pendidikan_wali` tinyint(2) DEFAULT NULL,
  `id_pekerjaan_wali` int(32) DEFAULT NULL,
  `id_penghasilan_wali` int(32) DEFAULT NULL,
  `kewarganegaraan` char(2) DEFAULT NULL,
  `npwp` varchar(25) NOT NULL,
  `kecamatan` varchar(50) NOT NULL,
  `kabupaten` varchar(50) NOT NULL,
  `golongandarah` varchar(2) NOT NULL,
  `nik_ayah` varchar(16) NOT NULL,
  `nik_ibu` varchar(16) NOT NULL,
  `tpt_lahir_ayah` varchar(25) NOT NULL,
  `tpt_lahir_ibu` varchar(25) NOT NULL,
  `pekerjaan_ayah` varchar(50) NOT NULL,
  `pekerjaan_ibu` varchar(50) NOT NULL,
  `alamat_ayah` text NOT NULL,
  `alamat_ibu` text NOT NULL,
  `rt_ayah` varchar(3) NOT NULL,
  `rw_ayah` varchar(3) NOT NULL,
  `kode_pos_ayah` varchar(7) NOT NULL,
  `rt_ibu` varchar(3) NOT NULL,
  `rw_ibu` varchar(3) NOT NULL,
  `kode_pos_ibu` varchar(7) NOT NULL,
  `size` varchar(3) NOT NULL COMMENT 'field tambahan untuk ukuran almamater',
  `facebook` varchar(100) NOT NULL,
  `instagram` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa_pmb`
--

CREATE TABLE `mahasiswa_pmb` (
  `id_pd` int(11) NOT NULL,
  `nm_pd` varchar(50) DEFAULT NULL,
  `jk` varchar(1) DEFAULT NULL,
  `nisn` varchar(20) DEFAULT NULL,
  `nik` varchar(16) DEFAULT NULL,
  `tmpt_lahir` varchar(20) DEFAULT NULL,
  `tgl_lahir` date DEFAULT NULL,
  `id_agama` varchar(3) DEFAULT NULL,
  `id_kk` varchar(2) DEFAULT NULL,
  `id_sp` varchar(11) DEFAULT NULL,
  `jln` varchar(80) DEFAULT NULL,
  `rt` varchar(3) DEFAULT NULL,
  `rw` varchar(3) DEFAULT NULL,
  `nm_dsn` varchar(40) DEFAULT NULL,
  `ds_kel` varchar(40) DEFAULT NULL,
  `id_wil_feeder` varchar(11) NOT NULL,
  `id_kabupaten` varchar(11) DEFAULT NULL,
  `id_provinsi` varchar(11) NOT NULL,
  `id_wil` varchar(8) DEFAULT NULL COMMENT 'diisi dulu dengan id_provinsi',
  `kode_pos` varchar(5) DEFAULT NULL,
  `id_jns_tinggal` varchar(2) DEFAULT NULL,
  `id_alat_transport` varchar(2) DEFAULT NULL,
  `telepon_rumah` varchar(20) DEFAULT NULL,
  `telepon_seluler` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `id_kebutuhan_khusus_mahasiswa` int(11) NOT NULL,
  `a_terima_kps` tinyint(1) DEFAULT NULL,
  `no_kps` varchar(40) DEFAULT NULL,
  `stat_pd` char(1) DEFAULT NULL,
  `nm_ayah` varchar(50) DEFAULT NULL,
  `tgl_lahir_ayah` date DEFAULT NULL,
  `id_jenjang_pendidikan_ayah` varchar(2) DEFAULT NULL,
  `id_pekerjaan_ayah` varchar(32) DEFAULT NULL,
  `id_penghasilan_ayah` int(32) DEFAULT NULL,
  `id_kebutuhan_khusus_ayah` varchar(32) DEFAULT NULL,
  `nm_ibu_kandung` varchar(50) DEFAULT NULL,
  `tgl_lahir_ibu` date DEFAULT NULL,
  `id_jenjang_pendidikan_ibu` varchar(2) DEFAULT NULL,
  `id_penghasilan_ibu` int(32) DEFAULT NULL,
  `id_pekerjaan_ibu` varchar(32) DEFAULT NULL,
  `id_kebutuhan_khusus_ibu` varchar(32) DEFAULT NULL,
  `nm_wali` varchar(30) DEFAULT NULL,
  `tgl_lahir_wali` date DEFAULT NULL,
  `id_jenjang_pendidikan_wali` varchar(3) DEFAULT NULL,
  `id_pekerjaan_wali` varchar(32) DEFAULT NULL,
  `id_penghasilan_wali` int(32) DEFAULT NULL,
  `kewarganegaraan` varchar(35) DEFAULT NULL COMMENT 'di rubah dari char(2) menjadi char(35)',
  `npwp` varchar(25) DEFAULT NULL COMMENT 'field_tambahan',
  `kecamatan` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `kabupaten` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `golongandarah` varchar(1) DEFAULT NULL COMMENT 'field tambahan',
  `nik_ayah` varchar(25) DEFAULT NULL COMMENT 'field tambahan',
  `nik_ibu` varchar(25) DEFAULT NULL COMMENT 'field tambahan',
  `tpt_lahir_ayah` varchar(25) DEFAULT NULL COMMENT 'field tambahan',
  `tpt_lahir_ibu` varchar(25) DEFAULT NULL COMMENT 'field tambahan',
  `pekerjaan_ayah` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `pekerjaan_ibu` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `alamat_ayah` text DEFAULT NULL COMMENT 'field tambahan',
  `alamat_ibu` text DEFAULT NULL COMMENT 'field tambahan',
  `rt_ayah` varchar(3) DEFAULT NULL COMMENT 'field tambahan',
  `rw_ayah` varchar(3) DEFAULT NULL COMMENT 'field tambahan',
  `kode_pos_ayah` varchar(7) DEFAULT NULL COMMENT 'field tambahan',
  `rt_ibu` varchar(3) DEFAULT NULL COMMENT 'field tambahan',
  `rw_ibu` varchar(3) DEFAULT NULL COMMENT 'field tambahan',
  `kode_pos_ibu` varchar(7) DEFAULT NULL COMMENT 'field tambahan',
  `size` varchar(3) NOT NULL,
  `facebook` varchar(100) NOT NULL,
  `instagram` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa_pt`
--

CREATE TABLE `mahasiswa_pt` (
  `id_reg_pd` int(11) NOT NULL,
  `id_sms` int(11) DEFAULT NULL COMMENT 'join table public.sms',
  `id_feeder` varchar(255) NOT NULL,
  `id_pd` int(11) NOT NULL COMMENT 'join ke table mahasiswa',
  `id_sp` int(11) DEFAULT NULL,
  `id_jns_daftar` tinyint(1) DEFAULT NULL,
  `nipd` varchar(18) NOT NULL,
  `tgl_masuk_sp` date DEFAULT NULL,
  `id_jns_keluar` char(1) DEFAULT NULL,
  `tgl_keluar` date DEFAULT NULL,
  `ket` varchar(128) DEFAULT NULL,
  `skhun` varchar(20) DEFAULT NULL,
  `a_pernah_paud` tinyint(1) DEFAULT NULL,
  `a_pernah_tk` tinyint(1) DEFAULT NULL,
  `mulai_smt` varchar(5) DEFAULT NULL,
  `sks_diakui` tinyint(3) DEFAULT NULL,
  `judul_kp` varchar(256) DEFAULT NULL COMMENT 'field tambahan untuk singkron ke sistem perpus',
  `jalur_skripsi` tinyint(1) DEFAULT NULL,
  `judul_skripsi` text DEFAULT NULL,
  `bln_awal_bimbingan` date DEFAULT NULL,
  `bln_akhir_bimbingan` date DEFAULT NULL,
  `sk_yudisium` varchar(30) DEFAULT NULL,
  `tgl_sk_yudisium` date DEFAULT NULL,
  `ipk` double DEFAULT NULL,
  `no_seri_ijazah` varchar(40) DEFAULT NULL,
  `pin` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `sert_prof` varchar(40) DEFAULT NULL,
  `a_pindah_mhs_asing` tinyint(1) DEFAULT NULL,
  `nm_pt_asal` varchar(50) DEFAULT NULL,
  `nm_prodi_asal` varchar(50) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `id_level` tinyint(2) DEFAULT NULL,
  `id_ptk` int(11) DEFAULT NULL COMMENT 'field tambahan join ke table dosen untuk identifikasi dosen wali',
  `id_kuriklum_mhs` int(11) DEFAULT NULL COMMENT 'kolom tambahan, join ke table kurikulum',
  `no_transkip_nilai` varchar(50) DEFAULT NULL COMMENT 'kolom tambahan no transkip',
  `id_kelas` varchar(5) DEFAULT NULL COMMENT 'kolom tambahan untuk home base kelas, join ke wastu_kelas',
  `status` tinyint(1) DEFAULT 0 COMMENT '1 Aktif, 2 Mengundurkan Diri, 3 DO, 4 Lulus',
  `pesan` varchar(100) DEFAULT NULL COMMENT 'kolom tambahan',
  `kesan` varchar(100) DEFAULT NULL COMMENT 'kolom tambahan',
  `email_studen` varchar(50) NOT NULL,
  `id_beasiswa` int(11) NOT NULL,
  `kode_pendaftaran` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa_pt_email`
--

CREATE TABLE `mahasiswa_pt_email` (
  `id_reg_pd` int(11) NOT NULL,
  `id_sms` int(11) DEFAULT NULL,
  `id_pd` int(11) NOT NULL,
  `id_pd_onfeeder` varchar(128) NOT NULL,
  `id_sp` int(11) DEFAULT NULL,
  `id_jns_daftar` tinyint(1) DEFAULT NULL,
  `nipd` varchar(18) NOT NULL,
  `tgl_masuk_sp` date DEFAULT NULL,
  `id_jns_keluar` char(1) DEFAULT NULL,
  `tgl_keluar` date DEFAULT NULL,
  `ket` varchar(128) DEFAULT NULL,
  `skhun` varchar(20) DEFAULT NULL,
  `a_pernah_paud` tinyint(1) DEFAULT NULL,
  `a_pernah_tk` tinyint(1) DEFAULT NULL,
  `mulai_smt` varchar(5) DEFAULT NULL,
  `sks_diakui` tinyint(3) DEFAULT NULL,
  `judul_kp` varchar(256) DEFAULT NULL COMMENT 'field tambahan untuk singkron ke sistem perpus',
  `jalur_skripsi` tinyint(1) DEFAULT NULL,
  `judul_skripsi` varchar(500) DEFAULT NULL,
  `bln_awal_bimbingan` date DEFAULT NULL,
  `bln_akhir_bimbingan` date DEFAULT NULL,
  `sk_yudisium` varchar(30) DEFAULT NULL,
  `tgl_sk_yudisium` date DEFAULT NULL,
  `ipk` double DEFAULT NULL,
  `no_seri_ijazah` varchar(40) DEFAULT NULL,
  `pin` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `sert_prof` varchar(40) DEFAULT NULL,
  `a_pindah_mhs_asing` tinyint(1) DEFAULT NULL,
  `nm_pt_asal` varchar(50) DEFAULT NULL,
  `nm_prodi_asal` varchar(50) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `id_level` tinyint(2) DEFAULT NULL,
  `id_ptk` int(11) DEFAULT NULL COMMENT 'field tambahan Nyambungkan ke tabel dosen untuk identifikasi dosen wali',
  `id_kuriklum_mhs` int(11) DEFAULT NULL COMMENT 'kolom tambahan',
  `no_transkip_nilai` varchar(50) DEFAULT NULL COMMENT 'kolom tambahan no transkip',
  `id_kelas` varchar(5) DEFAULT NULL COMMENT 'kolom tambahan untuk home base kelas, join ke wastu_kelas',
  `status` tinyint(1) DEFAULT 0,
  `pesan` varchar(100) DEFAULT NULL COMMENT 'kolom tambahan',
  `kesan` varchar(100) DEFAULT NULL COMMENT 'kolom tambahan',
  `email_studen` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa_pt_pmb`
--

CREATE TABLE `mahasiswa_pt_pmb` (
  `id_reg_pd` int(11) NOT NULL,
  `id_sms` int(11) DEFAULT NULL,
  `id_pd` int(11) DEFAULT NULL,
  `id_sp` int(11) DEFAULT NULL,
  `id_jns_daftar` tinyint(1) DEFAULT NULL,
  `nipd` varchar(18) DEFAULT NULL,
  `tgl_masuk_sp` date DEFAULT NULL,
  `id_jns_keluar` char(1) DEFAULT NULL,
  `tgl_keluar` date DEFAULT NULL,
  `ket` varchar(128) DEFAULT NULL,
  `skhun` varchar(20) DEFAULT NULL,
  `a_pernah_paud` tinyint(1) DEFAULT NULL,
  `a_pernah_tk` tinyint(1) DEFAULT NULL,
  `mulai_smt` varchar(5) DEFAULT NULL,
  `sks_diakui` tinyint(3) DEFAULT NULL,
  `judul_kp` varchar(256) DEFAULT NULL COMMENT 'field tambahan untuk singkron ke sistem perpus',
  `jalur_skripsi` tinyint(1) DEFAULT NULL,
  `judul_skripsi` varchar(250) DEFAULT NULL,
  `bln_awal_bimbingan` date DEFAULT NULL,
  `bln_akhir_bimbingan` date DEFAULT NULL,
  `sk_yudisium` varchar(30) DEFAULT NULL,
  `tgl_sk_yudisium` date DEFAULT NULL,
  `ipk` double DEFAULT NULL,
  `no_seri_ijazah` varchar(40) DEFAULT NULL,
  `pin` varchar(50) DEFAULT NULL COMMENT 'field tambahan',
  `sert_prof` varchar(40) DEFAULT NULL,
  `a_pindah_mhs_asing` tinyint(1) DEFAULT NULL,
  `nm_pt_asal` varchar(50) DEFAULT NULL,
  `nm_prodi_asal` varchar(50) DEFAULT NULL,
  `password` varchar(32) DEFAULT NULL,
  `id_level` tinyint(2) DEFAULT NULL,
  `id_ptk` int(11) DEFAULT NULL COMMENT 'field tambahan Nyambungkan ke tabel dosen untuk identifikasi dosen wali',
  `id_kuriklum_mhs` int(11) DEFAULT NULL COMMENT 'kolom tambahan',
  `no_transkip_nilai` varchar(50) DEFAULT NULL COMMENT 'kolom tambahan no transkip',
  `id_kelas` varchar(5) DEFAULT NULL COMMENT 'kolom tambahan untuk home base kelas, join ke wastu_kelas',
  `status` tinyint(1) NOT NULL DEFAULT 0,
  `pesan` varchar(100) DEFAULT NULL COMMENT 'kolom tambahan',
  `kesan` varchar(100) DEFAULT NULL COMMENT 'kolom tambahan',
  `id_beasiswa` tinyint(4) NOT NULL,
  `kode_pendaftaran` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `mahasiswa_sekolah_asal`
-- (See below for the actual view)
--
CREATE TABLE `mahasiswa_sekolah_asal` (
`nipd` varchar(18)
,`nm_pd` varchar(50)
,`nm_jur` varchar(60)
,`asal_slta` varchar(50)
);

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_agama`
--

CREATE TABLE `masterdata_agama` (
  `id_agama` int(11) NOT NULL,
  `nama_agama` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_alat_transportasi`
--

CREATE TABLE `masterdata_alat_transportasi` (
  `id_alat_transportasi` int(11) NOT NULL,
  `nama_alat_transportasi` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_jenis_tinggal`
--

CREATE TABLE `masterdata_jenis_tinggal` (
  `id_jenis_tinggal` int(11) NOT NULL,
  `nama_jenis_tinggal` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_jenjang_pendidikan`
--

CREATE TABLE `masterdata_jenjang_pendidikan` (
  `id_jenjang_didik` int(11) NOT NULL,
  `nama_jenjang_didik` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_kebutuhan_khusus`
--

CREATE TABLE `masterdata_kebutuhan_khusus` (
  `id_kebutuhan_khusus` int(11) NOT NULL,
  `nama_kebutuhan_khusus` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_negara`
--

CREATE TABLE `masterdata_negara` (
  `id_negara` char(5) NOT NULL,
  `nama_negara` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_pekerjaan`
--

CREATE TABLE `masterdata_pekerjaan` (
  `id_pekerjaan` int(11) NOT NULL,
  `nama_pekerjaan` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_penghasilan`
--

CREATE TABLE `masterdata_penghasilan` (
  `id_penghasilan` int(11) NOT NULL,
  `nama_penghasilan` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `masterdata_wilayah`
--

CREATE TABLE `masterdata_wilayah` (
  `id_wilayah` char(11) NOT NULL,
  `id_negara` char(5) NOT NULL,
  `nama_wilayah` varchar(128) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah`
--

CREATE TABLE `mata_kuliah` (
  `id_mk` int(11) NOT NULL,
  `id_sms` int(11) NOT NULL,
  `id_jenj_didik` tinyint(2) NOT NULL,
  `kode_mk` varchar(20) NOT NULL,
  `nm_mk_eng` varchar(200) DEFAULT NULL COMMENT 'kolom tambahan buat nama matakuliah versi inggris',
  `nm_mk` varchar(200) NOT NULL,
  `jns_mk` char(1) NOT NULL,
  `kel_mk` char(1) NOT NULL,
  `sks_mk` tinyint(2) NOT NULL,
  `sks_tm` tinyint(2) NOT NULL,
  `sks_prak` tinyint(2) NOT NULL,
  `sks_prak_lap` tinyint(2) NOT NULL,
  `sks_sim` tinyint(2) NOT NULL,
  `metode_pelaksanaan_kuliah` varchar(20) NOT NULL,
  `a_sap` tinyint(1) NOT NULL,
  `a_silabus` tinyint(1) NOT NULL,
  `a_bahan_ajar` tinyint(1) NOT NULL,
  `acara_prak` tinyint(1) NOT NULL,
  `a_diktat` tinyint(1) NOT NULL,
  `tgl_mulai_efektif` date NOT NULL,
  `tgl_akhir_efektif` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `mata_kuliah_kurikulum`
--

CREATE TABLE `mata_kuliah_kurikulum` (
  `id_mk_kuri` int(11) NOT NULL COMMENT 'untuk primary key tabel mk_kurikulum',
  `id_kurikulum` int(11) NOT NULL,
  `id_mk` int(11) NOT NULL,
  `smt` tinyint(2) NOT NULL,
  `sks_mk` tinyint(2) NOT NULL,
  `sks_tm` tinyint(2) NOT NULL,
  `sks_prak` tinyint(2) NOT NULL,
  `sks_prak_lap` tinyint(2) NOT NULL,
  `sks_sim` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_kategori`
--

CREATE TABLE `mbkm_kategori` (
  `id_mbkm_categori` int(11) NOT NULL,
  `id_tahun_ajaran` int(11) NOT NULL,
  `id_mitra` int(11) NOT NULL,
  `id_reg_pd` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `kategori` tinyint(4) NOT NULL COMMENT '1=> Magang 2=> Studi Independen ',
  `aktivitas` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_krs`
--

CREATE TABLE `mbkm_krs` (
  `id_mbkm_krs` int(11) NOT NULL,
  `id_mbkm_kategori` int(11) NOT NULL,
  `id_mk` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_mata_kuliah`
--

CREATE TABLE `mbkm_mata_kuliah` (
  `id_mk_mbkm` bigint(20) NOT NULL,
  `id_mk` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_mitra`
--

CREATE TABLE `mbkm_mitra` (
  `id_mitra` int(11) NOT NULL,
  `nama_mitra` varchar(200) NOT NULL,
  `status` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_pembimbing`
--

CREATE TABLE `mbkm_pembimbing` (
  `id_mbkm_pembimbing` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `id_tahun_ajaran` varchar(5) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_regmhs`
--

CREATE TABLE `mbkm_regmhs` (
  `id_regmhs_msib` bigint(20) NOT NULL,
  `id_reg_pd` int(11) NOT NULL,
  `id_jur` tinyint(4) NOT NULL,
  `id_tahun` varchar(5) NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1=> aktif. 0=> tidak_aktif',
  `create_by` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_template`
--

CREATE TABLE `mbkm_template` (
  `id` int(11) NOT NULL,
  `id_smt` varchar(10) NOT NULL,
  `keterangan` varchar(200) NOT NULL,
  `tanggal_buka_krs` datetime NOT NULL,
  `tanggal_tutup_krs` datetime NOT NULL,
  `status` enum('0','1') NOT NULL DEFAULT '1'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mbkm_temporary_mhs`
--

CREATE TABLE `mbkm_temporary_mhs` (
  `id` int(11) NOT NULL,
  `nim` varchar(9) NOT NULL,
  `akademik` varchar(5) NOT NULL,
  `status` enum('0','1','','') NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `negara`
--

CREATE TABLE `negara` (
  `id_negara` char(2) NOT NULL,
  `nm_negara` varchar(45) NOT NULL,
  `a_ln` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pangkat_golongan`
--

CREATE TABLE `pangkat_golongan` (
  `id_pangkat_gol` tinyint(2) NOT NULL,
  `kode_gol` varchar(5) NOT NULL,
  `nm_pangkat` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pekerjaan`
--

CREATE TABLE `pekerjaan` (
  `id_pekerjaan` int(32) NOT NULL,
  `nm_pekerjaan` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `penghasilan`
--

CREATE TABLE `penghasilan` (
  `id_penghasilan` int(32) NOT NULL,
  `nm_penghasilan` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `public.sms`
--

CREATE TABLE `public.sms` (
  `id_sms` int(11) NOT NULL,
  `nm_lemb` varchar(80) NOT NULL,
  `smt_mulai` char(5) NOT NULL,
  `kode_prodi` varchar(10) NOT NULL,
  `id_sp` int(11) NOT NULL,
  `id_jenj_didik` tinyint(2) NOT NULL,
  `id_jns_sms` tinyint(2) NOT NULL,
  `id_pengguna` int(11) NOT NULL,
  `id_fungsi_lab` char(1) NOT NULL,
  `id_kel_usaha` char(8) NOT NULL,
  `id_blob` int(11) NOT NULL,
  `id_wil` char(8) NOT NULL,
  `id_jur` char(10) NOT NULL,
  `id_induk_sms` int(11) NOT NULL,
  `jln` varchar(80) NOT NULL,
  `rt` tinyint(2) NOT NULL,
  `rw` tinyint(2) NOT NULL,
  `nm_dsn` varchar(40) NOT NULL,
  `ds_kel` varchar(40) NOT NULL,
  `kode_pos` char(5) NOT NULL,
  `lintang` tinyint(10) NOT NULL,
  `bujur` tinyint(10) NOT NULL,
  `no_tel` varchar(20) NOT NULL,
  `no_fax` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `website` varchar(100) NOT NULL,
  `singkatan` varchar(50) NOT NULL,
  `tgl_berdiri` date NOT NULL,
  `sk_selenggara` varchar(40) NOT NULL,
  `tgl_sk_selenggara` date NOT NULL,
  `tmt_sk_selenggara` date NOT NULL,
  `tst_sk_selenggara` date NOT NULL,
  `kpst_pd` tinyint(5) NOT NULL,
  `sks_lulus` tinyint(3) NOT NULL,
  `gelar_lulusan` varchar(10) NOT NULL,
  `stat_prodi` char(1) NOT NULL,
  `polesei_nilai` char(1) NOT NULL,
  `luas_lab` tinyint(5) NOT NULL,
  `kapasitas_prak_satu_shift` tinyint(4) NOT NULL,
  `jml_mhs_pengguna` tinyint(6) NOT NULL,
  `jml_jam_penggunaan` tinyint(5) NOT NULL,
  `jml_prodi_pengguna` tinyint(3) NOT NULL,
  `jml_modul_prak_sendiri` tinyint(4) NOT NULL,
  `jml_modul_prak_lain` tinyint(4) NOT NULL,
  `fungsi_selain_prak` char(1) NOT NULL,
  `penggunaan_lab` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regmhs`
--

CREATE TABLE `regmhs` (
  `ID_Reg` bigint(20) NOT NULL,
  `Tahun` varchar(6) NOT NULL,
  `Identitas_ID` varchar(20) DEFAULT NULL,
  `Jurusan_ID` varchar(20) DEFAULT NULL,
  `NIM` varchar(15) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `tgl_reg` date NOT NULL,
  `aktif` int(1) NOT NULL COMMENT '1 = Dispen , 2 = Lunas',
  `keterangan` varchar(128) NOT NULL,
  `aktif_by` int(1) NOT NULL COMMENT '0=system, else=id_user_pengaktif'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `satuan_pendidikan`
--

CREATE TABLE `satuan_pendidikan` (
  `id_sp` int(11) NOT NULL,
  `nm_lemb` varchar(80) NOT NULL,
  `nss` char(12) NOT NULL,
  `npsn` char(8) NOT NULL,
  `nm_singkat` varchar(20) NOT NULL,
  `id_bp` int(16) NOT NULL,
  `jln` varchar(80) NOT NULL,
  `rt` tinyint(2) NOT NULL,
  `rw` tinyint(2) NOT NULL,
  `nm_dsn` varchar(40) NOT NULL,
  `ds_kel` varchar(40) NOT NULL,
  `id_wil` char(8) NOT NULL,
  `kode_pos` varchar(5) NOT NULL,
  `lintang` tinyint(10) NOT NULL,
  `bujur` tinyint(10) NOT NULL,
  `no_tel` varchar(20) NOT NULL,
  `no_fax` varchar(20) NOT NULL,
  `email` varchar(50) NOT NULL,
  `website` varchar(100) NOT NULL,
  `id_kk` int(32) NOT NULL,
  `stat_sp` char(1) NOT NULL,
  `sk_pendirian_sp` varchar(40) NOT NULL,
  `tgl_sk_pendirian_sp` date NOT NULL,
  `tgl_berdiri` date NOT NULL,
  `id_stat_milik` tinyint(1) NOT NULL,
  `sk_izin_operasi` varchar(40) NOT NULL,
  `tgl_sk_izin_operasi` date NOT NULL,
  `no_rek` varchar(20) NOT NULL,
  `nm_bank` varchar(20) NOT NULL,
  `unit_cabang` varchar(40) NOT NULL,
  `nm_rek` varchar(50) NOT NULL,
  `a_mbs` tinyint(1) NOT NULL,
  `luas_tanah_milik` tinyint(7) NOT NULL,
  `luas_tanah_bukan_milik` tinyint(7) NOT NULL,
  `a_lptk` tinyint(1) NOT NULL,
  `kode_reg` int(64) NOT NULL,
  `flag` char(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `semester`
--

CREATE TABLE `semester` (
  `id_smt` varchar(5) NOT NULL,
  `nm_smt` varchar(20) NOT NULL,
  `smt` tinyint(1) NOT NULL,
  `a_periode_aktif` tinyint(1) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `id_thn_ajaran` int(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `status_keaktifan_pegawai`
--

CREATE TABLE `status_keaktifan_pegawai` (
  `id_stat_aktif` tinyint(2) NOT NULL,
  `nm_stat_aktif` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `status_kepegawaian`
--

CREATE TABLE `status_kepegawaian` (
  `id_stat_pegawai` int(16) NOT NULL,
  `nm_stat_pegawai` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `status_mahasiswa`
--

CREATE TABLE `status_mahasiswa` (
  `id_stat_mhs` char(1) NOT NULL,
  `nm_stat_mhs` varchar(50) NOT NULL,
  `ket_stat_mhs` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `substansi_kuliah`
--

CREATE TABLE `substansi_kuliah` (
  `id_subst` int(11) NOT NULL,
  `id_sms` int(11) NOT NULL,
  `nm_subst` varchar(40) NOT NULL,
  `id_jns_subst` char(5) NOT NULL,
  `sks_mk` tinyint(3) NOT NULL,
  `sks_tm` tinyint(2) NOT NULL,
  `sks_prak` tinyint(2) NOT NULL,
  `sks_prak_lap` tinyint(2) NOT NULL,
  `sks_sim` tinyint(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tahun_ajaran`
--

CREATE TABLE `tahun_ajaran` (
  `id_thn_ajaran` int(4) NOT NULL,
  `nm_thn_ajaran` varchar(10) NOT NULL,
  `a_periode_aktif` tinyint(1) NOT NULL,
  `tgl_mulai` date NOT NULL,
  `tgl_selesai` date NOT NULL,
  `tgl_akhir_perwalian` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Stand-in structure for view `t_kelas_dosen`
-- (See below for the actual view)
--
CREATE TABLE `t_kelas_dosen` (
`kode_mk` varchar(20)
,`nm_ptk` varchar(50)
,`gelar` varchar(50)
,`nama_kelas` varchar(10)
,`nm_mk` varchar(200)
,`nm_jur` varchar(60)
,`kode_prodi` varchar(10)
,`smt` tinyint(2)
,`sks_mk` tinyint(2)
,`id_mk` int(11)
,`nm_kls` varchar(5)
,`id_ptk` int(11)
,`nidn` varchar(25)
,`id_smt` char(5)
,`nm_ruang` varchar(50)
,`id_kls` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `t_krs_mhs`
-- (See below for the actual view)
--
CREATE TABLE `t_krs_mhs` (
`nipd` varchar(15)
,`nm_pd` varchar(50)
,`id_krs` int(11)
,`id_mk` int(11)
,`kode_mk` varchar(20)
,`nm_mk` varchar(200)
,`id_tahun_ajaran` int(5)
,`kode_kelas` varchar(5)
,`id_dosen` varchar(11)
,`no_validasi` varchar(30)
,`a_absen` tinyint(1)
,`id_jurusan` varchar(6)
,`home_base` varchar(5)
,`id_kls` int(11)
,`tanggal_krs` date
);

-- --------------------------------------------------------

--
-- Table structure for table `wastu_aktif_krs`
--

CREATE TABLE `wastu_aktif_krs` (
  `id_aktif_krs` int(5) NOT NULL,
  `a_periode_aktif_krs` tinyint(1) NOT NULL,
  `tgl_mulai_krs` date NOT NULL,
  `tgl_selesai_krs` date NOT NULL,
  `id_smt` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_alat_transport`
--

CREATE TABLE `wastu_alat_transport` (
  `id` int(2) NOT NULL,
  `alat` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_banner`
--

CREATE TABLE `wastu_banner` (
  `id_banner` int(11) NOT NULL,
  `date_expired` date NOT NULL,
  `judul` varchar(50) NOT NULL,
  `desc_banner` text NOT NULL,
  `img` varchar(100) NOT NULL,
  `is_active` int(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_beasiswa`
--

CREATE TABLE `wastu_beasiswa` (
  `id` int(11) NOT NULL,
  `nama` varchar(200) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_chat_content`
--

CREATE TABLE `wastu_chat_content` (
  `id_pesan` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_lawan` int(11) NOT NULL,
  `isi` text NOT NULL,
  `waktu` datetime NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_chat_user`
--

CREATE TABLE `wastu_chat_user` (
  `id_user` int(11) NOT NULL,
  `id_user_simak` int(11) NOT NULL,
  `id_level` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_cities`
--

CREATE TABLE `wastu_cities` (
  `city_id` int(11) NOT NULL,
  `city_name` varchar(255) DEFAULT NULL,
  `prov_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_cuti`
--

CREATE TABLE `wastu_cuti` (
  `id_cuti` bigint(20) UNSIGNED NOT NULL,
  `id_reg_pd` int(11) DEFAULT NULL,
  `alasan_cuti` text DEFAULT NULL,
  `komentar_prodi` text DEFAULT NULL,
  `status_cuti` tinyint(4) DEFAULT NULL COMMENT '1=>sumbit,2=>validasi prodi',
  `status_administrasi` tinyint(4) DEFAULT 0 COMMENT '0=>belum adm, 1=>lunas',
  `tanggal` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_cuti_detail`
--

CREATE TABLE `wastu_cuti_detail` (
  `id_cuti_detail` bigint(20) NOT NULL,
  `id_cuti` bigint(20) UNSIGNED NOT NULL,
  `id_tahun_ajaran` varchar(5) CHARACTER SET latin1 COLLATE latin1_swedish_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_districts`
--

CREATE TABLE `wastu_districts` (
  `dis_id` int(11) NOT NULL,
  `dis_name` varchar(255) DEFAULT NULL,
  `city_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_dokumen`
--

CREATE TABLE `wastu_dokumen` (
  `id_dokumen` int(11) NOT NULL,
  `judul_doc` text NOT NULL,
  `desk_doc` text NOT NULL,
  `user_access` text NOT NULL,
  `file` text NOT NULL,
  `file_size` text NOT NULL,
  `file_ext` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_file`
--

CREATE TABLE `wastu_file` (
  `id` bigint(20) NOT NULL,
  `year` varchar(10) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `kategori` tinyint(4) NOT NULL,
  `folder` varchar(200) DEFAULT NULL,
  `sub_folder` varchar(200) DEFAULT NULL,
  `file` varchar(200) NOT NULL,
  `type` varchar(50) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `id_dosen` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_file_kategori`
--

CREATE TABLE `wastu_file_kategori` (
  `id` int(11) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_gedung`
--

CREATE TABLE `wastu_gedung` (
  `id_gedung` int(3) NOT NULL,
  `nm_gedung` varchar(50) NOT NULL,
  `luas` int(5) NOT NULL,
  `jml_lantai` int(2) NOT NULL,
  `jml_kelas` int(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_jabatan_struktural`
--

CREATE TABLE `wastu_jabatan_struktural` (
  `id_jabatan` int(11) NOT NULL,
  `jabatan` varchar(100) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_jadwal_kuliah`
--

CREATE TABLE `wastu_jadwal_kuliah` (
  `id_jadwal` int(11) NOT NULL,
  `id_kls` int(11) NOT NULL,
  `h2` varchar(10) NOT NULL,
  `j1` varchar(10) NOT NULL,
  `j2` varchar(10) NOT NULL,
  `kode` varchar(10) NOT NULL,
  `mk` varchar(50) NOT NULL,
  `sks` tinyint(4) NOT NULL,
  `dosen` varchar(100) NOT NULL,
  `ruang` varchar(50) NOT NULL,
  `kelas` varchar(15) NOT NULL,
  `prodi` varchar(25) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_jenis_tinggal`
--

CREATE TABLE `wastu_jenis_tinggal` (
  `id` int(4) NOT NULL,
  `jenis_tinggal` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_jenjang_pendidikan`
--

CREATE TABLE `wastu_jenjang_pendidikan` (
  `id` int(2) NOT NULL,
  `pendidikan` varchar(50) NOT NULL,
  `jenjang` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_kebersediaan_mengajar`
--

CREATE TABLE `wastu_kebersediaan_mengajar` (
  `id` int(11) NOT NULL,
  `id_tahun_ajaran` varchar(10) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `senin` tinyint(4) NOT NULL DEFAULT 1,
  `selasa` tinyint(4) NOT NULL DEFAULT 1,
  `rabu` tinyint(4) NOT NULL DEFAULT 1,
  `kamis` tinyint(4) NOT NULL DEFAULT 1,
  `jumat` tinyint(4) NOT NULL DEFAULT 1,
  `sabtu` tinyint(4) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_kebutuhan_khusus`
--

CREATE TABLE `wastu_kebutuhan_khusus` (
  `id` int(2) NOT NULL,
  `kode` varchar(4) NOT NULL,
  `nama` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_kelas`
--

CREATE TABLE `wastu_kelas` (
  `id_kelas` int(5) NOT NULL,
  `nama_kelas` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_ketua_wakil_sekertaris`
--

CREATE TABLE `wastu_ketua_wakil_sekertaris` (
  `id` int(11) NOT NULL,
  `nidn` varchar(25) NOT NULL,
  `jabatan` tinyint(4) NOT NULL COMMENT '1=>ket, 2=> waket, 3 => sek, 4 => akademik, 5 => psi',
  `period` varchar(25) NOT NULL,
  `status` tinyint(4) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_kriteria_mk`
--

CREATE TABLE `wastu_kriteria_mk` (
  `id_kriteria` char(1) NOT NULL,
  `nm_kriteria` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_matakuliah_ekuivalen`
--

CREATE TABLE `wastu_matakuliah_ekuivalen` (
  `id` int(11) NOT NULL,
  `id_mk_asal` int(11) NOT NULL,
  `is_mk_aktif` int(11) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_materi`
--

CREATE TABLE `wastu_materi` (
  `id_materi` int(11) NOT NULL,
  `id_kls` int(11) NOT NULL,
  `pertemuan_ke` varchar(250) NOT NULL,
  `link_vidio` text DEFAULT NULL,
  `keterangan` varchar(150) NOT NULL,
  `tanggal_upload` datetime NOT NULL,
  `total_download` int(5) NOT NULL,
  `status_aktif` int(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_materi_file`
--

CREATE TABLE `wastu_materi_file` (
  `id_materi_file` int(11) NOT NULL,
  `id_materi` int(11) NOT NULL,
  `materi_file` varchar(150) NOT NULL,
  `keterangan` varchar(150) NOT NULL,
  `jmlh_download` int(5) NOT NULL,
  `size` int(11) NOT NULL,
  `jenis_file` varchar(50) NOT NULL,
  `tanggal_upload` datetime NOT NULL,
  `status_aktif` int(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_nilai_penguji_skripsi`
--

CREATE TABLE `wastu_nilai_penguji_skripsi` (
  `id_reg_pd` int(11) NOT NULL,
  `id_tahun_ajaran` int(5) NOT NULL,
  `1` float(5,2) NOT NULL,
  `2` float(5,2) NOT NULL,
  `3` float(5,2) NOT NULL,
  `4` float(5,2) NOT NULL,
  `status` enum('0','1') NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_provinces`
--

CREATE TABLE `wastu_provinces` (
  `prov_id` int(11) NOT NULL,
  `prov_name` varchar(255) DEFAULT NULL,
  `locationid` int(11) DEFAULT NULL,
  `status` int(11) DEFAULT 1
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_report_fasilitas`
--

CREATE TABLE `wastu_report_fasilitas` (
  `id` bigint(20) NOT NULL,
  `id_pertemuan` int(11) NOT NULL,
  `id_kategori` int(11) NOT NULL,
  `deskripsi` text NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_report_kategori`
--

CREATE TABLE `wastu_report_kategori` (
  `id` int(11) NOT NULL,
  `sort` tinyint(4) NOT NULL,
  `kategori` varchar(200) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_request_nilai`
--

CREATE TABLE `wastu_request_nilai` (
  `id_req` int(11) NOT NULL,
  `kategori` tinyint(4) NOT NULL COMMENT '1 => konversi, 2 => susulan',
  `id_krs` int(11) NOT NULL,
  `id_mk_kurikulum` int(11) NOT NULL,
  `id_reg_pd` int(11) NOT NULL,
  `kode_pt_asal` varchar(20) NOT NULL,
  `kode_mk_asal` varchar(10) NOT NULL,
  `sks_mk_asal` smallint(4) NOT NULL,
  `indeks` decimal(2,1) NOT NULL,
  `nilai_angka` float(5,2) NOT NULL,
  `nilai_huruf` varchar(1) NOT NULL,
  `status` tinyint(4) NOT NULL COMMENT '0 => wait, 1 => aktif',
  `create_at` datetime NOT NULL,
  `update_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_rps`
--

CREATE TABLE `wastu_rps` (
  `id_rps` int(11) NOT NULL,
  `id_mk` int(11) NOT NULL,
  `id_ptk` int(11) NOT NULL,
  `id_tahun_ajaran` varchar(6) NOT NULL,
  `id_otoritas` int(11) NOT NULL,
  `id_pengembang` int(11) NOT NULL,
  `id_koordinator_rmk` int(11) NOT NULL,
  `id_kaprodi` int(11) NOT NULL,
  `cpl_prodi` text NOT NULL,
  `cp_mk` text NOT NULL,
  `deskripsi_mk` text NOT NULL,
  `bahasan_mk` text NOT NULL,
  `pustaka_utama` text NOT NULL,
  `pustaka pendukung` text NOT NULL,
  `media_pembelajaran` text NOT NULL,
  `tim_dosen` varchar(20) NOT NULL,
  `id_mk_prasyarat` varchar(10) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_rps_detail`
--

CREATE TABLE `wastu_rps_detail` (
  `id_rps_detail` int(11) NOT NULL,
  `id_rps` int(11) NOT NULL,
  `minggu_ke` tinyint(4) NOT NULL,
  `sub_cp_mk` text NOT NULL,
  `indikator` text NOT NULL,
  `kriteria` text NOT NULL,
  `bentuk_penilaian` text NOT NULL,
  `metode_pembelajaran` text NOT NULL,
  `estimasi_waktu` varchar(20) NOT NULL,
  `materi_pembelajaran` text NOT NULL,
  `bobot penilaian` text NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_ruang`
--

CREATE TABLE `wastu_ruang` (
  `id_ruang` int(11) NOT NULL,
  `id_gedung` int(3) NOT NULL,
  `nm_ruang` varchar(50) NOT NULL,
  `luas` int(5) NOT NULL,
  `kapasitas` int(3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_service_chat`
--

CREATE TABLE `wastu_service_chat` (
  `id_pesan` int(11) NOT NULL,
  `id_wst` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_lawan` int(11) NOT NULL,
  `isi` text NOT NULL,
  `waktu` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_service_kendala`
--

CREATE TABLE `wastu_service_kendala` (
  `id` int(11) NOT NULL,
  `nama` varchar(50) NOT NULL,
  `catatan` varchar(200) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `sort` tinyint(4) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_service_title`
--

CREATE TABLE `wastu_service_title` (
  `id` int(11) NOT NULL,
  `kode_tiket` varchar(15) NOT NULL,
  `id_user` int(11) NOT NULL,
  `id_kendala` int(11) NOT NULL,
  `deskripsi` text NOT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0 COMMENT '0 => urgent, 1 => open, 2 => closed, 3 => invalid',
  `nilai` varchar(10) DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `closed_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_sispor_user`
--

CREATE TABLE `wastu_sispor_user` (
  `id_user` int(11) NOT NULL,
  `nama_user` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(50) NOT NULL,
  `role` int(11) NOT NULL,
  `division` int(11) NOT NULL,
  `KA` tinyint(4) NOT NULL DEFAULT 0 COMMENT '1 => ketua divisi',
  `child_div` varchar(50) DEFAULT NULL COMMENT 'division turunan',
  `struktural` tinyint(4) DEFAULT 0 COMMENT '1 => struktural, 0 => nonstruktural',
  `active` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1=> aktif, 0 => tidak aktif'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_subdistricts`
--

CREATE TABLE `wastu_subdistricts` (
  `subdis_id` int(11) NOT NULL,
  `subdis_name` varchar(255) DEFAULT NULL,
  `dis_id` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci ROW_FORMAT=DYNAMIC;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_tb_log`
--

CREATE TABLE `wastu_tb_log` (
  `id_log` bigint(20) NOT NULL,
  `id_level` tinyint(4) NOT NULL,
  `browser` varchar(25) NOT NULL,
  `os` varchar(20) NOT NULL,
  `ip_address` varchar(25) DEFAULT NULL,
  `log_user` varchar(20) NOT NULL,
  `log_tipe` varchar(20) NOT NULL,
  `log_aksi` text NOT NULL,
  `log_item` varchar(10) NOT NULL,
  `log_assign_to` varchar(10) NOT NULL,
  `log_assign_type` varchar(10) NOT NULL,
  `date` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_tugas`
--

CREATE TABLE `wastu_tugas` (
  `id_tugas` int(11) NOT NULL,
  `id_kls` int(11) NOT NULL,
  `label_tugas` varchar(150) NOT NULL,
  `file_tugas` varchar(150) NOT NULL,
  `tgl_dibuka` date NOT NULL,
  `tgl_ditutup` date NOT NULL,
  `jmlh_download` int(5) NOT NULL,
  `size` int(11) NOT NULL,
  `jenis_file` varchar(50) NOT NULL,
  `tanggal_upload` datetime NOT NULL,
  `status_aktif` int(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_tugas_jawaban`
--

CREATE TABLE `wastu_tugas_jawaban` (
  `id_tugas_jawaban` int(11) NOT NULL,
  `id_tugas` int(11) NOT NULL,
  `id_pd` int(11) NOT NULL,
  `keterangan` varchar(150) NOT NULL,
  `file_jawaban` varchar(150) NOT NULL,
  `size` int(11) NOT NULL,
  `jenis_file` varchar(50) NOT NULL,
  `tanggal_upload` datetime NOT NULL,
  `nilai` float(5,2) NOT NULL,
  `catatan` varchar(200) NOT NULL,
  `jml_mhs_mengumpulkan` int(3) NOT NULL,
  `status_aktif` int(1) NOT NULL,
  `req_delete` int(1) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wastu_user_staff`
--

CREATE TABLE `wastu_user_staff` (
  `id_user` int(11) NOT NULL,
  `nama_user` varchar(50) NOT NULL,
  `username` varchar(20) NOT NULL,
  `password` varchar(50) NOT NULL,
  `active` tinyint(4) NOT NULL DEFAULT 1 COMMENT '1=> aktif, 0 => tidak aktif'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wilayah`
--

CREATE TABLE `wilayah` (
  `id_wil` char(8) NOT NULL,
  `nm_wil` varchar(40) NOT NULL,
  `asal_wil` char(8) NOT NULL,
  `kode_bps` char(7) NOT NULL,
  `kode_dagri` char(7) NOT NULL,
  `kode_keu` varchar(10) NOT NULL,
  `id_induk_wilayah` char(8) NOT NULL,
  `id_level_wil` int(16) NOT NULL,
  `id_negara` char(2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `agama`
--
ALTER TABLE `agama`
  ADD PRIMARY KEY (`id_agama`);

--
-- Indexes for table `ajar_dosen`
--
ALTER TABLE `ajar_dosen`
  ADD PRIMARY KEY (`id_ajar`);

--
-- Indexes for table `api_key`
--
ALTER TABLE `api_key`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dosen`
--
ALTER TABLE `dosen`
  ADD PRIMARY KEY (`id_ptk`),
  ADD UNIQUE KEY `nidn` (`nidn`),
  ADD KEY `nm_ptk` (`nm_ptk`),
  ADD KEY `password` (`password`);

--
-- Indexes for table `dosen_pt`
--
ALTER TABLE `dosen_pt`
  ADD PRIMARY KEY (`id_reg_ptk`),
  ADD KEY `id_sms` (`id_sms`);

--
-- Indexes for table `jenis_evaluasi`
--
ALTER TABLE `jenis_evaluasi`
  ADD PRIMARY KEY (`id_jns_eval`);

--
-- Indexes for table `jenjang_pendidikan`
--
ALTER TABLE `jenjang_pendidikan`
  ADD PRIMARY KEY (`id_jenj_didik`);

--
-- Indexes for table `jurusan`
--
ALTER TABLE `jurusan`
  ADD PRIMARY KEY (`id_jur`);

--
-- Indexes for table `kelas_kuliah`
--
ALTER TABLE `kelas_kuliah`
  ADD PRIMARY KEY (`id_kls`),
  ADD KEY `id_sms` (`id_sms`),
  ADD KEY `id_smt` (`id_smt`),
  ADD KEY `id_mk` (`id_mk`),
  ADD KEY `nm_kls` (`nm_kls`),
  ADD KEY `id_kls_pditt` (`id_kls_pditt`);

--
-- Indexes for table `kelas_kuliah_note`
--
ALTER TABLE `kelas_kuliah_note`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id_kls` (`id_kls`);

--
-- Indexes for table `krs_new`
--
ALTER TABLE `krs_new`
  ADD PRIMARY KEY (`id_krs`) USING BTREE,
  ADD KEY `id_mk` (`id_mk`) USING BTREE,
  ADD KEY `id_jurusan` (`id_jurusan`) USING BTREE,
  ADD KEY `id_kurikulum` (`id_kurikulum`) USING BTREE,
  ADD KEY `nipd` (`nipd`) USING BTREE,
  ADD KEY `id_tahun_ajaran` (`id_tahun_ajaran`) USING BTREE,
  ADD KEY `kode_kelas` (`kode_kelas`) USING BTREE,
  ADD KEY `id_dosen` (`id_dosen`) USING BTREE,
  ADD KEY `id_kls` (`id_kls`),
  ADD KEY `id_krs` (`id_krs`);

--
-- Indexes for table `krs_new_note`
--
ALTER TABLE `krs_new_note`
  ADD PRIMARY KEY (`id_krs_new_note`);

--
-- Indexes for table `kuliah_mahasiswa`
--
ALTER TABLE `kuliah_mahasiswa`
  ADD KEY `id_smt` (`id_smt`),
  ADD KEY `id_reg_pd` (`id_reg_pd`);

--
-- Indexes for table `kurikulum`
--
ALTER TABLE `kurikulum`
  ADD PRIMARY KEY (`id_kurikulum`),
  ADD KEY `id_sms` (`id_sms`),
  ADD KEY `aktif` (`aktif`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_pd`),
  ADD KEY `id_agama` (`id_agama`),
  ADD KEY `id_kk` (`id_kk`),
  ADD KEY `id_sp` (`id_sp`),
  ADD KEY `id_jenjang_pendidikan_ayah` (`id_jenjang_pendidikan_ayah`,`id_pekerjaan_ayah`,`id_penghasilan_ayah`,`id_kebutuhan_khusus_ayah`,`id_jenjang_pendidikan_ibu`,`id_penghasilan_ibu`,`id_pekerjaan_ibu`,`id_kebutuhan_khusus_ibu`),
  ADD KEY `id_wil` (`id_wil`,`id_jns_tinggal`,`id_alat_transport`,`id_wil_feeder`,`id_kebutuhan_khusus_mahasiswa`) USING BTREE;

--
-- Indexes for table `mahasiswa_pmb`
--
ALTER TABLE `mahasiswa_pmb`
  ADD PRIMARY KEY (`id_pd`);

--
-- Indexes for table `mahasiswa_pt`
--
ALTER TABLE `mahasiswa_pt`
  ADD PRIMARY KEY (`id_reg_pd`),
  ADD UNIQUE KEY `nipd` (`nipd`) USING BTREE,
  ADD KEY `id_pd` (`id_pd`),
  ADD KEY `id_sms` (`id_sms`),
  ADD KEY `id_ptk` (`id_ptk`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `id_kuriklum_mhs` (`id_kuriklum_mhs`),
  ADD KEY `status` (`status`),
  ADD KEY `password` (`password`),
  ADD KEY `id_level` (`id_level`),
  ADD KEY `id_feeder` (`id_feeder`),
  ADD KEY `id_beasiswa` (`id_beasiswa`);

--
-- Indexes for table `mahasiswa_pt_email`
--
ALTER TABLE `mahasiswa_pt_email`
  ADD PRIMARY KEY (`id_reg_pd`),
  ADD UNIQUE KEY `nipd` (`nipd`) USING BTREE,
  ADD KEY `id_pd` (`id_pd`),
  ADD KEY `id_sms` (`id_sms`),
  ADD KEY `id_ptk` (`id_ptk`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `id_kuriklum_mhs` (`id_kuriklum_mhs`),
  ADD KEY `status` (`status`),
  ADD KEY `password` (`password`),
  ADD KEY `id_level` (`id_level`);

--
-- Indexes for table `mahasiswa_pt_pmb`
--
ALTER TABLE `mahasiswa_pt_pmb`
  ADD PRIMARY KEY (`id_reg_pd`) USING BTREE,
  ADD UNIQUE KEY `id_pd` (`id_pd`),
  ADD KEY `id_kuriklum_mhs` (`id_kuriklum_mhs`),
  ADD KEY `id_kelas` (`id_kelas`),
  ADD KEY `status` (`status`);

--
-- Indexes for table `masterdata_agama`
--
ALTER TABLE `masterdata_agama`
  ADD PRIMARY KEY (`id_agama`);

--
-- Indexes for table `masterdata_alat_transportasi`
--
ALTER TABLE `masterdata_alat_transportasi`
  ADD PRIMARY KEY (`id_alat_transportasi`);

--
-- Indexes for table `masterdata_negara`
--
ALTER TABLE `masterdata_negara`
  ADD PRIMARY KEY (`id_negara`),
  ADD KEY `id_negara` (`id_negara`);

--
-- Indexes for table `masterdata_pekerjaan`
--
ALTER TABLE `masterdata_pekerjaan`
  ADD PRIMARY KEY (`id_pekerjaan`);

--
-- Indexes for table `masterdata_penghasilan`
--
ALTER TABLE `masterdata_penghasilan`
  ADD PRIMARY KEY (`id_penghasilan`);

--
-- Indexes for table `masterdata_wilayah`
--
ALTER TABLE `masterdata_wilayah`
  ADD PRIMARY KEY (`id_wilayah`),
  ADD KEY `id_wilayah` (`id_wilayah`),
  ADD KEY `id_negara` (`id_negara`);

--
-- Indexes for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  ADD PRIMARY KEY (`id_mk`) USING BTREE,
  ADD KEY `id_mk` (`id_mk`) USING BTREE,
  ADD KEY `id_sms` (`id_sms`) USING BTREE;

--
-- Indexes for table `mata_kuliah_kurikulum`
--
ALTER TABLE `mata_kuliah_kurikulum`
  ADD PRIMARY KEY (`id_mk_kuri`) USING BTREE,
  ADD KEY `id_kurikulum` (`id_kurikulum`),
  ADD KEY `id_mk` (`id_mk`);

--
-- Indexes for table `mbkm_kategori`
--
ALTER TABLE `mbkm_kategori`
  ADD PRIMARY KEY (`id_mbkm_categori`);

--
-- Indexes for table `mbkm_krs`
--
ALTER TABLE `mbkm_krs`
  ADD PRIMARY KEY (`id_mbkm_krs`);

--
-- Indexes for table `mbkm_mata_kuliah`
--
ALTER TABLE `mbkm_mata_kuliah`
  ADD PRIMARY KEY (`id_mk_mbkm`),
  ADD UNIQUE KEY `id_mk` (`id_mk`);

--
-- Indexes for table `mbkm_mitra`
--
ALTER TABLE `mbkm_mitra`
  ADD PRIMARY KEY (`id_mitra`);

--
-- Indexes for table `mbkm_pembimbing`
--
ALTER TABLE `mbkm_pembimbing`
  ADD PRIMARY KEY (`id_mbkm_pembimbing`);

--
-- Indexes for table `mbkm_regmhs`
--
ALTER TABLE `mbkm_regmhs`
  ADD PRIMARY KEY (`id_regmhs_msib`);

--
-- Indexes for table `mbkm_template`
--
ALTER TABLE `mbkm_template`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mbkm_temporary_mhs`
--
ALTER TABLE `mbkm_temporary_mhs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `pekerjaan`
--
ALTER TABLE `pekerjaan`
  ADD PRIMARY KEY (`id_pekerjaan`);

--
-- Indexes for table `penghasilan`
--
ALTER TABLE `penghasilan`
  ADD PRIMARY KEY (`id_penghasilan`);

--
-- Indexes for table `public.sms`
--
ALTER TABLE `public.sms`
  ADD PRIMARY KEY (`id_sms`),
  ADD KEY `id_jur` (`id_jur`),
  ADD KEY `kode_prodi` (`kode_prodi`);

--
-- Indexes for table `regmhs`
--
ALTER TABLE `regmhs`
  ADD PRIMARY KEY (`ID_Reg`),
  ADD KEY `Tahun` (`Tahun`),
  ADD KEY `Jurusan_ID` (`Jurusan_ID`),
  ADD KEY `NIM` (`NIM`),
  ADD KEY `aktif` (`aktif`);

--
-- Indexes for table `semester`
--
ALTER TABLE `semester`
  ADD PRIMARY KEY (`id_smt`),
  ADD KEY `a_periode_aktif` (`a_periode_aktif`),
  ADD KEY `id_thn_ajaran` (`id_thn_ajaran`);

--
-- Indexes for table `status_keaktifan_pegawai`
--
ALTER TABLE `status_keaktifan_pegawai`
  ADD PRIMARY KEY (`id_stat_aktif`);

--
-- Indexes for table `tahun_ajaran`
--
ALTER TABLE `tahun_ajaran`
  ADD PRIMARY KEY (`id_thn_ajaran`),
  ADD KEY `a_periode_aktif` (`a_periode_aktif`),
  ADD KEY `tgl_mulai` (`tgl_mulai`),
  ADD KEY `tgl_selesai` (`tgl_selesai`);

--
-- Indexes for table `wastu_aktif_krs`
--
ALTER TABLE `wastu_aktif_krs`
  ADD PRIMARY KEY (`id_aktif_krs`);

--
-- Indexes for table `wastu_banner`
--
ALTER TABLE `wastu_banner`
  ADD PRIMARY KEY (`id_banner`);

--
-- Indexes for table `wastu_beasiswa`
--
ALTER TABLE `wastu_beasiswa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id` (`id`);

--
-- Indexes for table `wastu_chat_content`
--
ALTER TABLE `wastu_chat_content`
  ADD PRIMARY KEY (`id_pesan`);

--
-- Indexes for table `wastu_chat_user`
--
ALTER TABLE `wastu_chat_user`
  ADD PRIMARY KEY (`id_user`);

--
-- Indexes for table `wastu_cities`
--
ALTER TABLE `wastu_cities`
  ADD PRIMARY KEY (`city_id`) USING BTREE;

--
-- Indexes for table `wastu_cuti`
--
ALTER TABLE `wastu_cuti`
  ADD PRIMARY KEY (`id_cuti`);

--
-- Indexes for table `wastu_cuti_detail`
--
ALTER TABLE `wastu_cuti_detail`
  ADD PRIMARY KEY (`id_cuti_detail`),
  ADD KEY `cuti_cuti_detail` (`id_cuti`);

--
-- Indexes for table `wastu_districts`
--
ALTER TABLE `wastu_districts`
  ADD PRIMARY KEY (`dis_id`) USING BTREE;

--
-- Indexes for table `wastu_dokumen`
--
ALTER TABLE `wastu_dokumen`
  ADD PRIMARY KEY (`id_dokumen`);

--
-- Indexes for table `wastu_file`
--
ALTER TABLE `wastu_file`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_file_kategori`
--
ALTER TABLE `wastu_file_kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_gedung`
--
ALTER TABLE `wastu_gedung`
  ADD PRIMARY KEY (`id_gedung`);

--
-- Indexes for table `wastu_jabatan_struktural`
--
ALTER TABLE `wastu_jabatan_struktural`
  ADD PRIMARY KEY (`id_jabatan`);

--
-- Indexes for table `wastu_jadwal_kuliah`
--
ALTER TABLE `wastu_jadwal_kuliah`
  ADD PRIMARY KEY (`id_jadwal`);

--
-- Indexes for table `wastu_kebersediaan_mengajar`
--
ALTER TABLE `wastu_kebersediaan_mengajar`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_kelas`
--
ALTER TABLE `wastu_kelas`
  ADD PRIMARY KEY (`id_kelas`);

--
-- Indexes for table `wastu_ketua_wakil_sekertaris`
--
ALTER TABLE `wastu_ketua_wakil_sekertaris`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_matakuliah_ekuivalen`
--
ALTER TABLE `wastu_matakuliah_ekuivalen`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_mk_asal` (`id_mk_asal`),
  ADD KEY `is_mk_aktif` (`is_mk_aktif`);

--
-- Indexes for table `wastu_materi`
--
ALTER TABLE `wastu_materi`
  ADD PRIMARY KEY (`id_materi`),
  ADD KEY `id_kls` (`id_kls`);

--
-- Indexes for table `wastu_materi_file`
--
ALTER TABLE `wastu_materi_file`
  ADD PRIMARY KEY (`id_materi_file`),
  ADD KEY `id_materi` (`id_materi`);

--
-- Indexes for table `wastu_nilai_penguji_skripsi`
--
ALTER TABLE `wastu_nilai_penguji_skripsi`
  ADD UNIQUE KEY `id_reg_pd` (`id_reg_pd`);

--
-- Indexes for table `wastu_provinces`
--
ALTER TABLE `wastu_provinces`
  ADD PRIMARY KEY (`prov_id`) USING BTREE;

--
-- Indexes for table `wastu_report_fasilitas`
--
ALTER TABLE `wastu_report_fasilitas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_report_kategori`
--
ALTER TABLE `wastu_report_kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_request_nilai`
--
ALTER TABLE `wastu_request_nilai`
  ADD PRIMARY KEY (`id_req`);

--
-- Indexes for table `wastu_rps`
--
ALTER TABLE `wastu_rps`
  ADD PRIMARY KEY (`id_rps`);

--
-- Indexes for table `wastu_rps_detail`
--
ALTER TABLE `wastu_rps_detail`
  ADD PRIMARY KEY (`id_rps_detail`);

--
-- Indexes for table `wastu_ruang`
--
ALTER TABLE `wastu_ruang`
  ADD PRIMARY KEY (`id_ruang`);

--
-- Indexes for table `wastu_service_chat`
--
ALTER TABLE `wastu_service_chat`
  ADD PRIMARY KEY (`id_pesan`);

--
-- Indexes for table `wastu_service_kendala`
--
ALTER TABLE `wastu_service_kendala`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_service_title`
--
ALTER TABLE `wastu_service_title`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `wastu_sispor_user`
--
ALTER TABLE `wastu_sispor_user`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `nama_user` (`nama_user`);

--
-- Indexes for table `wastu_subdistricts`
--
ALTER TABLE `wastu_subdistricts`
  ADD PRIMARY KEY (`subdis_id`) USING BTREE;

--
-- Indexes for table `wastu_tb_log`
--
ALTER TABLE `wastu_tb_log`
  ADD PRIMARY KEY (`id_log`);

--
-- Indexes for table `wastu_tugas`
--
ALTER TABLE `wastu_tugas`
  ADD PRIMARY KEY (`id_tugas`),
  ADD KEY `id_kls` (`id_kls`);

--
-- Indexes for table `wastu_tugas_jawaban`
--
ALTER TABLE `wastu_tugas_jawaban`
  ADD PRIMARY KEY (`id_tugas_jawaban`),
  ADD KEY `id_tugas` (`id_tugas`),
  ADD KEY `id_pd` (`id_pd`);

--
-- Indexes for table `wastu_user_staff`
--
ALTER TABLE `wastu_user_staff`
  ADD PRIMARY KEY (`id_user`),
  ADD UNIQUE KEY `nama_user` (`nama_user`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `api_key`
--
ALTER TABLE `api_key`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dosen`
--
ALTER TABLE `dosen`
  MODIFY `id_ptk` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dosen_pt`
--
ALTER TABLE `dosen_pt`
  MODIFY `id_reg_ptk` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kelas_kuliah_note`
--
ALTER TABLE `kelas_kuliah_note`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `krs_new`
--
ALTER TABLE `krs_new`
  MODIFY `id_krs` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `krs_new_note`
--
ALTER TABLE `krs_new_note`
  MODIFY `id_krs_new_note` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `kurikulum`
--
ALTER TABLE `kurikulum`
  MODIFY `id_kurikulum` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `masterdata_agama`
--
ALTER TABLE `masterdata_agama`
  MODIFY `id_agama` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `masterdata_alat_transportasi`
--
ALTER TABLE `masterdata_alat_transportasi`
  MODIFY `id_alat_transportasi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `masterdata_penghasilan`
--
ALTER TABLE `masterdata_penghasilan`
  MODIFY `id_penghasilan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mata_kuliah`
--
ALTER TABLE `mata_kuliah`
  MODIFY `id_mk` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mata_kuliah_kurikulum`
--
ALTER TABLE `mata_kuliah_kurikulum`
  MODIFY `id_mk_kuri` int(11) NOT NULL AUTO_INCREMENT COMMENT 'untuk primary key tabel mk_kurikulum';

--
-- AUTO_INCREMENT for table `mbkm_kategori`
--
ALTER TABLE `mbkm_kategori`
  MODIFY `id_mbkm_categori` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_krs`
--
ALTER TABLE `mbkm_krs`
  MODIFY `id_mbkm_krs` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_mata_kuliah`
--
ALTER TABLE `mbkm_mata_kuliah`
  MODIFY `id_mk_mbkm` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_mitra`
--
ALTER TABLE `mbkm_mitra`
  MODIFY `id_mitra` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_pembimbing`
--
ALTER TABLE `mbkm_pembimbing`
  MODIFY `id_mbkm_pembimbing` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_regmhs`
--
ALTER TABLE `mbkm_regmhs`
  MODIFY `id_regmhs_msib` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_template`
--
ALTER TABLE `mbkm_template`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mbkm_temporary_mhs`
--
ALTER TABLE `mbkm_temporary_mhs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `regmhs`
--
ALTER TABLE `regmhs`
  MODIFY `ID_Reg` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_banner`
--
ALTER TABLE `wastu_banner`
  MODIFY `id_banner` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_beasiswa`
--
ALTER TABLE `wastu_beasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_chat_content`
--
ALTER TABLE `wastu_chat_content`
  MODIFY `id_pesan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_chat_user`
--
ALTER TABLE `wastu_chat_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_cities`
--
ALTER TABLE `wastu_cities`
  MODIFY `city_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_cuti`
--
ALTER TABLE `wastu_cuti`
  MODIFY `id_cuti` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_cuti_detail`
--
ALTER TABLE `wastu_cuti_detail`
  MODIFY `id_cuti_detail` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_districts`
--
ALTER TABLE `wastu_districts`
  MODIFY `dis_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_dokumen`
--
ALTER TABLE `wastu_dokumen`
  MODIFY `id_dokumen` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_file`
--
ALTER TABLE `wastu_file`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_file_kategori`
--
ALTER TABLE `wastu_file_kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_jabatan_struktural`
--
ALTER TABLE `wastu_jabatan_struktural`
  MODIFY `id_jabatan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_jadwal_kuliah`
--
ALTER TABLE `wastu_jadwal_kuliah`
  MODIFY `id_jadwal` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_kebersediaan_mengajar`
--
ALTER TABLE `wastu_kebersediaan_mengajar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_kelas`
--
ALTER TABLE `wastu_kelas`
  MODIFY `id_kelas` int(5) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_ketua_wakil_sekertaris`
--
ALTER TABLE `wastu_ketua_wakil_sekertaris`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_matakuliah_ekuivalen`
--
ALTER TABLE `wastu_matakuliah_ekuivalen`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_materi`
--
ALTER TABLE `wastu_materi`
  MODIFY `id_materi` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_materi_file`
--
ALTER TABLE `wastu_materi_file`
  MODIFY `id_materi_file` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_provinces`
--
ALTER TABLE `wastu_provinces`
  MODIFY `prov_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_report_fasilitas`
--
ALTER TABLE `wastu_report_fasilitas`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_report_kategori`
--
ALTER TABLE `wastu_report_kategori`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_request_nilai`
--
ALTER TABLE `wastu_request_nilai`
  MODIFY `id_req` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_rps`
--
ALTER TABLE `wastu_rps`
  MODIFY `id_rps` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_rps_detail`
--
ALTER TABLE `wastu_rps_detail`
  MODIFY `id_rps_detail` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_service_chat`
--
ALTER TABLE `wastu_service_chat`
  MODIFY `id_pesan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_service_kendala`
--
ALTER TABLE `wastu_service_kendala`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_service_title`
--
ALTER TABLE `wastu_service_title`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_sispor_user`
--
ALTER TABLE `wastu_sispor_user`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_subdistricts`
--
ALTER TABLE `wastu_subdistricts`
  MODIFY `subdis_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_tb_log`
--
ALTER TABLE `wastu_tb_log`
  MODIFY `id_log` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_tugas`
--
ALTER TABLE `wastu_tugas`
  MODIFY `id_tugas` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_tugas_jawaban`
--
ALTER TABLE `wastu_tugas_jawaban`
  MODIFY `id_tugas_jawaban` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wastu_user_staff`
--
ALTER TABLE `wastu_user_staff`
  MODIFY `id_user` int(11) NOT NULL AUTO_INCREMENT;

-- --------------------------------------------------------

--
-- Structure for view `mahasiswa_sekolah_asal`
--
DROP TABLE IF EXISTS `mahasiswa_sekolah_asal`;

CREATE ALGORITHM=UNDEFINED DEFINER=`wastudig`@`localhost` SQL SECURITY DEFINER VIEW `mahasiswa_sekolah_asal`  AS SELECT `mpt`.`nipd` AS `nipd`, `m`.`nm_pd` AS `nm_pd`, `j`.`nm_jur` AS `nm_jur`, `pmb_pendaftaran`.`asal_slta` AS `asal_slta` FROM ((((`mahasiswa` `m` join `mahasiswa_pt` `mpt` on(`mpt`.`id_reg_pd` = `m`.`id_pd`)) join `jurusan` `j` on(`j`.`id_jur` = `mpt`.`id_sms`)) left join `mahasiswa_pt_pmb` `mpt_pmb` on(`mpt`.`nipd` = `mpt_pmb`.`nipd`)) left join `pmb_pendaftaran` on(`pmb_pendaftaran`.`id_reg_pd` = `mpt_pmb`.`id_reg_pd`)) ORDER BY `j`.`nm_jur` ASC, `pmb_pendaftaran`.`asal_slta` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `t_kelas_dosen`
--
DROP TABLE IF EXISTS `t_kelas_dosen`;

CREATE ALGORITHM=UNDEFINED DEFINER=`wastudig`@`localhost` SQL SECURITY DEFINER VIEW `t_kelas_dosen`  AS SELECT `mata_kuliah`.`kode_mk` AS `kode_mk`, `dosen`.`nm_ptk` AS `nm_ptk`, `dosen`.`gelar` AS `gelar`, `wastu_kelas`.`nama_kelas` AS `nama_kelas`, `mata_kuliah`.`nm_mk` AS `nm_mk`, `jurusan`.`nm_jur` AS `nm_jur`, `public.sms`.`kode_prodi` AS `kode_prodi`, `mata_kuliah_kurikulum`.`smt` AS `smt`, `kelas_kuliah`.`sks_mk` AS `sks_mk`, `mata_kuliah`.`id_mk` AS `id_mk`, `kelas_kuliah`.`nm_kls` AS `nm_kls`, `dosen`.`id_ptk` AS `id_ptk`, `dosen`.`nidn` AS `nidn`, `kelas_kuliah`.`id_smt` AS `id_smt`, `wastu_ruang`.`nm_ruang` AS `nm_ruang`, `kelas_kuliah`.`id_kls` AS `id_kls` FROM (((((((((`kelas_kuliah` join `mata_kuliah` on(`kelas_kuliah`.`id_mk` = `mata_kuliah`.`id_mk`)) join `mata_kuliah_kurikulum` on(`mata_kuliah`.`id_mk` = `mata_kuliah_kurikulum`.`id_mk`)) join `wastu_kelas` on(`kelas_kuliah`.`nm_kls` = `wastu_kelas`.`id_kelas`)) join `ajar_dosen` on(`kelas_kuliah`.`id_kls` = `ajar_dosen`.`id_kls`)) join `dosen_pt` on(`ajar_dosen`.`id_reg_ptk` = `dosen_pt`.`id_reg_ptk`)) join `dosen` on(`dosen_pt`.`id_ptk` = `dosen`.`id_ptk`)) join `public.sms` on(`kelas_kuliah`.`id_sms` = `public.sms`.`id_sms`)) join `jurusan` on(`kelas_kuliah`.`id_sms` = `jurusan`.`id_jur`)) join `wastu_ruang` on(`kelas_kuliah`.`id_kls_pditt` = `wastu_ruang`.`id_ruang`))WITH LOCAL CHECK OPTION  ;

-- --------------------------------------------------------

--
-- Structure for view `t_krs_mhs`
--
DROP TABLE IF EXISTS `t_krs_mhs`;

CREATE ALGORITHM=UNDEFINED DEFINER=`wastudig`@`localhost` SQL SECURITY DEFINER VIEW `t_krs_mhs`  AS SELECT `krs_new`.`nipd` AS `nipd`, `mahasiswa`.`nm_pd` AS `nm_pd`, `krs_new`.`id_krs` AS `id_krs`, `krs_new`.`id_mk` AS `id_mk`, `mata_kuliah`.`kode_mk` AS `kode_mk`, `mata_kuliah`.`nm_mk` AS `nm_mk`, `krs_new`.`id_tahun_ajaran` AS `id_tahun_ajaran`, `krs_new`.`kode_kelas` AS `kode_kelas`, `krs_new`.`id_dosen` AS `id_dosen`, `krs_new`.`no_validasi` AS `no_validasi`, `krs_new`.`a_absen` AS `a_absen`, `krs_new`.`id_jurusan` AS `id_jurusan`, `mahasiswa_pt`.`id_kelas` AS `home_base`, `krs_new`.`id_kls` AS `id_kls`, `krs_new`.`tanggal_krs` AS `tanggal_krs` FROM (((`krs_new` join `mahasiswa_pt` on(`krs_new`.`nipd` = `mahasiswa_pt`.`nipd`)) join `mahasiswa` on(`mahasiswa_pt`.`id_pd` = `mahasiswa`.`id_pd`)) join `mata_kuliah` on(`krs_new`.`id_mk` = `mata_kuliah`.`id_mk`))WITH LOCAL CHECK OPTION  ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `wastu_cuti_detail`
--
ALTER TABLE `wastu_cuti_detail`
  ADD CONSTRAINT `cuti_cuti_detail` FOREIGN KEY (`id_cuti`) REFERENCES `wastu_cuti` (`id_cuti`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
