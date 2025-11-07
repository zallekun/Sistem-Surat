-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 15, 2025 at 12:42 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_surat`
--

-- --------------------------------------------------------

--
-- Table structure for table `approval_histories`
--

CREATE TABLE `approval_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `approvable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `approvable_id` bigint UNSIGNED NOT NULL,
  `action` enum('processed','approved_prodi','rejected_prodi','approved_fakultas','rejected_fakultas','surat_generated','printed','completed','rejected','reviewed','forwarded','signed','admin_change_status','admin_force_complete','admin_reopen') COLLATE utf8mb4_unicode_ci NOT NULL,
  `performed_by` bigint UNSIGNED NOT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `metadata` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `approval_histories`
--

INSERT INTO `approval_histories` (`id`, `approvable_type`, `approvable_id`, `action`, `performed_by`, `notes`, `metadata`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\PengajuanSurat', 3, 'approved_prodi', 10, NULL, NULL, '2025-09-28 22:43:07', '2025-09-28 22:43:07'),
(2, 'App\\Models\\PengajuanSurat', 4, 'processed', 9, NULL, NULL, '2025-09-21 03:43:54', '2025-09-21 03:43:54'),
(3, 'App\\Models\\PengajuanSurat', 4, 'approved_prodi', 9, NULL, NULL, '2025-09-29 15:50:23', '2025-09-29 15:50:23'),
(4, 'App\\Models\\PengajuanSurat', 5, 'processed', 9, NULL, NULL, '2025-09-21 20:43:27', '2025-09-21 20:43:27'),
(5, 'App\\Models\\PengajuanSurat', 6, 'processed', 9, NULL, NULL, '2025-09-19 05:14:43', '2025-09-19 05:14:43'),
(6, 'App\\Models\\PengajuanSurat', 7, 'processed', 9, NULL, NULL, '2025-09-24 21:28:42', '2025-09-24 21:28:42'),
(7, 'App\\Models\\PengajuanSurat', 7, 'approved_prodi', 9, NULL, NULL, '2025-09-29 17:17:35', '2025-09-29 17:17:35'),
(8, 'App\\Models\\PengajuanSurat', 7, 'printed', 8, NULL, NULL, '2025-09-29 17:52:07', '2025-09-29 17:52:07'),
(9, 'App\\Models\\PengajuanSurat', 8, 'processed', 9, NULL, NULL, '2025-09-21 05:58:05', '2025-09-21 05:58:05'),
(10, 'App\\Models\\PengajuanSurat', 9, 'processed', 9, NULL, NULL, '2025-09-22 01:02:30', '2025-09-22 01:02:30'),
(11, 'App\\Models\\PengajuanSurat', 10, 'processed', 9, NULL, NULL, '2025-09-22 21:55:04', '2025-09-22 21:55:04'),
(12, 'App\\Models\\PengajuanSurat', 10, 'approved_prodi', 9, NULL, NULL, '2025-09-29 15:50:39', '2025-09-29 15:50:39'),
(13, 'App\\Models\\PengajuanSurat', 18, 'approved_prodi', 9, NULL, NULL, '2025-09-23 20:39:43', '2025-09-23 20:39:43'),
(14, 'App\\Models\\PengajuanSurat', 19, 'processed', 9, NULL, NULL, '2025-09-24 19:48:50', '2025-09-24 19:48:50'),
(15, 'App\\Models\\PengajuanSurat', 21, 'approved_prodi', 9, NULL, NULL, '2025-09-25 00:05:45', '2025-09-25 00:05:45'),
(16, 'App\\Models\\PengajuanSurat', 21, 'printed', 8, NULL, NULL, '2025-09-25 07:33:55', '2025-09-25 07:33:55'),
(17, 'App\\Models\\PengajuanSurat', 22, 'approved_prodi', 9, NULL, NULL, '2025-09-25 00:52:51', '2025-09-25 00:52:51'),
(18, 'App\\Models\\PengajuanSurat', 22, 'printed', 8, NULL, NULL, '2025-09-25 07:32:17', '2025-09-25 07:32:17'),
(19, 'App\\Models\\PengajuanSurat', 23, 'approved_prodi', 9, NULL, NULL, '2025-09-25 08:23:13', '2025-09-25 08:23:13'),
(20, 'App\\Models\\PengajuanSurat', 23, 'printed', 8, NULL, NULL, '2025-09-25 08:25:33', '2025-09-25 08:25:33'),
(21, 'App\\Models\\PengajuanSurat', 23, 'completed', 8, NULL, NULL, '2025-09-25 10:09:38', '2025-09-25 10:09:38'),
(22, 'App\\Models\\PengajuanSurat', 24, 'approved_prodi', 9, NULL, NULL, '2025-09-25 08:36:45', '2025-09-25 08:36:45'),
(23, 'App\\Models\\PengajuanSurat', 24, 'printed', 8, NULL, NULL, '2025-09-25 08:37:06', '2025-09-25 08:37:06'),
(24, 'App\\Models\\PengajuanSurat', 24, 'completed', 8, NULL, NULL, '2025-09-25 08:42:01', '2025-09-25 08:42:01'),
(25, 'App\\Models\\PengajuanSurat', 25, 'approved_prodi', 9, NULL, NULL, '2025-09-25 17:50:21', '2025-09-25 17:50:21'),
(26, 'App\\Models\\PengajuanSurat', 25, 'printed', 8, NULL, NULL, '2025-09-25 17:57:22', '2025-09-25 17:57:22'),
(27, 'App\\Models\\PengajuanSurat', 25, 'completed', 8, NULL, NULL, '2025-09-25 18:04:34', '2025-09-25 18:04:34'),
(28, 'App\\Models\\PengajuanSurat', 26, 'approved_prodi', 9, NULL, NULL, '2025-09-25 18:09:23', '2025-09-25 18:09:23'),
(29, 'App\\Models\\PengajuanSurat', 26, 'printed', 8, NULL, NULL, '2025-09-25 18:09:42', '2025-09-25 18:09:42'),
(30, 'App\\Models\\PengajuanSurat', 26, 'completed', 8, NULL, NULL, '2025-09-25 18:10:14', '2025-09-25 18:10:14'),
(31, 'App\\Models\\PengajuanSurat', 27, 'approved_prodi', 9, NULL, NULL, '2025-09-25 18:18:13', '2025-09-25 18:18:13'),
(32, 'App\\Models\\PengajuanSurat', 27, 'printed', 8, NULL, NULL, '2025-09-25 18:18:47', '2025-09-25 18:18:47'),
(33, 'App\\Models\\PengajuanSurat', 27, 'completed', 8, NULL, NULL, '2025-09-26 00:24:46', '2025-09-26 00:24:46'),
(34, 'App\\Models\\PengajuanSurat', 28, 'approved_prodi', 9, NULL, NULL, '2025-09-26 01:11:53', '2025-09-26 01:11:53'),
(35, 'App\\Models\\PengajuanSurat', 28, 'printed', 8, NULL, NULL, '2025-09-26 01:12:53', '2025-09-26 01:12:53'),
(36, 'App\\Models\\PengajuanSurat', 28, 'completed', 8, NULL, NULL, '2025-09-26 01:13:50', '2025-09-26 01:13:50'),
(37, 'App\\Models\\PengajuanSurat', 29, 'approved_prodi', 9, NULL, NULL, '2025-09-29 17:16:45', '2025-09-29 17:16:45'),
(38, 'App\\Models\\PengajuanSurat', 30, 'approved_prodi', 10, NULL, NULL, '2025-09-28 22:38:58', '2025-09-28 22:38:58'),
(39, 'App\\Models\\PengajuanSurat', 31, 'approved_prodi', 10, NULL, NULL, '2025-09-26 21:13:23', '2025-09-26 21:13:23'),
(40, 'App\\Models\\PengajuanSurat', 10, 'approved_prodi', 9, 'Pengajuan disetujui oleh Priastu', NULL, '2025-10-01 01:59:08', '2025-10-01 01:59:08'),
(41, 'App\\Models\\PengajuanSurat', 31, 'approved_prodi', 10, 'Pengajuan disetujui oleh Roby', NULL, '2025-10-02 03:46:12', '2025-10-02 03:46:12'),
(42, 'App\\Models\\PengajuanSurat', 30, 'approved_prodi', 10, 'Pengajuan disetujui oleh Roby', NULL, '2025-10-02 03:46:23', '2025-10-02 03:46:23'),
(43, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from pending to completed: selesai', NULL, '2025-10-03 01:50:10', '2025-10-03 01:50:10'),
(44, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from completed to completed: selesai', NULL, '2025-10-03 01:50:11', '2025-10-03 01:50:11'),
(45, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from completed to completed: selesai', NULL, '2025-10-03 01:50:12', '2025-10-03 01:50:12'),
(46, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from completed to pending: tes', NULL, '2025-10-03 01:50:25', '2025-10-03 01:50:25'),
(47, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from pending to approved_prodi: tes', NULL, '2025-10-03 01:51:14', '2025-10-03 01:51:14'),
(48, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from approved_prodi to pending: tes', NULL, '2025-10-03 01:53:26', '2025-10-03 01:53:26'),
(49, 'App\\Models\\PengajuanSurat', 36, 'approved_prodi', 9, 'Pengajuan disetujui oleh Priastu', NULL, '2025-10-06 03:56:35', '2025-10-06 03:56:35'),
(50, 'App\\Models\\PengajuanSurat', 36, 'admin_change_status', 1, 'Admin change status from approved_prodi to pending: tesing', NULL, '2025-10-06 03:57:14', '2025-10-06 03:57:14');

-- --------------------------------------------------------

--
-- Table structure for table `audit_trails`
--

CREATE TABLE `audit_trails` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL,
  `old_data` json DEFAULT NULL,
  `new_data` json DEFAULT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_trails`
--

INSERT INTO `audit_trails` (`id`, `user_id`, `action`, `model_type`, `model_id`, `old_data`, `new_data`, `reason`, `ip_address`, `created_at`, `updated_at`) VALUES
(1, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"pending\"}', '{\"status\": \"completed\"}', 'selesai', '127.0.0.1', '2025-10-03 01:50:10', '2025-10-03 01:50:10'),
(2, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"completed\"}', '{\"status\": \"completed\"}', 'selesai', '127.0.0.1', '2025-10-03 01:50:11', '2025-10-03 01:50:11'),
(3, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"completed\"}', '{\"status\": \"completed\"}', 'selesai', '127.0.0.1', '2025-10-03 01:50:12', '2025-10-03 01:50:12'),
(4, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"completed\"}', '{\"status\": \"pending\"}', 'tes', '127.0.0.1', '2025-10-03 01:50:25', '2025-10-03 01:50:25'),
(5, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"pending\"}', '{\"status\": \"approved_prodi\"}', 'tes', '127.0.0.1', '2025-10-03 01:51:14', '2025-10-03 01:51:14'),
(6, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"approved_prodi\"}', '{\"status\": \"pending\"}', 'tes', '127.0.0.1', '2025-10-03 01:53:26', '2025-10-03 01:53:26'),
(7, 1, 'change_status', 'App\\Models\\PengajuanSurat', 36, '{\"status\": \"approved_prodi\"}', '{\"status\": \"pending\"}', 'tesing', '127.0.0.1', '2025-10-06 03:57:14', '2025-10-06 03:57:14');

-- --------------------------------------------------------

--
-- Table structure for table `barcode_signatures`
--

CREATE TABLE `barcode_signatures` (
  `id` bigint UNSIGNED NOT NULL,
  `fakultas_id` bigint UNSIGNED DEFAULT NULL,
  `pejabat_nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pejabat_nid` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pejabat_jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pejabat_pangkat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `barcode_signatures`
--

INSERT INTO `barcode_signatures` (`id`, `fakultas_id`, `pejabat_nama`, `pejabat_nid`, `pejabat_jabatan`, `pejabat_pangkat`, `barcode_path`, `is_active`, `description`, `created_at`, `updated_at`) VALUES
(1, 1, 'AGUS KOMARUDIN, S.Kom., M.T.', '4121 758 78', 'WAKIL DEKAN III', 'PENATA MUDA TK.I – III/B', 'barcode-signatures/test_barcode.png', 1, 'Test barcode for FSI UNJANI', '2025-09-24 06:18:30', '2025-09-24 06:18:30');

-- --------------------------------------------------------

--
-- Table structure for table `disposisi`
--

CREATE TABLE `disposisi` (
  `id` bigint UNSIGNED NOT NULL,
  `surat_id` bigint UNSIGNED NOT NULL,
  `dari_user` bigint UNSIGNED NOT NULL,
  `kepada_user` bigint UNSIGNED NOT NULL,
  `instruksi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `deadline` date DEFAULT NULL,
  `prioritas` enum('rendah','normal','tinggi','urgent') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `status` enum('pending','dibaca','diproses','selesai','ditolak') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `catatan` text COLLATE utf8mb4_unicode_ci,
  `tanggal_baca` timestamp NULL DEFAULT NULL,
  `tanggal_selesai` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `disposisi_paralel`
--

CREATE TABLE `disposisi_paralel` (
  `id` bigint UNSIGNED NOT NULL,
  `surat_id` bigint UNSIGNED NOT NULL,
  `dari_jabatan_id` bigint UNSIGNED NOT NULL,
  `kepada_jabatan_ids` json NOT NULL,
  `status_per_jabatan` json NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `dosen_wali`
--

CREATE TABLE `dosen_wali` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nid` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi_id` bigint UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen_wali`
--

INSERT INTO `dosen_wali` (`id`, `nama`, `nid`, `prodi_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Asep Id Hadiana, S.Si., M.Kom., Ph.D', '412180078', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(2, 'Rezki Yuniarti, S.Si, M.T.', '412174182', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(3, 'Prof. Dr. Heni Nurani Hartikayanti, SE., M.Si., Ak', '412119960', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(4, 'Dr. Esmeralda Contessa Djamal, S.T., MT', '412127670', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(5, 'Dr. Eddie Krishna Putra, Drs., M.T.', '412110561', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(6, 'Dr. Asep Najmurrokhman, S.T., M.T.', '412132571', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(7, 'Agus Komarudin, S.Kom, M.T.', '412175878', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(8, 'Yulison Herry Chrisnanto, S.T., M.T.', '412166863', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(9, 'Wina Witanti, S.T, M.T.', '412176273', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(10, 'Gunawan Abdillah, S.Si., M.Cs.', '412157175', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(11, 'Fatan Kasyidi, S.Kom., M.T.', '412100992', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(12, 'Herdi Ashaury, S.Kom., M.T', '412198688', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(13, 'Puspita Nurul Sabrina, S.Kom., M.T', '412190585', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(14, 'Fajri Rakhmat Umbara, S.T., M.T', '412185888', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(15, 'Ridwan Ilyas, S.Kom., M.T', '412182990', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(16, 'Melina, S.Si., M.Si.', '412100879', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(17, 'Edvin Ramadhan, S.Kom., M.T', '412105388', 3, 1, '2025-09-23 04:15:00', '2025-09-23 04:15:00'),
(18, 'Dr. Jasmansyah, Drs., M.Si.', '412114964', 1, 1, '2025-10-06 00:26:23', '2025-10-06 00:26:23'),
(19, 'Dr. Arie Hardian, S.Si., M.Si.', '412185787', 1, 1, '2025-10-06 00:32:15', '2025-10-06 00:32:15'),
(20, 'Dr. Anceu Murniati, S.Si., M.Si.', '412126369', 1, 1, '2025-10-06 00:32:34', '2025-10-06 00:32:34'),
(21, 'Dr. Yenny Febriani Yun, S.Si., M.Si.', '412126469', 1, 1, '2025-10-06 00:33:28', '2025-10-06 00:33:28'),
(22, 'Dr. Valentina Adimurti K. Dra., M.Si.', '412128864', 1, 1, '2025-10-06 00:33:44', '2025-10-06 00:33:44'),
(23, 'Dr. Lilis Siti Aisyah, S.Si., M.Si.', '412143169', 1, 1, '2025-10-06 00:34:19', '2025-10-06 00:34:19'),
(24, 'Dr. Hernandi Sujono, S.Si., MSi.', '412139370', 1, 1, '2025-10-06 00:34:38', '2025-10-06 00:34:38'),
(25, 'Dr. Trisna Yuliana, Dra., M.Si.', '412187064', 1, 1, '2025-10-06 00:35:13', '2025-10-06 00:35:13'),
(26, 'Dr. Dewi Meliati Agustini, S.Si., MSi.', '412152772', 1, 1, '2025-10-06 00:35:34', '2025-10-06 00:35:34'),
(27, 'Dr. Rahmaniar Mulyani, S.Si., MSi.', '412157080', 1, 1, '2025-10-06 00:35:50', '2025-10-06 00:35:50'),
(28, 'Dr. Anggi Suprabawati, S.Si., MSi.', '412179681', 1, 1, '2025-10-06 00:36:07', '2025-10-06 00:36:07'),
(29, 'Tacbir Hendro P., S.Si., M.T.', '412166969', 2, 1, '2025-10-06 03:51:39', '2025-10-06 03:51:39'),
(30, 'Irma Santikarama, S.Kom., M.T.', '412196490', 2, 1, '2025-10-06 03:52:09', '2025-10-06 03:52:09'),
(31, 'Sigit Anggoro, S.T., M.T.', '412103969', 2, 1, '2025-10-06 03:52:28', '2025-10-06 03:52:28'),
(32, 'Faiza Renaldi, S.T., M.Sc.', '412167079', 2, 1, '2025-10-06 03:52:45', '2025-10-06 03:52:45'),
(33, 'Dea Destiani, S.Kom., M.Kom.', '412112596', 2, 1, '2025-10-06 03:53:34', '2025-10-06 03:53:34');

-- --------------------------------------------------------

--
-- Table structure for table `fakultas`
--

CREATE TABLE `fakultas` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_fakultas` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_fakultas` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dekan_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wadek1_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wadek2_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `wadek3_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fakultas`
--

INSERT INTO `fakultas` (`id`, `nama_fakultas`, `kode_fakultas`, `dekan_id`, `wadek1_id`, `wadek2_id`, `wadek3_id`, `created_at`, `updated_at`) VALUES
(1, 'Fakultas Sains dan Informatika', 'FSI', NULL, NULL, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22');

-- --------------------------------------------------------

--
-- Table structure for table `jabatan`
--

CREATE TABLE `jabatan` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_jabatan` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_jabatan` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `level` int NOT NULL DEFAULT '0',
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `fakultas_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jabatan`
--

INSERT INTO `jabatan` (`id`, `nama_jabatan`, `kode_jabatan`, `deskripsi`, `level`, `prodi_id`, `fakultas_id`, `created_at`, `updated_at`) VALUES
(1, 'Dekan', 'DEKAN', 'Dekan Fakultas', 1, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(2, 'Wakil Dekan Bidang Akademik', 'WADEK1', 'Wakil Dekan Bidang Akademik', 2, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(3, 'Wakil Dekan Bidang Keuangan', 'WADEK2', 'Wakil Dekan Bidang Keuangan', 2, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(4, 'Wakil Dekan Bidang Kemahasiswaan', 'WADEK3', 'Wakil Dekan Bidang Kemahasiswaan', 2, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(5, 'Kepala Bagian TU', 'KABAG_TU', 'Kepala Bagian Tata Usaha', 3, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(6, 'Kepala Program Studi', 'KAPRODI', 'Kepala Program Studi', 3, 3, 1, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(7, 'Staff Fakultas', 'STAFF_FAK', 'Staff Administrasi Fakultas', 4, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(8, 'Staff Program Studi', 'STAFF_PRODI', 'Staff Administrasi Program Studi', 4, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(9, 'Administrator Sistem', 'ADMIN', 'Administrator Sistem', 0, NULL, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(10, 'Staff Prodi Informatika', 'STAFF_IF', 'Staff Program Studi Informatika', 4, 3, 1, '2025-09-17 21:06:31', '2025-09-17 21:06:31'),
(11, 'Staff Prodi Sistem Informasi', 'STAFF_SI', 'Staff Program Studi Sistem Informasi', 4, 2, 1, '2025-09-17 21:06:31', '2025-09-17 21:06:31');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_surat`
--

CREATE TABLE `jenis_surat` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_jenis` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_surat` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `template` text COLLATE utf8mb4_unicode_ci,
  `format_nomor` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jenis_surat`
--

INSERT INTO `jenis_surat` (`id`, `nama_jenis`, `kode_surat`, `template`, `format_nomor`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Surat Mahasiswa Aktif', 'MA', NULL, NULL, NULL, '2025-09-19 04:00:40', '2025-09-19 04:00:40'),
(2, 'Surat Kerja Praktek', 'KP', NULL, NULL, NULL, '2025-09-19 04:00:40', '2025-09-19 04:00:40'),
(3, 'Surat Tugas Akhir', 'TA', NULL, NULL, NULL, '2025-09-19 04:00:40', '2025-09-19 04:00:40'),
(4, 'Surat Keterangan Mahasiswa', 'SKM', NULL, NULL, NULL, '2025-09-19 04:00:40', '2025-09-19 04:00:40');

-- --------------------------------------------------------

--
-- Table structure for table `lampiran`
--

CREATE TABLE `lampiran` (
  `id` bigint UNSIGNED NOT NULL,
  `surat_id` bigint UNSIGNED NOT NULL,
  `nama_file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `path_file` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe_file` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ukuran_file` bigint NOT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `uploaded_by` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `aktivitas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_id` bigint UNSIGNED DEFAULT NULL,
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `method` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` bigint UNSIGNED NOT NULL,
  `nim` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi_id` bigint UNSIGNED NOT NULL,
  `status` enum('aktif','cuti','lulus','keluar') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'aktif',
  `angkatan` year DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `nim`, `nama`, `email`, `phone`, `prodi_id`, `status`, `angkatan`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, '2250231022', 'Syahrul Ramadhan', 'test@example.com', '081234567890', 2, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(2, '22222', 'zzzzz', 'lyzhamid@gmail.com', '+6285871247998', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(3, '2250081107', 'Rezal Suryadi Putra', 'suryadirezal@mail.com', '085871247998', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(4, '2250081077', 'Risma Andini Oktaviany', 'rismaandini@gmail.com', '081212840667', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(5, '2250081108', 'sandy', 'sandy@gmail.com', '089652', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(6, '22500811000', 'fauzan', 'fauzan@gmail.com', '0912752826', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(7, '2250081111', 'kairo', 'kairo@gmail.com', '085871247998', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(8, '2023001', 'Ahmad Fauzi', 'ahmad.fauzi@student.unjani.ac.id', '081234567001', 1, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(9, '2023002', 'Siti Nurhaliza', 'siti.nurhaliza@student.unjani.ac.id', '081234567002', 1, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(10, '2023003', 'Budi Pratama', 'budi.pratama@student.unjani.ac.id', '081234567003', 1, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(11, '2023004', 'Dewi Lestari', 'dewi.lestari@student.unjani.ac.id', '081234567004', 1, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(12, '2023005', 'Rizky Firmansyah', 'rizky.firmansyah@student.unjani.ac.id', '081234567005', 1, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(13, 'Ipsa veniam modi e', 'Y', 'duhunet@mailinator.com', '+1 (327) 316-7364', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(14, '2250089901', 'putra', 'gyhujozih@mailinator.com', '+1 (426) 591-4819', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(15, '2250089000', 'uhuy', 'voqumor@mailinator.com', '+1 (259) 617-7229', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(16, '2250081081', 'Rizal maulana', 'rizalmln@gmail.com', '081323044561', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(17, '2250088888', 'Blanditiis ex natus', 'hopyrowozu@mailinator.com', '+1 (507) 442-1213', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(18, '22500890998', 'Animi ut consequunt', 'muvuboru@mailinator.com', '+1 (478) 104-5445', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(19, 'Labore aut tenetur s', 'Quo ut natus illo qu', 'fagyxy@mailinator.com', '+1 (977) 936-6683', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(20, '22222222', 'Animi ad voluptatib', 'fepo@mailinator.com', '+1 (891) 357-9881', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(21, '225000000', 'Rezal', 'varisipuhu@mailinator.com', '+1 (383) 556-2038', 3, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(22, '22500811111', 'kepo', 'zimive@mailinator.com', '+1 (107) 487-6739', 2, 'aktif', NULL, '2025-09-29 22:33:09', '2025-09-29 22:33:09', NULL),
(23, '222222', 'Dolore nihil aliquip', 'xobymegade@mailinator.com', '+1 (944) 822-1011', 3, 'aktif', NULL, '2025-10-03 00:26:06', '2025-10-03 00:26:06', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2025_09_15_032630_create_fakultas_table', 1),
(2, '2025_09_15_032631_create_prodi_table', 1),
(3, '2025_09_15_032632_create_permission_tables', 1),
(4, '2025_09_15_032633_create_jabatan_table', 1),
(5, '2025_09_15_032634_create_users_table', 1),
(6, '2025_09_15_032714_create_jenis_surat_table', 1),
(7, '2025_09_15_032734_create_surat_table', 1),
(8, '2025_09_15_032744_create_status_surat_table', 1),
(9, '2025_09_15_032855_create_disposisi_table', 1),
(10, '2025_09_15_032908_create_tracking_table', 1),
(11, '2025_09_15_032918_create_template_surat_table', 1),
(12, '2025_09_15_032929_create_lampiran_table', 1),
(13, '2025_09_15_032939_create_notifications_table', 1),
(14, '2025_09_15_032951_create_log_aktivitas_table', 1),
(15, '2025_09_15_033002_create_settings_table', 1),
(16, '2025_09_15_072912_add_foreign_key_to_prodi_table', 1),
(17, '2025_09_15_120943_add_tujuan_jabatan_id_to_surat_table', 1),
(18, '2025_09_15_131410_increase_kode_status_length_in_status_surat_table', 1),
(19, '2025_09_16_062914_rename_warna_to_warna_status_in_status_surat_table', 1),
(20, '2025_09_16_070201_create_disposisi_paralel_table', 1),
(21, '2025_09_16_081928_add_prodi_fakultas_to_surat_table', 1),
(22, '2025_09_17_023724_create_status_histories_table', 2),
(23, '2025_09_18_140541_create_pengajuan_surats_table', 2),
(24, '2025_09_21_124412_add_approval_fields_to_pengajuan_surats_table', 3),
(26, '2025_09_22_142452_create__dosen__wali__table', 4),
(27, '2025_09_23_031405_add_prodi_fakultas_workflow_to_pengajuan_surats', 5),
(28, '2025_09_24_131826_create_barcode_signatures_table', 6),
(29, '2025_09_24_131826_create_surat_generated_table', 7),
(30, '2025_09_25_094010_add_columns_to_pengajuan_surats', 7),
(31, '2025_09_25_094026_add_signed_url_to_surat_generated', 7),
(32, '2025_09_25_094050_create_tracking_histories_table', 7),
(33, '2025_09_25_094556_update_status_enum_pengajuan_surats', 8),
(34, '2025_09_25_094739_add_new_fields_to_surat_generated_table', 9),
(35, '2025_09_26_100616_add_surat_pengantar_fields_to_pengajuan_surats', 10),
(36, '2025_09_30_052624_create_mahasiswa_table', 11),
(37, '2025_09_30_060000_create_approval_histories_table', 12),
(38, '2025_09_30_123808_add_soft_deletes_to_pengajuan_surats', 13),
(39, '2025_09_30_131426_create_audit_trails_table', 14),
(40, '2025_10_03_083606_alter_action_enum_in_approval_histories_table', 15);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(3, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 4),
(3, 'App\\Models\\User', 5),
(4, 'App\\Models\\User', 6),
(5, 'App\\Models\\User', 7),
(6, 'App\\Models\\User', 8),
(7, 'App\\Models\\User', 9),
(7, 'App\\Models\\User', 10),
(7, 'App\\Models\\User', 11),
(6, 'App\\Models\\User', 12),
(7, 'App\\Models\\User', 13);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_at` timestamp NULL DEFAULT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `type`, `title`, `message`, `data`, `is_read`, `read_at`, `url`, `created_at`, `updated_at`) VALUES
(1, 8, 'new_surat', 'Kerja Praktik', 'Surat baru dengan perihal \"Kerja Praktik\" menunggu verifikasi Anda.', '{\"link\": \"http://localhost:8000/staff/surat/8\", \"type\": \"new_surat\", \"message\": \"Surat baru dengan perihal \\\"Kerja Praktik\\\" menunggu verifikasi Anda.\", \"perihal\": \"Kerja Praktik\", \"surat_id\": 8, \"nomor_surat\": \"2025/FSI/IF/001\"}', 0, NULL, 'http://localhost:8000/staff/surat/8', '2025-09-16 10:44:40', '2025-09-16 10:44:40'),
(2, 8, 'new_surat', 'Tugas Akhir 1', 'Surat baru dengan perihal \"Tugas Akhir 1\" menunggu verifikasi Anda.', '{\"link\": \"http://localhost:8000/staff/surat/10\", \"type\": \"new_surat\", \"message\": \"Surat baru dengan perihal \\\"Tugas Akhir 1\\\" menunggu verifikasi Anda.\", \"perihal\": \"Tugas Akhir 1\", \"surat_id\": 10, \"nomor_surat\": \"2025/FSI/IF/002\"}', 0, NULL, 'http://localhost:8000/staff/surat/10', '2025-09-17 09:44:28', '2025-09-17 09:44:28');

-- --------------------------------------------------------

--
-- Table structure for table `pengajuan_surats`
--

CREATE TABLE `pengajuan_surats` (
  `id` bigint UNSIGNED NOT NULL,
  `mahasiswa_id` bigint UNSIGNED NOT NULL,
  `tracking_token` varchar(32) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nim` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_mahasiswa` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prodi_id` bigint UNSIGNED NOT NULL,
  `jenis_surat_id` bigint UNSIGNED NOT NULL,
  `keperluan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `additional_data` json DEFAULT NULL,
  `surat_data` json DEFAULT NULL,
  `status` enum('pending','processed','approved_prodi','rejected_prodi','approved_fakultas','rejected_fakultas','sedang_ditandatangani','completed','rejected','submitted','pengantar_generated') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `surat_id` bigint UNSIGNED DEFAULT NULL,
  `surat_generated_id` bigint UNSIGNED DEFAULT NULL,
  `surat_pengantar_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `surat_pengantar_nomor` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `surat_pengantar_generated_at` timestamp NULL DEFAULT NULL,
  `surat_pengantar_generated_by` bigint UNSIGNED DEFAULT NULL,
  `ttd_kaprodi_image` text COLLATE utf8mb4_unicode_ci COMMENT 'Base64 atau URL gambar TTD Kaprodi',
  `nota_dinas_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processed_by` bigint UNSIGNED DEFAULT NULL,
  `approved_by` bigint UNSIGNED DEFAULT NULL,
  `rejected_by` bigint UNSIGNED DEFAULT NULL,
  `processed_at` timestamp NULL DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `approved_by_prodi` bigint UNSIGNED DEFAULT NULL,
  `approved_at_prodi` timestamp NULL DEFAULT NULL,
  `rejected_by_prodi` bigint UNSIGNED DEFAULT NULL,
  `rejected_at_prodi` timestamp NULL DEFAULT NULL,
  `rejection_reason_prodi` text COLLATE utf8mb4_unicode_ci,
  `approved_by_fakultas` bigint UNSIGNED DEFAULT NULL,
  `approved_at_fakultas` timestamp NULL DEFAULT NULL,
  `rejected_by_fakultas` bigint UNSIGNED DEFAULT NULL,
  `rejected_at_fakultas` timestamp NULL DEFAULT NULL,
  `rejection_reason_fakultas` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `printed_at` timestamp NULL DEFAULT NULL,
  `printed_by` bigint UNSIGNED DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `completed_by` bigint UNSIGNED DEFAULT NULL,
  `direct_to_fakultas` tinyint(1) NOT NULL DEFAULT '0',
  `rejected_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengajuan_surats`
--

INSERT INTO `pengajuan_surats` (`id`, `mahasiswa_id`, `tracking_token`, `nim`, `nama_mahasiswa`, `email`, `phone`, `prodi_id`, `jenis_surat_id`, `keperluan`, `additional_data`, `surat_data`, `status`, `surat_id`, `surat_generated_id`, `surat_pengantar_url`, `surat_pengantar_nomor`, `surat_pengantar_generated_at`, `surat_pengantar_generated_by`, `ttd_kaprodi_image`, `nota_dinas_number`, `processed_by`, `approved_by`, `rejected_by`, `processed_at`, `approved_at`, `approved_by_prodi`, `approved_at_prodi`, `rejected_by_prodi`, `rejected_at_prodi`, `rejection_reason_prodi`, `approved_by_fakultas`, `approved_at_fakultas`, `rejected_by_fakultas`, `rejected_at_fakultas`, `rejection_reason_fakultas`, `notes`, `printed_at`, `printed_by`, `completed_at`, `completed_by`, `direct_to_fakultas`, `rejected_at`, `rejection_reason`, `created_at`, `updated_at`, `deleted_at`) VALUES
(3, 1, 'TRK-TEST001', '2250231022', 'Syahrul Ramadhan', 'test@example.com', '081234567890', 2, 1, 'Untuk keperluan test sistem', '{\"semester\": \"7\", \"orang_tua\": {\"nama\": \"Subari\", \"pekerjaan\": \"Pensiunan\", \"tempat_lahir\": \"Cimahi\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'approved_prodi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10, '2025-09-29 23:09:52', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-19 04:07:56', '2025-09-29 23:09:58', NULL),
(4, 2, 'TRK-A6C2BCDD', '22222', 'zzzzz', 'lyzhamid@gmail.com', '+6285871247998', 3, 2, 'ss', '[]', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-21 03:43:54', NULL, 9, '2025-09-29 15:50:23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-19 04:30:53', '2025-09-29 15:54:50', NULL),
(5, 3, 'TRK-1891CB3D', '2250081107', 'Rezal Suryadi Putra', 'suryadirezal@mail.com', '085871247998', 3, 1, '111', '[]', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-21 20:43:27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-19 05:09:13', '2025-09-29 15:10:03', NULL),
(6, 3, 'TRK-36064A72', '2250081107', 'Rezal Suryadi Putra', 'suryadirezal@gmail.com', '085871247998', 3, 1, 'kantor', '[]', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-19 05:14:43', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-19 05:13:26', '2025-09-29 15:10:03', NULL),
(7, 4, 'TRK-D18F634E', '2250081077', 'Risma Andini Oktaviany', 'rismaandini@gmail.com', '081212840667', 3, 1, 'Kantor', '{\"semester\": \"7\", \"orang_tua\": {\"nip\": \"1000138475321\", \"nama\": \"Abdurahman\", \"jabatan\": \"Kepala Officer\", \"pekerjaan\": \"BUMN\", \"alamat_rumah\": \"Gg Nusa Indah 1 rt 001/rw 001\", \"tempat_lahir\": \"Cianjur\", \"tanggal_lahir\": \"1978-10-31\", \"alamat_instansi\": \"JasaMarga\", \"pangkat_golongan\": \"II\", \"pendidikan_terakhir\": \"S1\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'sedang_ditandatangani', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-24 21:28:42', NULL, 9, '2025-09-29 17:17:35', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-29 17:52:07', 8, NULL, NULL, 0, NULL, NULL, '2025-09-19 06:44:29', '2025-09-29 17:52:07', NULL),
(8, 5, 'TRK-86FDADCC', '2250081108', 'sandy', 'sandy@gmail.com', '089652', 3, 1, 'magang', '{\"semester\": \"7\", \"orang_tua\": {\"nip\": \"877777\", \"nama\": \"bapak sandy\", \"jabatan\": \"bintang 1\", \"pekerjaan\": \"TNI/POLRI\", \"alamat_rumah\": \"Garut\", \"tempat_lahir\": \"indonesia\", \"tanggal_lahir\": \"1999-02-20\", \"alamat_instansi\": \"Jakarta\", \"pangkat_golongan\": \"II\", \"pendidikan_terakhir\": \"S2\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-21 05:58:05', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-20 22:44:23', '2025-09-29 15:10:03', NULL),
(9, 6, 'TRK-6E1C87CD', '22500811000', 'fauzan', 'fauzan@gmail.com', '0912752826', 3, 1, 'magang', '{\"semester\": \"7\", \"orang_tua\": {\"nip\": \"92827252\", \"nama\": \"bapak fauzan1\", \"jabatan\": \"BOS\", \"pekerjaan\": \"TNI/POLRI\", \"alamat_rumah\": \"indo\", \"tempat_lahir\": \"indonesia\", \"tanggal_lahir\": \"2000-02-20\", \"alamat_instansi\": \"indo\", \"pangkat_golongan\": \"II\", \"pendidikan_terakhir\": \"S3\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'completed', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-22 01:02:30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-22 00:48:57', '2025-09-24 17:18:11', NULL),
(10, 7, 'TRK-C0D9DB1B', '2250081111', 'kairo', 'kairo@gmail.com', '085871247998', 3, 1, 'MBKM', '{\"semester\": \"7\", \"orang_tua\": {\"nip\": \"1\", \"nama\": \"suryawan\", \"jabatan\": \"bos\", \"pekerjaan\": \"Karyawan Swasta\", \"alamat_rumah\": \"indo\", \"tempat_lahir\": \"indo\", \"tanggal_lahir\": \"1999-02-20\", \"alamat_instansi\": \"indo\", \"pangkat_golongan\": \"1\", \"pendidikan_terakhir\": \"S3\"}, \"dosen_wali\": {\"nid\": \"412185888\", \"nama\": \"Fajri Rakhmat Umbara, S.T., M.T\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'approved_prodi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-22 21:55:04', NULL, 9, '2025-10-01 01:59:08', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-22 21:13:14', '2025-10-01 01:59:08', NULL),
(11, 8, 'TRK-TDIDWISS', '2023001', 'Ahmad Fauzi', 'ahmad.fauzi@student.unjani.ac.id', '081234567001', 1, 1, 'Beasiswa Dikti', '{\"nip_ortu\": \"197505151999031001\", \"semester\": \"Genap\", \"pangkat_ortu\": \"Pembina IV/a\", \"instansi_ortu\": \"Kementerian Pendidikan\", \"nama_orang_tua\": \"Budi Santoso\", \"pekerjaan_ortu\": \"PNS\", \"tahun_akademik\": \"2024/2025\", \"alamat_rumah_ortu\": \"Jl. Merdeka No. 123 Bandung\", \"tempat_lahir_ortu\": \"Jakarta\", \"alamat_kantor_ortu\": \"Jl. Sudirman No. 1 Jakarta\", \"tanggal_lahir_ortu\": \"15-05-1975\"}', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-18 02:49:37', '2025-09-23 02:49:37', NULL),
(12, 9, 'TRK-X3EXHRZU', '2023002', 'Siti Nurhaliza', 'siti.nurhaliza@student.unjani.ac.id', '081234567002', 1, 1, 'Tunjangan Keluarga', '{\"nip_ortu\": \"197008201995031002\", \"semester\": \"Ganjil\", \"pangkat_ortu\": \"Penata III/c\", \"instansi_ortu\": \"Kodam III Siliwangi\", \"nama_orang_tua\": \"Hasan Basri\", \"pekerjaan_ortu\": \"TNI\", \"tahun_akademik\": \"2024/2025\", \"alamat_rumah_ortu\": \"Komplek TNI Blok A No. 15\", \"tempat_lahir_ortu\": \"Bandung\", \"alamat_kantor_ortu\": \"Jl. Aceh No. 50 Bandung\", \"tanggal_lahir_ortu\": \"20-08-1970\"}', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-18 02:49:37', '2025-09-23 02:49:37', NULL),
(15, 10, 'TRK-SES4LLQB', '2023003', 'Budi Pratama', 'budi.pratama@student.unjani.ac.id', '081234567003', 1, 1, 'Asuransi Kesehatan', '{\"semester\": \"Genap\", \"instansi_ortu\": \"PT. Maju Jaya\", \"nama_orang_tua\": \"Agus Suryanto\", \"pekerjaan_ortu\": \"Wiraswasta\", \"tahun_akademik\": \"2024/2025\", \"alamat_rumah_ortu\": \"Perumahan Griya Asri No. 45\", \"tempat_lahir_ortu\": \"Surabaya\", \"alamat_kantor_ortu\": \"Jl. Industri No. 88 Cimahi\", \"tanggal_lahir_ortu\": \"10-03-1968\"}', NULL, 'completed', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-21 02:52:48', '2025-09-24 21:35:35', NULL),
(16, 11, 'TRK-2CQXZMUY', '2023004', 'Dewi Lestari', 'dewi.lestari@student.unjani.ac.id', '081234567004', 1, 1, 'Beasiswa Bank BRI', '{\"nip_ortu\": \"197212251998031003\", \"semester\": \"Ganjil\", \"pangkat_ortu\": \"Penata Muda III/a\", \"instansi_ortu\": \"SMA Negeri 1 Cimahi\", \"nama_orang_tua\": \"Sutrisno\", \"pekerjaan_ortu\": \"Guru\", \"tahun_akademik\": \"2024/2025\", \"alamat_rumah_ortu\": \"Jl. Cihanjuang No. 78 Cimahi\", \"tempat_lahir_ortu\": \"Yogyakarta\", \"alamat_kantor_ortu\": \"Jl. Pendidikan No. 10 Cimahi\", \"tanggal_lahir_ortu\": \"25-12-1972\"}', NULL, 'completed', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-22 02:52:48', '2025-09-24 17:30:44', NULL),
(17, 12, 'TRK-BLGPQENM', '2023005', 'Rizky Firmansyah', 'rizky.firmansyah@student.unjani.ac.id', '081234567005', 1, 1, 'KIP Kuliah', '{\"semester\": \"Genap\", \"nama_orang_tua\": \"Dadang Hermawan\", \"pekerjaan_ortu\": \"Petani\", \"tahun_akademik\": \"2024/2025\", \"alamat_rumah_ortu\": \"Desa Sukamaju RT 03/05 Garut\", \"tempat_lahir_ortu\": \"Garut\", \"tanggal_lahir_ortu\": \"15-07-1969\"}', NULL, 'completed', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-19 02:52:48', '2025-09-24 21:36:19', NULL),
(18, 13, 'TRK-99073030', 'Ipsa veniam modi e', 'Y', 'duhunet@mailinator.com', '+1 (327) 316-7364', 3, 1, 'Vel rerum incidunt', '{\"semester\": \"7\", \"orang_tua\": {\"nip\": \"Molestias cum ex ani\", \"nama\": \"Ipsa laborum Quisq\", \"jabatan\": \"Delectus perspiciat\", \"pekerjaan\": \"Karyawan Swasta\", \"alamat_rumah\": \"Numquam ad laudantiu\", \"tempat_lahir\": \"Maxime animi molest\", \"tanggal_lahir\": \"1988-08-23\", \"alamat_instansi\": \"Et nulla sunt aute a\", \"pangkat_golongan\": \"Reiciendis reprehend\", \"pendidikan_terakhir\": \"D3\"}, \"dosen_wali\": {\"nid\": \"412174182\", \"nama\": \"Rezki Yuniarti, S.Si, M.T.\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'completed', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-23 20:39:43', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-23 04:26:14', '2025-09-24 16:42:49', NULL),
(19, 14, 'TRK-A14A438F', '2250089901', 'putra', 'gyhujozih@mailinator.com', '+1 (426) 591-4819', 3, 1, 'Deserunt duis offici', '{\"semester\": \"7\", \"orang_tua\": {\"nip\": \"Proident iure conse\", \"nama\": \"Voluptate ad et sint\", \"jabatan\": \"Quis doloremque accu\", \"pekerjaan\": \"Dosen\", \"alamat_rumah\": \"Ea porro veritatis f\", \"tempat_lahir\": \"Corrupti Nam ducimu\", \"tanggal_lahir\": \"2025-08-07\", \"alamat_instansi\": \"Ipsum quia quis eaq\", \"pangkat_golongan\": \"Beatae est architect\", \"pendidikan_terakhir\": \"SMP\"}, \"dosen_wali\": {\"nid\": \"412185888\", \"nama\": \"Fajri Rakhmat Umbara, S.T., M.T\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'completed', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, NULL, NULL, '2025-09-24 19:48:50', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-24 18:48:42', '2025-09-24 20:59:26', NULL),
(21, 15, 'TRK-7B8EE4AA', '2250089000', 'uhuy', 'voqumor@mailinator.com', '+1 (259) 617-7229', 3, 1, 'Perspiciatis facili', '{\"semester\": \"14\", \"orang_tua\": {\"nip\": \"Quibusdam ea quis es\", \"nama\": \"Omnis praesentium pr\", \"jabatan\": \"Cum nisi nostrud ips\", \"pekerjaan\": \"Bidan\", \"alamat_rumah\": \"Dignissimos rerum te\", \"tempat_lahir\": \"Accusantium est ut r\", \"tanggal_lahir\": \"2004-06-15\", \"alamat_instansi\": \"Adipisci soluta quas\", \"pangkat_golongan\": \"Nam quam quaerat eum\", \"pendidikan_terakhir\": \"SMA/SMK\"}, \"dosen_wali\": {\"nid\": \"412182990\", \"nama\": \"Ridwan Ilyas, S.Kom., M.T\"}, \"tahun_akademik\": \"2025/2025\"}', NULL, 'sedang_ditandatangani', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 00:05:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 07:33:55', 8, NULL, NULL, 0, NULL, NULL, '2025-09-24 23:06:39', '2025-09-25 07:33:55', NULL),
(22, 16, 'TRK-209189D8', '2250081081', 'Rizal maulana', 'rizalmln@gmail.com', '081323044561', 3, 1, 'naon', '{\"semester\": \"5\", \"orang_tua\": {\"nip\": \"-\", \"nama\": \"Muhlisin\", \"jabatan\": \"bos besar\", \"pekerjaan\": \"TNI/POLRI\", \"alamat_rumah\": \"ciamis\", \"tempat_lahir\": \"Ciamis\", \"tanggal_lahir\": \"1985-12-25\", \"alamat_instansi\": \"Bandung Barat, Ngamorah\", \"pangkat_golongan\": \"-\", \"pendidikan_terakhir\": \"S3\"}, \"dosen_wali\": {\"nid\": \"412176273\", \"nama\": \"Wina Witanti, S.T, M.T.\"}, \"tahun_akademik\": \"2024/2025\"}', '{\"nomor_surat\": \"P/009/FSI-UNJANI/IX/2025\", \"edited_fields\": [], \"penandatangan\": {\"nid\": \"4121 758 7\", \"nama\": \"AGUS KOMARUDIN, S.Kom., M.T.\", \"jabatan\": \"WAKIL DEKAN III FAKULTAS SAINS DAN INFORMATIKA UNJANI\", \"pangkat\": \"PENATA MUDA TK.I – III/B\"}, \"tanggal_surat\": \"25 September 2025\", \"last_edited_at\": \"2025-09-25T14:32:12.741245Z\", \"last_edited_by\": 8}', 'completed', NULL, 15, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 00:52:51', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 07:32:17', 8, '2025-10-02 23:57:18', 8, 0, NULL, NULL, '2025-09-25 00:22:05', '2025-10-02 23:57:18', NULL),
(23, 17, 'SDGM6EJL-JVLUN3K4', '2250088888', 'Blanditiis ex natus', 'hopyrowozu@mailinator.com', '+1 (507) 442-1213', 3, 1, 'Velit delectus quas', '{\"semester\": \"10\", \"orang_tua\": {\"nip\": \"Qui labore cillum ne\", \"nama\": \"Est consequatur Rem\", \"jabatan\": \"Laborum Vel veniam\", \"pekerjaan\": \"PNS\", \"alamat_rumah\": \"Aut et a nostrum est\", \"tempat_lahir\": \"Cupiditate mollitia\", \"tanggal_lahir\": \"2002-07-10\", \"alamat_instansi\": \"Qui nihil voluptas i\", \"pangkat_golongan\": \"Sunt id asperiores\", \"pendidikan_terakhir\": \"D2\"}, \"dosen_wali\": {\"nid\": \"412119960\", \"nama\": \"Prof. Dr. Heni Nurani Hartikayanti, SE., M.Si., Ak\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'completed', NULL, 10, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 08:23:13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 08:25:33', 8, '2025-09-25 10:09:38', 8, 0, NULL, NULL, '2025-09-25 08:08:19', '2025-09-25 10:09:38', NULL),
(24, 18, 'PFGBOWTV-M1QOGW2F', '22500890998', 'Animi ut consequunt', 'muvuboru@mailinator.com', '+1 (478) 104-5445', 3, 1, 'Esse maiores volupt', '{\"semester\": \"1\", \"orang_tua\": {\"nip\": \"Et enim provident s\", \"nama\": \"Perspiciatis occaec\", \"jabatan\": \"Vero irure laborum\", \"pekerjaan\": \"Ibu Rumah Tangga\", \"alamat_rumah\": \"Officia ut ea repreh\", \"tempat_lahir\": \"Dolorum totam culpa\", \"tanggal_lahir\": \"2012-07-03\", \"alamat_instansi\": \"Voluptates assumenda\", \"pangkat_golongan\": \"Impedit aut qui ess\", \"pendidikan_terakhir\": \"SMA/SMK\"}, \"dosen_wali\": {\"nid\": \"412190585\", \"nama\": \"Puspita Nurul Sabrina, S.Kom., M.T\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'completed', NULL, 9, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 08:36:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 08:37:06', 8, '2025-09-25 08:42:01', 8, 0, NULL, NULL, '2025-09-25 08:36:24', '2025-09-25 08:42:01', NULL),
(25, 3, 'UAZVBAPH-F7KJIREQ', '2250081107', 'zale', 'hywe@mailinator.com', '+1 (221) 704-1036', 3, 2, 'Inventore cupidatat', '{\"semester\": \"7\", \"dosen_wali\": {\"nid\": \"412100992\", \"nama\": \"Fatan Kasyidi, S.Kom., M.T.\"}, \"kerja_praktek\": {\"mahasiswa_kp\": [{\"nim\": \"2250081109\", \"nama\": \"uhuy1\", \"prodi\": \"Informatika\"}, {\"nim\": \"2250081106\", \"nama\": \"uhuy2\", \"prodi\": \"Informatika\"}, {\"nim\": \"2250081105\", \"nama\": \"uhuy3\", \"prodi\": \"Informatika\"}, {\"nim\": \"2250081108\", \"nama\": \"uhuy4\", \"prodi\": \"Informatika\"}], \"periode_mulai\": \"2025-09-27\", \"nama_perusahaan\": \"Ea maiores corporis\", \"periode_selesai\": \"2025-10-27\", \"jumlah_mahasiswa\": \"4\", \"alamat_perusahaan\": \"Officiis excepteur m\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'completed', NULL, 11, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 17:50:21', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 17:57:22', 8, '2025-09-25 18:04:34', 8, 0, NULL, NULL, '2025-09-25 17:01:27', '2025-09-25 18:04:34', NULL),
(26, 19, 'QDCGMU7F-F5KV5QIY', 'Labore aut tenetur s', 'Quo ut natus illo qu', 'fagyxy@mailinator.com', '+1 (977) 936-6683', 3, 1, 'Mollitia ut deserunt', '{\"semester\": \"2\", \"orang_tua\": {\"nip\": \"Aliquid ab nostrum s\", \"nama\": \"Id reiciendis nulla\", \"jabatan\": \"Nobis quisquam illum\", \"pekerjaan\": \"Buruh\", \"alamat_rumah\": \"Perferendis autem do\", \"tempat_lahir\": \"Incidunt laboriosam\", \"tanggal_lahir\": \"2021-03-19\", \"alamat_instansi\": \"Laboris temporibus c\", \"pangkat_golongan\": \"Nulla aspernatur nis\", \"pendidikan_terakhir\": \"D2\"}, \"dosen_wali\": {\"nid\": \"412190585\", \"nama\": \"Puspita Nurul Sabrina, S.Kom., M.T\"}, \"tahun_akademik\": \"2024\"}', NULL, 'completed', NULL, 12, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 18:09:23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 18:09:42', 8, '2025-09-25 18:10:14', 8, 0, NULL, NULL, '2025-09-25 18:09:13', '2025-09-25 18:10:14', NULL),
(27, 20, '8OIMXVIO-JFTXKQBZ', '22222222', 'Animi ad voluptatib', 'fepo@mailinator.com', '+1 (891) 357-9881', 3, 2, 'Omnis iusto corporis', '{\"alamat\": null, \"semester\": \"5\", \"keperluan\": null, \"orang_tua\": [], \"dosen_wali\": {\"nid\": \"412174182\", \"nama\": \"Rezki Yuniarti, S.Si, M.T.\"}, \"kerja_praktek\": {\"mahasiswa_kp\": [{\"nim\": \"222222\", \"nama\": \"Animi ad voluptatib\", \"prodi\": \"Informatika\"}, {\"nim\": null, \"nama\": \"rezal\", \"prodi\": null}], \"periode_mulai\": \"2025-01-03\", \"nama_perusahaan\": \"Assumenda minus exer\", \"periode_selesai\": \"2026-01-16\", \"alamat_perusahaan\": \"Voluptatem mollit do\"}, \"tahun_akademik\": \"2024\"}', '{\"mahasiswa\": {\"nim\": \"22222222\", \"prodi\": \"Informatika\", \"nama_mahasiswa\": \"Animi ad voluptatib\"}, \"nomor_surat\": \"BI/002/FSI-UNJANI/IX/2025\", \"penandatangan\": {\"nid\": \"4121 758 78\", \"nama\": \"AGUS KOMARUDIN, S.Kom., M.T.\", \"jabatan\": \"WAKIL DEKAN III FAKULTAS SAINS DAN INFORMATIKA UNJANI\", \"pangkat\": \"PENATA MUDA TK.I – III/B\"}, \"tanggal_surat\": \"26 September 2025\", \"last_edited_at\": \"2025-09-26T01:18:42.252714Z\", \"last_edited_by\": 8, \"additional_data\": {\"alamat\": null, \"semester\": \"5\", \"keperluan\": null, \"orang_tua\": [], \"dosen_wali\": {\"nid\": \"412174182\", \"nama\": \"Rezki Yuniarti, S.Si, M.T.\"}, \"kerja_praktek\": {\"mahasiswa_kp\": [{\"nim\": \"222222\", \"nama\": \"Animi ad voluptatib\", \"prodi\": \"Informatika\"}, {\"nim\": null, \"nama\": \"rezal\", \"prodi\": null}], \"periode_mulai\": \"2025-01-03\", \"nama_perusahaan\": \"Assumenda minus exer\", \"periode_selesai\": \"2026-01-16\", \"alamat_perusahaan\": \"Voluptatem mollit do\"}, \"tahun_akademik\": \"2024\"}}', 'completed', NULL, 13, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-25 18:18:13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-25 18:18:47', 8, '2025-09-26 00:24:46', 8, 0, NULL, NULL, '2025-09-25 18:18:07', '2025-09-26 00:24:46', NULL),
(28, 21, 'KLVWG1NH-HMYWSTID', '225000000', 'Rezal', 'varisipuhu@mailinator.com', '+1 (383) 556-2038', 3, 1, 'Officia quis et quis', '{\"alamat\": null, \"semester\": \"2\", \"keperluan\": null, \"orang_tua\": {\"nip\": \"Aperiam eos nostrum\", \"nama\": \"Mollit nisi nihil pa\", \"pekerjaan\": \"Petani\", \"alamat_rumah\": \"Eveniet omnis id ra\", \"tempat_lahir\": \"Et cillum magna inci\", \"tanggal_lahir\": \"1999-10-05\", \"alamat_instansi\": \"Est est rerum id er\", \"pangkat_golongan\": \"Omnis laboriosam al\"}, \"dosen_wali\": {\"nid\": \"412127670\", \"nama\": \"Dr. Esmeralda Contessa Djamal, S.T., MT\"}, \"kerja_praktek\": [], \"tahun_akademik\": \"2024/2025\"}', '{\"mahasiswa\": {\"nim\": \"225000000\", \"prodi\": \"Informatika\", \"nama_mahasiswa\": \"Rezal\"}, \"nomor_surat\": \"P/012/FSI-UNJANI/IX/2025\", \"penandatangan\": {\"nid\": \"4121 758 78\", \"nama\": \"AGUS KOMARUDIN, S.Kom., M.T.\", \"jabatan\": \"WAKIL DEKAN III FAKULTAS SAINS DAN INFORMATIKA UNJANI\", \"pangkat\": \"PENATA MUDA TK.I – III/B\"}, \"tanggal_surat\": \"26 September 2025\", \"last_edited_at\": \"2025-09-26T08:12:47.426114Z\", \"last_edited_by\": 8, \"additional_data\": {\"alamat\": null, \"semester\": \"2\", \"keperluan\": null, \"orang_tua\": {\"nip\": \"Aperiam eos nostrum\", \"nama\": \"Mollit nisi nihil pa\", \"pekerjaan\": \"Petani\", \"alamat_rumah\": \"Eveniet omnis id ra\", \"tempat_lahir\": \"Et cillum magna inci\", \"tanggal_lahir\": \"1999-10-05\", \"alamat_instansi\": \"Est est rerum id er\", \"pangkat_golongan\": \"Omnis laboriosam al\"}, \"dosen_wali\": {\"nid\": \"412127670\", \"nama\": \"Dr. Esmeralda Contessa Djamal, S.T., MT\"}, \"kerja_praktek\": [], \"tahun_akademik\": \"2024/2025\"}}', 'completed', NULL, 14, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-09-26 01:11:53', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2025-09-26 01:12:53', 8, '2025-09-26 01:13:50', 8, 0, NULL, NULL, '2025-09-26 01:10:57', '2025-09-26 01:13:50', NULL);
INSERT INTO `pengajuan_surats` (`id`, `mahasiswa_id`, `tracking_token`, `nim`, `nama_mahasiswa`, `email`, `phone`, `prodi_id`, `jenis_surat_id`, `keperluan`, `additional_data`, `surat_data`, `status`, `surat_id`, `surat_generated_id`, `surat_pengantar_url`, `surat_pengantar_nomor`, `surat_pengantar_generated_at`, `surat_pengantar_generated_by`, `ttd_kaprodi_image`, `nota_dinas_number`, `processed_by`, `approved_by`, `rejected_by`, `processed_at`, `approved_at`, `approved_by_prodi`, `approved_at_prodi`, `rejected_by_prodi`, `rejected_at_prodi`, `rejection_reason_prodi`, `approved_by_fakultas`, `approved_at_fakultas`, `rejected_by_fakultas`, `rejected_at_fakultas`, `rejection_reason_fakultas`, `notes`, `printed_at`, `printed_by`, `completed_at`, `completed_by`, `direct_to_fakultas`, `rejected_at`, `rejection_reason`, `created_at`, `updated_at`, `deleted_at`) VALUES
(29, 21, 'NUO776GH-4Y6QYIV2', '225000000', 'test2', 'niwydob@mailinator.com', '+1 (557) 698-1975', 3, 2, 'Est porro minim volu', '{\"semester\": \"11\", \"dosen_wali\": {\"nid\": \"412198688\", \"nama\": \"Herdi Ashaury, S.Kom., M.T\"}, \"kerja_praktek\": {\"mahasiswa_kp\": [{\"nim\": \"225000000\", \"nama\": \"test2\", \"prodi\": \"Informatika\"}, {\"nim\": \"225000001\", \"nama\": \"test3\", \"prodi\": \"Informatika\"}], \"periode_mulai\": \"1986-02-12\", \"nama_perusahaan\": \"Do optio et provide\", \"periode_selesai\": \"2023-07-05\", \"jumlah_mahasiswa\": \"2\", \"alamat_perusahaan\": \"Nobis quisquam delec\"}, \"tahun_akademik\": \"2024/2025\"}', '{\"surat_pengantar\": {\"dari\": \"Ketua Program Studi Informatika\", \"kepada\": \"Wakil Dekan I FSI\", \"dasar_a\": \"Program Kerja Prodi Informatika 2025, tentang Kalender Kegiatan Akademik Unjani TA. 2024/2025.\", \"dasar_b\": \"Form pengajuan Pembuatan surat pengantar ke instansi/lembaga/perusahaan dari mahasiswa.\", \"dasar_c\": \"Memperhatikan saran, arahan dan pandangan dari pimpinan jurusan, berkaitan dengan kegiatan :\", \"nid_ttd\": \"412190585\", \"perihal\": \"Permohonan Pengantar Kerja Praktik\", \"kegiatan\": \"Pengumpulan data dan survey guna memenuhi tugas besar mata kuliah Kerja Praktik\", \"nama_ttd\": \"Puspita Nurul, S.Kom., M.T.\", \"unit_ttd\": \"Informatika\", \"nomor_nota\": \"001/SP-IF/IX/2025\", \"jabatan_ttd\": \"Ketua Prodi\", \"nama_instansi\": \"Do optio et provide\", \"mahasiswa_list\": [{\"nim\": \"225000000\", \"nama\": \"test2\"}, {\"nim\": \"225000001\", \"nama\": \"test3\"}], \"tempat_tanggal\": \"Cimahi, 29 September 2025\", \"alamat_instansi\": \"Nobis quisquam delec\"}}', 'approved_prodi', NULL, NULL, NULL, NULL, NULL, NULL, 'data:image/jpeg;base64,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', '001/SP-IF/IX/2025', NULL, NULL, NULL, NULL, NULL, 9, '2025-09-29 17:16:45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-26 01:16:25', '2025-09-29 17:16:45', NULL);
INSERT INTO `pengajuan_surats` (`id`, `mahasiswa_id`, `tracking_token`, `nim`, `nama_mahasiswa`, `email`, `phone`, `prodi_id`, `jenis_surat_id`, `keperluan`, `additional_data`, `surat_data`, `status`, `surat_id`, `surat_generated_id`, `surat_pengantar_url`, `surat_pengantar_nomor`, `surat_pengantar_generated_at`, `surat_pengantar_generated_by`, `ttd_kaprodi_image`, `nota_dinas_number`, `processed_by`, `approved_by`, `rejected_by`, `processed_at`, `approved_at`, `approved_by_prodi`, `approved_at_prodi`, `rejected_by_prodi`, `rejected_at_prodi`, `rejection_reason_prodi`, `approved_by_fakultas`, `approved_at_fakultas`, `rejected_by_fakultas`, `rejected_at_fakultas`, `rejection_reason_fakultas`, `notes`, `printed_at`, `printed_by`, `completed_at`, `completed_by`, `direct_to_fakultas`, `rejected_at`, `rejection_reason`, `created_at`, `updated_at`, `deleted_at`) VALUES
(30, 22, 'ZJYA46VF-MLXUAAFW', '22500811111', 'kepo', 'zimive@mailinator.com', '+1 (107) 487-6739', 2, 2, 'Dolore ex laboris op', '{\"semester\": \"12\", \"dosen_wali\": {\"nid\": \"123\", \"nama\": \"uhuy\"}, \"kerja_praktek\": {\"mahasiswa_kp\": [{\"nim\": \"22500811111\", \"nama\": \"kepo1\", \"prodi\": \"Sistem Informasi\"}, {\"nim\": \"22500811111\", \"nama\": \"kepo2\", \"prodi\": \"Sistem Informasi\"}], \"periode_mulai\": \"2025-06-15\", \"nama_perusahaan\": \"Dolorem fuga Vel al\", \"periode_selesai\": \"2025-09-04\", \"jumlah_mahasiswa\": \"2\", \"alamat_perusahaan\": \"Facilis et ipsam nis\"}, \"tahun_akademik\": \"2024/2025\"}', '{\"surat_pengantar\": {\"dari\": \"Ketua Program Studi Sistem Informasi\", \"kepada\": \"Wakil Dekan I FSI\", \"dasar_a\": \"Program Kerja Prodi Sistem Informasi 2025, tentang Kalender Kegiatan Akademik Unjani TA. 2024/2025.\", \"dasar_b\": \"Form pengajuan Pembuatan surat pengantar ke instansi/lembaga/perusahaan dari mahasiswa.\", \"dasar_c\": \"Memperhatikan saran, arahan dan pandangan dari pimpinan jurusan, berkaitan dengan kegiatan :\", \"nid_ttd\": \"412166969\", \"perihal\": \"Permohonan Pengantar Kerja Praktik\", \"kegiatan\": \"Pengumpulan data dan survey guna memenuhi tugas besar mata kuliah Kerja Praktik\", \"nama_ttd\": \"Taebir Hendro Pudjiantoro, S.Si., M.T\", \"unit_ttd\": \"Sistem Informasi\", \"nomor_nota\": \"002/SP-SI/IX/2025\", \"jabatan_ttd\": \"Ketua Prodi\", \"nama_instansi\": \"Dolorem fuga Vel al\", \"mahasiswa_list\": [{\"nim\": \"22500811111\", \"nama\": \"kepo1\"}, {\"nim\": \"22500811111\", \"nama\": \"kepo2\"}], \"tempat_tanggal\": \"Cimahi, 27 September 2025\", \"alamat_instansi\": \"Facilis et ipsam nis\"}}', 'approved_prodi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10, '2025-10-02 03:46:23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-26 04:19:34', '2025-10-02 03:46:23', NULL),
(31, 3, '6BH4LY9B-YOLN0EW2', '2250081107', 'rezal', 'suryadirrezal@gmail.com', '085871247998', 2, 2, 'kerja praktik', '{\"semester\": \"7\", \"dosen_wali\": {\"nid\": \"2222\", \"nama\": \"fajri\"}, \"kerja_praktek\": {\"mahasiswa_kp\": [{\"nim\": \"2250081107\", \"nama\": \"rezal\", \"prodi\": \"Sistem Informasi\"}], \"periode_mulai\": \"2025-09-20\", \"nama_perusahaan\": \"bca\", \"periode_selesai\": \"2025-10-20\", \"jumlah_mahasiswa\": \"1\", \"alamat_perusahaan\": \"Bandung Barat, Ngamorah\"}, \"tahun_akademik\": \"2024/2025\"}', NULL, 'approved_prodi', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 10, '2025-10-02 03:46:12', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-09-26 21:12:37', '2025-10-02 03:46:12', NULL),
(36, 23, 'NNERMTWV-3ELOUI0S', '222222', 'Dolore nihil aliquip', 'xobymegade@mailinator.com', '+1 (944) 822-1011', 3, 1, 'Lorem consequatur C', '{\"semester\": \"6\", \"orang_tua\": {\"nip\": \"Porro molestiae labo\", \"nama\": \"Eius error omnis non\", \"jabatan\": \"Eligendi eveniet al\", \"pekerjaan\": \"Nelayan\", \"alamat_rumah\": \"Suscipit enim porro\", \"tempat_lahir\": \"Dolorem voluptate de\", \"tanggal_lahir\": \"1991-09-01\", \"alamat_instansi\": \"Obcaecati sequi offi\", \"pangkat_golongan\": \"Sint incidunt cillu\", \"pendidikan_terakhir\": \"S1\"}, \"dosen_wali\": {\"nid\": \"412182990\", \"nama\": \"Ridwan Ilyas, S.Kom., M.T\"}, \"tahun_akademik\": \"2024\"}', NULL, 'pending', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 9, '2025-10-06 03:56:35', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0, NULL, NULL, '2025-10-03 00:26:06', '2025-10-06 03:57:14', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prodi`
--

CREATE TABLE `prodi` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_prodi` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_prodi` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fakultas_id` bigint UNSIGNED NOT NULL,
  `kaprodi_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prodi`
--

INSERT INTO `prodi` (`id`, `nama_prodi`, `kode_prodi`, `fakultas_id`, `kaprodi_id`, `created_at`, `updated_at`) VALUES
(1, 'Kimia S1', 'KIM', 1, NULL, '2025-09-16 10:40:22', '2025-10-06 00:27:11'),
(2, 'Sistem Informasi', 'SI', 1, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(3, 'Informatika', 'IF', 1, NULL, '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(6, 'Kimia S2', 'KIM2', 1, NULL, '2025-10-01 16:31:39', '2025-10-01 16:31:39');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `deskripsi`, `guard_name`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'Administrator sistem', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(2, 'dekan', 'Dekan Fakultas', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(3, 'wadek', 'Wakil Dekan', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(4, 'kabag_tu', 'Kepala Bagian Tata Usaha', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(5, 'kaprodi', 'Kepala Program Studi', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(6, 'staff_fakultas', 'Staff Fakultas', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(7, 'staff_prodi', 'Staff Program Studi', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22'),
(8, 'user', 'User biasa', 'web', '2025-09-16 10:40:22', '2025-09-16 10:40:22');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint UNSIGNED NOT NULL,
  `key` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `group` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `status_histories`
--

CREATE TABLE `status_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `surat_id` bigint UNSIGNED NOT NULL,
  `status_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `status_surat`
--

CREATE TABLE `status_surat` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `warna_status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `urutan` int NOT NULL DEFAULT '0',
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `status_surat`
--

INSERT INTO `status_surat` (`id`, `nama_status`, `kode_status`, `warna_status`, `urutan`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Draft', 'draft', '#6c757d', 1, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(2, 'Review Kaprodi', 'review_kaprodi', '#ffc107', 2, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(3, 'Revisi (opsional)', 'revisi_opsional', '#fd7e14', 3, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(4, 'Disetujui Kaprodi', 'disetujui_kaprodi', '#28a745', 4, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(5, 'Verifikasi Fakultas', 'verifikasi_fakultas', '#007bff', 5, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(6, 'Terverifikasi', 'terverifikasi', '#17a2b8', 6, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(7, 'Menunggu Disposisi', 'menunggu_disposisi', '#6f42c1', 7, NULL, '2025-09-16 10:40:24', '2025-09-16 10:40:24'),
(8, 'Disposisi', 'disposisi', '#6610f2', 8, NULL, '2025-09-16 10:40:25', '2025-09-16 10:40:25'),
(9, 'Menunggu TTD', 'menunggu_ttd', '#e83e8c', 9, NULL, '2025-09-16 10:40:25', '2025-09-16 10:40:25'),
(10, 'Selesai', 'selesai', '#28a745', 10, NULL, '2025-09-16 10:40:25', '2025-09-16 10:40:25'),
(11, 'Arsip', 'arsip', '#343a40', 11, NULL, '2025-09-16 10:40:25', '2025-09-16 10:40:25'),
(12, 'Ditolak Staff Fakultas', 'ditolak_fakultas', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(13, 'Review Rektor', 'review_rektor', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(14, 'Review Wakil Rektor 1', 'review_wr1', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(15, 'Review Wakil Rektor 2', 'review_wr2', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(16, 'Review Wakil Rektor 3', 'review_wr3', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(17, 'Review Dekan', 'review_dekan', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(18, 'Review Wakil Dekan 1', 'review_wd1', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(19, 'Review Wakil Dekan 2', 'review_wd2', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(20, 'Review Wakil Dekan 3', 'review_wd3', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(21, 'Review Kepala Bagian', 'review_kabag', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(22, 'Review Kepala Sub Bagian', 'review_kasubbag', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16'),
(23, 'Review Unit Umum', 'review_umum', NULL, 0, NULL, '2025-09-17 00:40:16', '2025-09-17 00:40:16');

-- --------------------------------------------------------

--
-- Table structure for table `surat`
--

CREATE TABLE `surat` (
  `id` bigint UNSIGNED NOT NULL,
  `nomor_surat` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_surat` date NOT NULL,
  `perihal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi_surat` text COLLATE utf8mb4_unicode_ci,
  `tipe_surat` enum('masuk','keluar') COLLATE utf8mb4_unicode_ci NOT NULL,
  `sifat_surat` enum('biasa','segera','sangat_segera','rahasia') COLLATE utf8mb4_unicode_ci NOT NULL,
  `lampiran` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `jenis_id` bigint UNSIGNED DEFAULT NULL,
  `status_id` bigint UNSIGNED DEFAULT NULL,
  `created_by` bigint UNSIGNED NOT NULL,
  `asal_surat` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nomor_surat_masuk` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_diterima` date DEFAULT NULL,
  `tembusan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_surat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_lampiran` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('draft','review','approved','rejected','sent','archived') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'draft',
  `tanggal_kirim` timestamp NULL DEFAULT NULL,
  `tanggal_arsip` timestamp NULL DEFAULT NULL,
  `updated_by` bigint UNSIGNED DEFAULT NULL,
  `deleted_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `tujuan_jabatan_id` bigint UNSIGNED DEFAULT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `fakultas_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `surat`
--

INSERT INTO `surat` (`id`, `nomor_surat`, `tanggal_surat`, `perihal`, `isi_surat`, `tipe_surat`, `sifat_surat`, `lampiran`, `keterangan`, `jenis_id`, `status_id`, `created_by`, `asal_surat`, `nomor_surat_masuk`, `tanggal_diterima`, `tembusan`, `file_surat`, `file_lampiran`, `status`, `tanggal_kirim`, `tanggal_arsip`, `updated_by`, `deleted_by`, `created_at`, `updated_at`, `deleted_at`, `tujuan_jabatan_id`, `prodi_id`, `fakultas_id`) VALUES
(1, '404/ABC/DEF/939', '1979-11-07', 'Surat Tes dari Prodi Informatika 1', 'Pariatur voluptates quidem exercitationem totam reprehenderit quo suscipit. Quaerat quas iste rem veritatis voluptatem ea. Quis atque rem consequatur ea. Natus est sunt ut est fuga. Et repudiandae voluptas harum cum sit eum perferendis eaque.', 'masuk', 'sangat_segera', 'totam.pdf', 'Consequatur maiores ratione porro veniam eligendi non qui.', NULL, 1, 9, NULL, NULL, NULL, NULL, 'surat_pdfs/4b12e3b7-64d6-3ff6-b9dd-7509916301cc.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, 3, 1),
(2, '520/ABC/DEF/724', '2001-09-27', 'Surat Tes dari Prodi Informatika 2', 'Doloremque quo amet sit minus. Sit dolorum voluptatem adipisci nihil error dignissimos. Tempora exercitationem ea magni laborum fuga voluptas. Adipisci alias minus vero rerum eligendi est aut.', 'masuk', 'sangat_segera', 'est.pdf', 'Veniam numquam sit voluptatum asperiores eligendi voluptatibus enim voluptatem.', NULL, 1, 9, NULL, NULL, NULL, NULL, 'surat_pdfs/91d84bb3-beb2-321f-9c3f-bc5af5849d04.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, 3, 1),
(3, '728/ABC/DEF/473', '1971-10-06', 'Surat Tes dari Prodi Informatika 3', 'Ullam omnis doloremque aliquid repellat consectetur et. Tempora quidem sit est harum sit. Cum quia doloribus nobis sapiente voluptas optio nihil.', 'masuk', 'biasa', 'asperiores.pdf', 'Numquam aut natus qui eveniet laudantium voluptatem.', NULL, 1, 9, NULL, NULL, NULL, NULL, 'surat_pdfs/071c2160-cddc-3a0e-9f2a-8b9d11052ba7.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, 3, 1),
(4, '819/ABC/DEF/551', '1975-07-04', 'Surat Tes dari Prodi Sistem Informasi 1', 'Qui porro vero nihil voluptates tempore expedita. Id et reiciendis molestiae non consequatur fuga tenetur minus. Eveniet autem facere quia. Non dolores deserunt qui saepe qui et. Quisquam incidunt commodi aliquid quo tenetur.', 'keluar', 'rahasia', 'optio.pdf', 'Recusandae et aliquid nihil vel doloremque.', NULL, 1, 10, NULL, NULL, NULL, NULL, 'surat_pdfs/4dda0ba7-105a-3d99-9bed-3c02a567f0b0.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, 2, 1),
(5, '380/ABC/DEF/250', '1973-01-13', 'Surat Tes dari Prodi Sistem Informasi 2', 'Earum aut totam voluptatibus autem. Doloremque et minus magni architecto tempore. Maiores libero ratione repudiandae consequatur quia perferendis.', 'masuk', 'biasa', 'error.pdf', 'Ab est voluptatibus voluptatem ut dolores nostrum et.', NULL, 1, 10, NULL, NULL, NULL, NULL, 'surat_pdfs/c53878bf-1a9f-38fc-a597-4ed7c854081e.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, 2, 1),
(6, '988/ABC/DEF/885', '1999-06-08', 'Surat Tes dari Staff Fakultas 1', 'Modi et enim sit enim sit molestiae dignissimos. Debitis excepturi odit fugiat perspiciatis dolorem magnam non.', 'masuk', 'biasa', 'eos.pdf', 'Reprehenderit suscipit culpa perspiciatis eaque ut itaque ut accusantium.', NULL, 1, 8, NULL, NULL, NULL, NULL, 'surat_pdfs/dd9512fd-ab34-3262-bb3d-7bf52cae0d74.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, NULL, 1),
(7, '327/ABC/DEF/091', '2025-03-31', 'Surat Tes dari Staff Fakultas 2', 'Aut quos alias inventore dignissimos sint natus ut. Aut non rem dolorem qui. Magnam laboriosam nemo hic voluptatem.', 'masuk', 'biasa', 'possimus.pdf', 'Qui molestiae repellendus corporis est quia.', NULL, 1, 8, NULL, NULL, NULL, NULL, 'surat_pdfs/f713b783-a242-3e52-a152-969035162067.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:40:26', '2025-09-16 10:40:26', NULL, 1, NULL, 1),
(8, '2025/FSI/IF/001', '2025-09-16', 'Kerja Praktik', NULL, 'masuk', 'biasa', '1', NULL, NULL, 4, 9, NULL, NULL, NULL, NULL, 'surat_pdfs/wD8sVOHkVqnn4X8dimXe6YunJMVRM11gIFoU5s0y.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-16 10:44:40', '2025-09-16 20:42:55', NULL, 1, 3, 1),
(10, '2025/FSI/IF/002', '2025-09-17', 'Tugas Akhir 1', NULL, 'masuk', 'segera', '1', NULL, NULL, 2, 9, NULL, NULL, NULL, NULL, 'surat_pdfs/FD116ZDJxRSUsnZIZUMwP9kfBiayzJnPk0kURMbW.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-17 09:44:27', '2025-09-17 20:41:15', NULL, 1, 3, 1),
(11, '2026/FSI-UIN/IX/2025', '2025-09-21', 'Mahasiswa Aktif', NULL, 'masuk', 'biasa', '1', NULL, 1, 1, 9, NULL, NULL, NULL, NULL, 'surat_pdfs/mmVNkS9xq6PW5kaI2z1wDmyYbaRuowr9rIE2WYh4.pdf', NULL, 'draft', NULL, NULL, NULL, NULL, '2025-09-21 05:59:11', '2025-09-21 05:59:11', NULL, 6, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `surat_generated`
--

CREATE TABLE `surat_generated` (
  `id` bigint UNSIGNED NOT NULL,
  `pengajuan_id` bigint UNSIGNED NOT NULL,
  `nomor_surat` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode_signature_id` bigint UNSIGNED DEFAULT NULL,
  `file_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signed_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `generated_by` bigint UNSIGNED DEFAULT NULL,
  `signed_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `signed_at` timestamp NULL DEFAULT NULL,
  `status` enum('draft','generated','signed','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'generated',
  `metadata` json DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `surat_generated`
--

INSERT INTO `surat_generated` (`id`, `pengajuan_id`, `nomor_surat`, `barcode_signature_id`, `file_path`, `signed_url`, `generated_by`, `signed_by`, `signed_at`, `status`, `metadata`, `notes`, `created_at`, `updated_at`) VALUES
(1, 18, 'P/001/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_Ipsa veniam modi e_1758720813.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 06:33:32', 'completed', NULL, NULL, '2025-09-24 06:33:32', '2025-09-24 06:33:34'),
(2, 18, 'P/002/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_Ipsa veniam modi e_1758720815.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 06:33:35', 'completed', NULL, NULL, '2025-09-24 06:33:35', '2025-09-24 06:33:35'),
(3, 18, 'P/003/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_Ipsa veniam modi e_1758721059.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 06:37:39', 'completed', NULL, NULL, '2025-09-24 06:37:39', '2025-09-24 06:37:39'),
(4, 18, 'P/001/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_fsi_Ipsa veniam modi e_1758757367.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 16:42:45', 'completed', NULL, NULL, '2025-09-24 16:42:45', '2025-09-24 16:42:49'),
(5, 18, 'P/001/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_fsi_Ipsa veniam modi e_1758757412.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 16:43:32', 'completed', NULL, NULL, '2025-09-24 16:43:32', '2025-09-24 16:43:32'),
(6, 9, 'P/006/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_fsi_22500811000_1758759490.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 17:18:09', 'completed', NULL, NULL, '2025-09-24 17:18:09', '2025-09-24 17:18:11'),
(7, 16, 'P/007/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_fsi_2023004_1758760243.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 17:30:43', 'completed', NULL, NULL, '2025-09-24 17:30:43', '2025-09-24 17:30:44'),
(8, 19, 'P/008/FSI-UNJANI/IX/2025', 1, 'surat/generated/surat_fsi_2250089901_1758772764.pdf', NULL, 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-24 20:59:24', 'completed', NULL, NULL, '2025-09-24 20:59:24', '2025-09-24 20:59:26'),
(9, 24, 'P/009/FSI-UNJANI/IX/2025', NULL, NULL, 'https://www.youtube.com/watch?v=2YpN456owiI&list=PLo6nZTcpSz2oVe_hDqcNFaN71M2j0TfA1&index=1', 8, 'Pejabat Fakultas', '2025-09-25 08:42:01', 'completed', '{\"completed_at\": \"2025-09-25T15:42:01.361549Z\", \"completed_by\": \"Staff Fakultas\", \"penandatangan\": []}', 'selamat', '2025-09-25 08:42:01', '2025-09-25 08:42:01'),
(10, 23, 'P/010/FSI-UNJANI/IX/2025', NULL, NULL, 'https://www.youtube.com/watch?v=2YpN456owiI&list=PLo6nZTcpSz2oVe_hDqcNFaN71M2j0TfA1&index=1', 8, 'Pejabat Fakultas', '2025-09-25 10:09:38', 'completed', '{\"completed_at\": \"2025-09-25T17:09:38.549694Z\", \"completed_by\": \"Staff Fakultas\", \"penandatangan\": []}', NULL, '2025-09-25 10:09:38', '2025-09-25 10:09:38'),
(11, 25, 'BI/001/FSI-UNJANI/IX/2025', NULL, NULL, 'https://www.youtube.com/watch?v=2YpN456owiI&list=PLo6nZTcpSz2oVe_hDqcNFaN71M2j0TfA1&index=1', 8, 'Pejabat Fakultas', '2025-09-25 18:04:34', 'completed', '{\"completed_at\": \"2025-09-26T01:04:34.659239Z\", \"completed_by\": \"Staff Fakultas\", \"penandatangan\": []}', 'mantap', '2025-09-25 18:04:34', '2025-09-25 18:04:34'),
(12, 26, 'P/011/FSI-UNJANI/IX/2025', NULL, NULL, 'https://www.youtube.com/watch?v=2YpN456owiI&list=PLo6nZTcpSz2oVe_hDqcNFaN71M2j0TfA1&index=1', 8, 'Pejabat Fakultas', '2025-09-25 18:10:14', 'completed', '{\"completed_at\": \"2025-09-26T01:10:14.595257Z\", \"completed_by\": \"Staff Fakultas\", \"penandatangan\": []}', NULL, '2025-09-25 18:10:14', '2025-09-25 18:10:14'),
(13, 27, 'BI/002/FSI-UNJANI/IX/2025', NULL, NULL, 'https://www.youtube.com/', 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-26 00:24:46', 'completed', '{\"completed_at\": \"2025-09-26T07:24:46.858300Z\", \"completed_by\": \"Staff Fakultas\", \"penandatangan\": {\"nid\": \"4121 758 78\", \"nama\": \"AGUS KOMARUDIN, S.Kom., M.T.\", \"jabatan\": \"WAKIL DEKAN III FAKULTAS SAINS DAN INFORMATIKA UNJANI\", \"pangkat\": \"PENATA MUDA TK.I – III/B\"}}', NULL, '2025-09-26 00:24:46', '2025-09-26 00:24:46'),
(14, 28, 'P/012/FSI-UNJANI/IX/2025', NULL, NULL, 'https://www.youtube.com/', 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-09-26 01:13:50', 'completed', '{\"completed_at\": \"2025-09-26T08:13:50.551142Z\", \"completed_by\": \"Staff Fakultas\", \"penandatangan\": {\"nid\": \"4121 758 78\", \"nama\": \"AGUS KOMARUDIN, S.Kom., M.T.\", \"jabatan\": \"WAKIL DEKAN III FAKULTAS SAINS DAN INFORMATIKA UNJANI\", \"pangkat\": \"PENATA MUDA TK.I – III/B\"}}', NULL, '2025-09-26 01:13:50', '2025-09-26 01:13:50'),
(15, 22, 'P/009/FSI-UNJANI/IX/2025', NULL, NULL, 'https://youtube.com', 8, 'AGUS KOMARUDIN, S.Kom., M.T.', '2025-10-02 23:57:18', 'completed', '{\"completed_at\": \"2025-10-03T06:57:18.183465Z\", \"completed_by\": \"Rommy\", \"penandatangan\": {\"nid\": \"4121 758 7\", \"nama\": \"AGUS KOMARUDIN, S.Kom., M.T.\", \"jabatan\": \"WAKIL DEKAN III FAKULTAS SAINS DAN INFORMATIKA UNJANI\", \"pangkat\": \"PENATA MUDA TK.I – III/B\"}}', 'selesai', '2025-10-02 23:57:18', '2025-10-02 23:57:18');

-- --------------------------------------------------------

--
-- Table structure for table `template_surat`
--

CREATE TABLE `template_surat` (
  `id` bigint UNSIGNED NOT NULL,
  `nama_template` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_surat_id` bigint UNSIGNED NOT NULL,
  `konten_template` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `variables` json DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_by` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tracking`
--

CREATE TABLE `tracking` (
  `id` bigint UNSIGNED NOT NULL,
  `surat_id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `action` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` text COLLATE utf8mb4_unicode_ci,
  `data_before` json DEFAULT NULL,
  `data_after` json DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tracking`
--

INSERT INTO `tracking` (`id`, `surat_id`, `user_id`, `action`, `keterangan`, `data_before`, `data_after`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 1, 9, 'created', 'Surat dibuat oleh Staff Prodi Informatika', NULL, '{\"id\": 1, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 1\", \"jenis_id\": 1, \"lampiran\": \"totam.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Pariatur voluptates quidem exercitationem totam reprehenderit quo suscipit. Quaerat quas iste rem veritatis voluptatem ea. Quis atque rem consequatur ea. Natus est sunt ut est fuga. Et repudiandae voluptas harum cum sit eum perferendis eaque.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/4b12e3b7-64d6-3ff6-b9dd-7509916301cc.pdf\", \"keterangan\": \"Consequatur maiores ratione porro veniam eligendi non qui.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"404/ABC/DEF/939\", \"sifat_surat\": \"sangat_segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1979-11-07T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '10.60.158.176', 'Opera/8.48 (X11; Linux x86_64; sl-SI) Presto/2.8.306 Version/12.00', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(2, 1, 4, 'reviewed', 'Surat reviewed oleh Dr. Wakil Dekan 2, M.Si.', NULL, '{\"id\": 1, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 1\", \"jenis_id\": 1, \"lampiran\": \"totam.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Pariatur voluptates quidem exercitationem totam reprehenderit quo suscipit. Quaerat quas iste rem veritatis voluptatem ea. Quis atque rem consequatur ea. Natus est sunt ut est fuga. Et repudiandae voluptas harum cum sit eum perferendis eaque.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/4b12e3b7-64d6-3ff6-b9dd-7509916301cc.pdf\", \"keterangan\": \"Consequatur maiores ratione porro veniam eligendi non qui.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"404/ABC/DEF/939\", \"sifat_surat\": \"sangat_segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1979-11-07T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '205.36.5.66', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_6_6) AppleWebKit/5340 (KHTML, like Gecko) Chrome/40.0.805.0 Mobile Safari/5340', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(3, 1, 1, 'needs_revision', 'Surat needs_revision oleh Administrator.', NULL, '{\"id\": 1, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 1\", \"jenis_id\": 1, \"lampiran\": \"totam.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Pariatur voluptates quidem exercitationem totam reprehenderit quo suscipit. Quaerat quas iste rem veritatis voluptatem ea. Quis atque rem consequatur ea. Natus est sunt ut est fuga. Et repudiandae voluptas harum cum sit eum perferendis eaque.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/4b12e3b7-64d6-3ff6-b9dd-7509916301cc.pdf\", \"keterangan\": \"Consequatur maiores ratione porro veniam eligendi non qui.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"404/ABC/DEF/939\", \"sifat_surat\": \"sangat_segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1979-11-07T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '137.5.18.232', 'Mozilla/5.0 (Windows NT 4.0; nl-NL; rv:1.9.0.20) Gecko/20220722 Firefox/36.0', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(4, 2, 9, 'created', 'Surat dibuat oleh Staff Prodi Informatika', NULL, '{\"id\": 2, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 2\", \"jenis_id\": 1, \"lampiran\": \"est.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Doloremque quo amet sit minus. Sit dolorum voluptatem adipisci nihil error dignissimos. Tempora exercitationem ea magni laborum fuga voluptas. Adipisci alias minus vero rerum eligendi est aut.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/91d84bb3-beb2-321f-9c3f-bc5af5849d04.pdf\", \"keterangan\": \"Veniam numquam sit voluptatum asperiores eligendi voluptatibus enim voluptatem.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"520/ABC/DEF/724\", \"sifat_surat\": \"sangat_segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2001-09-27T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '16.182.108.47', 'Mozilla/5.0 (Windows 98; Win 9x 4.90) AppleWebKit/5320 (KHTML, like Gecko) Chrome/40.0.892.0 Mobile Safari/5320', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(5, 2, 11, 'reviewed', 'Surat reviewed oleh Staff Prodi Kimia.', NULL, '{\"id\": 2, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 2\", \"jenis_id\": 1, \"lampiran\": \"est.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Doloremque quo amet sit minus. Sit dolorum voluptatem adipisci nihil error dignissimos. Tempora exercitationem ea magni laborum fuga voluptas. Adipisci alias minus vero rerum eligendi est aut.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/91d84bb3-beb2-321f-9c3f-bc5af5849d04.pdf\", \"keterangan\": \"Veniam numquam sit voluptatum asperiores eligendi voluptatibus enim voluptatem.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"520/ABC/DEF/724\", \"sifat_surat\": \"sangat_segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2001-09-27T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '125.53.0.177', 'Mozilla/5.0 (Macintosh; PPC Mac OS X 10_8_6) AppleWebKit/536.1 (KHTML, like Gecko) Chrome/91.0.4169.62 Safari/536.1 Edg/91.01053.42', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(6, 2, 8, 'submitted', 'Surat submitted oleh Staff Fakultas.', NULL, '{\"id\": 2, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 2\", \"jenis_id\": 1, \"lampiran\": \"est.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Doloremque quo amet sit minus. Sit dolorum voluptatem adipisci nihil error dignissimos. Tempora exercitationem ea magni laborum fuga voluptas. Adipisci alias minus vero rerum eligendi est aut.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/91d84bb3-beb2-321f-9c3f-bc5af5849d04.pdf\", \"keterangan\": \"Veniam numquam sit voluptatum asperiores eligendi voluptatibus enim voluptatem.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"520/ABC/DEF/724\", \"sifat_surat\": \"sangat_segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2001-09-27T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '146.218.192.217', 'Mozilla/5.0 (Macintosh; PPC Mac OS X 10_6_3) AppleWebKit/5340 (KHTML, like Gecko) Chrome/37.0.830.0 Mobile Safari/5340', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(7, 3, 9, 'created', 'Surat dibuat oleh Staff Prodi Informatika', NULL, '{\"id\": 3, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 3\", \"jenis_id\": 1, \"lampiran\": \"asperiores.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Ullam omnis doloremque aliquid repellat consectetur et. Tempora quidem sit est harum sit. Cum quia doloribus nobis sapiente voluptas optio nihil.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/071c2160-cddc-3a0e-9f2a-8b9d11052ba7.pdf\", \"keterangan\": \"Numquam aut natus qui eveniet laudantium voluptatem.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"728/ABC/DEF/473\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1971-10-06T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '244.182.226.46', 'Mozilla/5.0 (compatible; MSIE 9.0; Windows NT 4.0; Trident/4.1)', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(8, 3, 3, 'approved', 'Surat approved oleh Dr. Wakil Dekan 1, M.Si.', NULL, '{\"id\": 3, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Informatika 3\", \"jenis_id\": 1, \"lampiran\": \"asperiores.pdf\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": \"Ullam omnis doloremque aliquid repellat consectetur et. Tempora quidem sit est harum sit. Cum quia doloribus nobis sapiente voluptas optio nihil.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 9, \"nip\": \"1234567896\", \"nama\": \"Staff Prodi Informatika\", \"email\": \"staff.if@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/071c2160-cddc-3a0e-9f2a-8b9d11052ba7.pdf\", \"keterangan\": \"Numquam aut natus qui eveniet laudantium voluptatem.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"728/ABC/DEF/473\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1971-10-06T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '149.140.240.53', 'Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10_6_7) AppleWebKit/5350 (KHTML, like Gecko) Chrome/39.0.833.0 Mobile Safari/5350', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(9, 4, 10, 'created', 'Surat dibuat oleh Staff Prodi Sistem Informasi', NULL, '{\"id\": 4, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Sistem Informasi 1\", \"jenis_id\": 1, \"lampiran\": \"optio.pdf\", \"prodi_id\": 2, \"tembusan\": null, \"isi_surat\": \"Qui porro vero nihil voluptates tempore expedita. Id et reiciendis molestiae non consequatur fuga tenetur minus. Eveniet autem facere quia. Non dolores deserunt qui saepe qui et. Quisquam incidunt commodi aliquid quo tenetur.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 10, \"nip\": \"1234567899\", \"nama\": \"Staff Prodi Sistem Informasi\", \"email\": \"staff.si@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 2, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/4dda0ba7-105a-3d99-9bed-3c02a567f0b0.pdf\", \"keterangan\": \"Recusandae et aliquid nihil vel doloremque.\", \"tipe_surat\": \"keluar\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"819/ABC/DEF/551\", \"sifat_surat\": \"rahasia\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1975-07-04T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '228.216.247.77', 'Opera/9.54 (X11; Linux i686; en-US) Presto/2.12.233 Version/10.00', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(10, 4, 5, 'reviewed', 'Surat reviewed oleh Dr. Wakil Dekan 3, M.Si.', NULL, '{\"id\": 4, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Sistem Informasi 1\", \"jenis_id\": 1, \"lampiran\": \"optio.pdf\", \"prodi_id\": 2, \"tembusan\": null, \"isi_surat\": \"Qui porro vero nihil voluptates tempore expedita. Id et reiciendis molestiae non consequatur fuga tenetur minus. Eveniet autem facere quia. Non dolores deserunt qui saepe qui et. Quisquam incidunt commodi aliquid quo tenetur.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 10, \"nip\": \"1234567899\", \"nama\": \"Staff Prodi Sistem Informasi\", \"email\": \"staff.si@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 2, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/4dda0ba7-105a-3d99-9bed-3c02a567f0b0.pdf\", \"keterangan\": \"Recusandae et aliquid nihil vel doloremque.\", \"tipe_surat\": \"keluar\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"819/ABC/DEF/551\", \"sifat_surat\": \"rahasia\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1975-07-04T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '153.48.223.237', 'Mozilla/5.0 (Windows NT 5.01; nl-NL; rv:1.9.1.20) Gecko/20100909 Firefox/35.0', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(11, 5, 10, 'created', 'Surat dibuat oleh Staff Prodi Sistem Informasi', NULL, '{\"id\": 5, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Prodi Sistem Informasi 2\", \"jenis_id\": 1, \"lampiran\": \"error.pdf\", \"prodi_id\": 2, \"tembusan\": null, \"isi_surat\": \"Earum aut totam voluptatibus autem. Doloremque et minus magni architecto tempore. Maiores libero ratione repudiandae consequatur quia perferendis.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 10, \"nip\": \"1234567899\", \"nama\": \"Staff Prodi Sistem Informasi\", \"email\": \"staff.si@sistemsurat.com\", \"role_id\": 7, \"prodi_id\": 2, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 8, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/c53878bf-1a9f-38fc-a597-4ed7c854081e.pdf\", \"keterangan\": \"Ab est voluptatibus voluptatem ut dolores nostrum et.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"380/ABC/DEF/250\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1973-01-13T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '205.8.88.71', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_7_4 rv:6.0; sl-SI) AppleWebKit/534.44.7 (KHTML, like Gecko) Version/4.0 Safari/534.44.7', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(12, 6, 8, 'created', 'Surat dibuat oleh Staff Fakultas', NULL, '{\"id\": 6, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Staff Fakultas 1\", \"jenis_id\": 1, \"lampiran\": \"eos.pdf\", \"prodi_id\": null, \"tembusan\": null, \"isi_surat\": \"Modi et enim sit enim sit molestiae dignissimos. Debitis excepturi odit fugiat perspiciatis dolorem magnam non.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 8, \"nip\": \"1234567895\", \"nama\": \"Staff Fakultas\", \"email\": \"staff.fakultas@sistemsurat.com\", \"role_id\": 6, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 7, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/dd9512fd-ab34-3262-bb3d-7bf52cae0d74.pdf\", \"keterangan\": \"Reprehenderit suscipit culpa perspiciatis eaque ut itaque ut accusantium.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"988/ABC/DEF/885\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"1999-06-08T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '191.64.120.0', 'Mozilla/5.0 (X11; Linux x86_64; rv:7.0) Gecko/20220922 Firefox/35.0', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(13, 7, 8, 'created', 'Surat dibuat oleh Staff Fakultas', NULL, '{\"id\": 7, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Staff Fakultas 2\", \"jenis_id\": 1, \"lampiran\": \"possimus.pdf\", \"prodi_id\": null, \"tembusan\": null, \"isi_surat\": \"Aut quos alias inventore dignissimos sint natus ut. Aut non rem dolorem qui. Magnam laboriosam nemo hic voluptatem.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 8, \"nip\": \"1234567895\", \"nama\": \"Staff Fakultas\", \"email\": \"staff.fakultas@sistemsurat.com\", \"role_id\": 6, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 7, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/f713b783-a242-3e52-a152-969035162067.pdf\", \"keterangan\": \"Qui molestiae repellendus corporis est quia.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"327/ABC/DEF/091\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2025-03-31T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '65.62.37.84', 'Mozilla/5.0 (X11; Linux i686) AppleWebKit/5322 (KHTML, like Gecko) Chrome/40.0.820.0 Mobile Safari/5322', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(14, 7, 3, 'submitted', 'Surat submitted oleh Dr. Wakil Dekan 1, M.Si.', NULL, '{\"id\": 7, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Staff Fakultas 2\", \"jenis_id\": 1, \"lampiran\": \"possimus.pdf\", \"prodi_id\": null, \"tembusan\": null, \"isi_surat\": \"Aut quos alias inventore dignissimos sint natus ut. Aut non rem dolorem qui. Magnam laboriosam nemo hic voluptatem.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 8, \"nip\": \"1234567895\", \"nama\": \"Staff Fakultas\", \"email\": \"staff.fakultas@sistemsurat.com\", \"role_id\": 6, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 7, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/f713b783-a242-3e52-a152-969035162067.pdf\", \"keterangan\": \"Qui molestiae repellendus corporis est quia.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"327/ABC/DEF/091\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2025-03-31T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '5.55.132.86', 'Opera/8.42 (X11; Linux i686; nl-NL) Presto/2.8.296 Version/12.00', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(15, 7, 5, 'reviewed', 'Surat reviewed oleh Dr. Wakil Dekan 3, M.Si.', NULL, '{\"id\": 7, \"status\": \"draft\", \"perihal\": \"Surat Tes dari Staff Fakultas 2\", \"jenis_id\": 1, \"lampiran\": \"possimus.pdf\", \"prodi_id\": null, \"tembusan\": null, \"isi_surat\": \"Aut quos alias inventore dignissimos sint natus ut. Aut non rem dolorem qui. Magnam laboriosam nemo hic voluptatem.\", \"status_id\": 1, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:40:26.000000Z\", \"created_by\": {\"id\": 8, \"nip\": \"1234567895\", \"nama\": \"Staff Fakultas\", \"email\": \"staff.fakultas@sistemsurat.com\", \"role_id\": 6, \"prodi_id\": 3, \"is_active\": true, \"created_at\": \"2025-09-16T17:40:24.000000Z\", \"deleted_at\": null, \"jabatan_id\": 7, \"updated_at\": \"2025-09-16T17:40:24.000000Z\", \"email_verified_at\": \"2025-09-16T17:40:24.000000Z\"}, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/f713b783-a242-3e52-a152-969035162067.pdf\", \"keterangan\": \"Qui molestiae repellendus corporis est quia.\", \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:40:26.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"327/ABC/DEF/091\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2025-03-31T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '185.78.19.12', 'Mozilla/5.0 (compatible; MSIE 10.0; Windows NT 5.01; Trident/3.1)', '2025-09-16 10:40:26', '2025-09-16 10:40:26'),
(16, 8, 9, 'submitted', 'Surat disubmit untuk review Kaprodi oleh Staff Prodi Informatika', NULL, '{\"id\": 8, \"status\": \"draft\", \"perihal\": \"Kerja Praktik\", \"jenis_id\": 1, \"lampiran\": \"1\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": null, \"status_id\": 2, \"asal_surat\": null, \"created_at\": \"2025-09-16T17:44:40.000000Z\", \"created_by\": 9, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/wD8sVOHkVqnn4X8dimXe6YunJMVRM11gIFoU5s0y.pdf\", \"keterangan\": null, \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-16T17:44:50.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"2025/FSI/IF/001\", \"sifat_surat\": \"biasa\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2025-09-16T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-16 10:44:50', '2025-09-16 10:44:50'),
(17, 10, 9, 'submitted', 'Surat disubmit untuk review Kaprodi oleh Staff Prodi Informatika', NULL, '{\"id\": 10, \"status\": \"draft\", \"perihal\": \"Tugas Akhir 1\", \"jenis_id\": 1, \"lampiran\": \"1\", \"prodi_id\": 3, \"tembusan\": null, \"isi_surat\": null, \"status_id\": 2, \"asal_surat\": null, \"created_at\": \"2025-09-17T16:44:27.000000Z\", \"created_by\": 9, \"deleted_at\": null, \"deleted_by\": null, \"file_surat\": \"surat_pdfs/FD116ZDJxRSUsnZIZUMwP9kfBiayzJnPk0kURMbW.pdf\", \"keterangan\": null, \"tipe_surat\": \"masuk\", \"updated_at\": \"2025-09-18T03:41:15.000000Z\", \"updated_by\": null, \"fakultas_id\": 1, \"nomor_surat\": \"2025/FSI/IF/002\", \"sifat_surat\": \"segera\", \"file_lampiran\": null, \"tanggal_arsip\": null, \"tanggal_kirim\": null, \"tanggal_surat\": \"2025-09-17T00:00:00.000000Z\", \"tanggal_diterima\": null, \"nomor_surat_masuk\": null, \"tujuan_jabatan_id\": 1}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', '2025-09-17 20:41:15', '2025-09-17 20:41:15');

-- --------------------------------------------------------

--
-- Table structure for table `tracking_histories`
--

CREATE TABLE `tracking_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `pengajuan_id` bigint UNSIGNED NOT NULL,
  `status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tracking_histories`
--

INSERT INTO `tracking_histories` (`id`, `pengajuan_id`, `status`, `description`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 22, 'edited', 'Data surat diedit oleh Staff Fakultas', 8, '2025-09-25 05:42:33', '2025-09-25 05:42:33'),
(2, 22, 'edited', 'Data surat diedit oleh Staff Fakultas', 8, '2025-09-25 07:32:12', '2025-09-25 07:32:12'),
(3, 22, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 07:32:17', '2025-09-25 07:32:17'),
(4, 21, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 07:33:55', '2025-09-25 07:33:55'),
(5, 23, 'pending', 'Pengajuan surat berhasil diterima sistem', 9, '2025-09-25 08:08:19', '2025-09-25 08:08:19'),
(6, 23, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 08:25:33', '2025-09-25 08:25:33'),
(7, 24, 'pending', 'Pengajuan surat berhasil diterima sistem', 9, '2025-09-25 08:36:24', '2025-09-25 08:36:24'),
(8, 24, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 08:37:06', '2025-09-25 08:37:06'),
(9, 24, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-09-25 08:42:01', '2025-09-25 08:42:01'),
(10, 23, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-09-25 10:09:38', '2025-09-25 10:09:38'),
(11, 25, 'pending', 'Pengajuan surat berhasil diterima sistem', NULL, '2025-09-25 17:01:27', '2025-09-25 17:01:27'),
(12, 25, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 17:57:22', '2025-09-25 17:57:22'),
(13, 25, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-09-25 18:04:34', '2025-09-25 18:04:34'),
(14, 26, 'pending', 'Pengajuan surat berhasil diterima sistem', 9, '2025-09-25 18:09:14', '2025-09-25 18:09:14'),
(15, 26, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 18:09:42', '2025-09-25 18:09:42'),
(16, 26, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-09-25 18:10:14', '2025-09-25 18:10:14'),
(17, 27, 'pending', 'Pengajuan surat berhasil diterima sistem', 9, '2025-09-25 18:18:07', '2025-09-25 18:18:07'),
(18, 27, 'edited', 'Data surat diedit oleh Staff Fakultas', 8, '2025-09-25 18:18:42', '2025-09-25 18:18:42'),
(19, 27, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-25 18:18:47', '2025-09-25 18:18:47'),
(20, 27, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-09-26 00:24:46', '2025-09-26 00:24:46'),
(21, 28, 'pending', 'Pengajuan surat berhasil diterima sistem', 8, '2025-09-26 01:10:57', '2025-09-26 01:10:57'),
(22, 28, 'edited', 'Data surat diedit oleh Staff Fakultas', 8, '2025-09-26 01:12:47', '2025-09-26 01:12:47'),
(23, 28, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-26 01:12:53', '2025-09-26 01:12:53'),
(24, 28, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-09-26 01:13:50', '2025-09-26 01:13:50'),
(25, 29, 'pending', 'Pengajuan surat berhasil diterima sistem', 8, '2025-09-26 01:16:25', '2025-09-26 01:16:25'),
(26, 30, 'pending', 'Pengajuan surat berhasil diterima sistem', NULL, '2025-09-26 04:19:34', '2025-09-26 04:19:34'),
(27, 29, 'pengantar_generated', 'Surat pengantar berhasil dibuat oleh Staff Prodi Informatika', 9, '2025-09-26 18:38:19', '2025-09-26 18:38:19'),
(28, 30, 'pengantar_generated', 'Surat pengantar berhasil dibuat oleh Staff Prodi Sistem Informasi', 10, '2025-09-26 18:42:12', '2025-09-26 18:42:12'),
(29, 31, 'pending', 'Pengajuan surat berhasil diterima sistem', NULL, '2025-09-26 21:12:37', '2025-09-26 21:12:37'),
(30, 30, 'pengantar_generated', 'Surat pengantar berhasil dibuat oleh Staff Prodi Sistem Informasi', 10, '2025-09-26 21:27:03', '2025-09-26 21:27:03'),
(31, 30, 'pengantar_generated', 'Surat pengantar berhasil dibuat oleh Staff Prodi Sistem Informasi', 10, '2025-09-26 21:33:01', '2025-09-26 21:33:01'),
(32, 29, 'pengantar_generated', 'Surat pengantar berhasil dibuat oleh Staff Prodi Informatika', 9, '2025-09-28 18:35:13', '2025-09-28 18:35:13'),
(47, 5, 'pending', 'Status diperbaiki dari processed ke pending (cleanup)', NULL, '2025-09-29 15:11:42', '2025-09-29 15:11:42'),
(48, 6, 'pending', 'Status diperbaiki dari processed ke pending (cleanup)', NULL, '2025-09-29 15:11:42', '2025-09-29 15:11:42'),
(49, 7, 'pending', 'Status diperbaiki dari processed ke pending (cleanup)', NULL, '2025-09-29 15:11:42', '2025-09-29 15:11:42'),
(50, 8, 'pending', 'Status diperbaiki dari processed ke pending (cleanup)', NULL, '2025-09-29 15:11:42', '2025-09-29 15:11:42'),
(51, 10, 'pending', 'Status diperbaiki dari processed ke pending (cleanup)', NULL, '2025-09-29 15:11:42', '2025-09-29 15:11:42'),
(55, 29, 'approved_prodi', 'Pengajuan disetujui oleh Staff Prodi Informatika', 9, '2025-09-29 17:16:45', '2025-09-29 17:16:45'),
(56, 7, 'approved_prodi', 'Pengajuan disetujui oleh Staff Prodi Informatika', 9, '2025-09-29 17:17:35', '2025-09-29 17:17:35'),
(65, 7, 'sedang_ditandatangani', 'Surat dicetak untuk proses tanda tangan fisik oleh Staff Fakultas', 8, '2025-09-29 17:52:07', '2025-09-29 17:52:07'),
(80, 10, 'approved_prodi', 'Pengajuan disetujui oleh Priastu', 9, '2025-10-01 01:59:08', '2025-10-01 01:59:08'),
(81, 31, 'approved_prodi', 'Pengajuan disetujui oleh Roby', 10, '2025-10-02 03:46:12', '2025-10-02 03:46:12'),
(82, 30, 'approved_prodi', 'Pengajuan disetujui oleh Roby', 10, '2025-10-02 03:46:23', '2025-10-02 03:46:23'),
(83, 22, 'completed', 'Surat telah ditandatangani dan diselesaikan. Link surat tersedia untuk download.', 8, '2025-10-02 23:57:18', '2025-10-02 23:57:18'),
(84, 36, 'pending', 'Pengajuan surat berhasil diterima sistem', NULL, '2025-10-03 00:26:06', '2025-10-03 00:26:06'),
(85, 36, 'approved_prodi', 'Pengajuan disetujui oleh Priastu', 9, '2025-10-06 03:56:35', '2025-10-06 03:56:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_id` bigint UNSIGNED DEFAULT NULL,
  `jabatan_id` bigint UNSIGNED DEFAULT NULL,
  `prodi_id` bigint UNSIGNED DEFAULT NULL,
  `nip` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `nama`, `email`, `email_verified_at`, `password`, `remember_token`, `role_id`, `jabatan_id`, `prodi_id`, `nip`, `is_active`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'Administrator', 'admin@sistemsurat.com', '2025-09-16 10:40:22', '$2y$12$HdQ8YKBpRQLbVaIxEnNihug2Gskjf61ORgSJNA8Xh4mXEsP6Hv5iy', NULL, 1, 9, NULL, '1234567890', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(2, 'Dr. Dekan, M.Kom', 'dekan@sistemsurat.com', '2025-09-16 10:40:22', '$2y$12$DIdQYNTqBI70TPAHKepbvuolUFtZ9Tx7qgWXN4pTpJ58HYXF4z8ua', NULL, 2, 1, NULL, '1234567891', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(3, 'Dr. Wakil Dekan 1, M.Si', 'wadek1@sistemsurat.com', '2025-09-16 10:40:22', '$2y$12$yY.Ok8nBjWOeMlk.bUjoT.Rf3YSWHKo70DSBPAQgYkOOVDUhA54cC', NULL, 3, 2, NULL, '1234567892', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(4, 'Dr. Wakil Dekan 2, M.Si', 'wadek2@sistemsurat.com', '2025-09-16 10:40:23', '$2y$12$tDk0e65p0JXpbuK6MSR5lO4OkWrhhS69hUgEJjlDM912diAmb3jPu', NULL, 3, 3, NULL, '1234567897', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(5, 'Dr. Wakil Dekan 3, M.Si', 'wadek3@sistemsurat.com', '2025-09-16 10:40:23', '$2y$12$Ul2RsRNi8BpZii8giYyO6ufpU08f29uD/6DdE26T9XOaQb65KOsXe', NULL, 3, 4, NULL, '1234567898', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(6, 'Kabag TU', 'kabagtu@sistemsurat.com', '2025-09-16 10:40:23', '$2y$12$HkSMFxiJZ7qceIe6Fia4OeGk04z13c7QihFio8lBQ6SCgEcUPTo/G', NULL, 4, 5, NULL, '1234567893', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(7, 'Kaprodi Informatika', 'kaprodi.if@sistemsurat.com', '2025-09-16 10:40:23', '$2y$12$tHjroaUartReMY/qDZRgZOTt7sYf9sbTRsQxB7vl2DWONVF/OChdG', NULL, 5, 6, 3, '1234567894', 1, '2025-09-16 10:40:24', '2025-09-16 10:40:24', NULL),
(8, 'Rommy', 'staff.fakultas@sistemsurat.com', '2025-09-16 10:40:24', '$2y$12$Qcug55IHvYF4XnvjI6BgkOo8ZuvuuC.Jg22E7q8q.bU6gEZH5025q', NULL, 6, 7, 3, '1234567895', 1, '2025-09-16 10:40:24', '2025-09-30 06:07:10', NULL),
(9, 'Priastu', 'staff.if@sistemsurat.com', '2025-09-16 10:40:24', '$2y$12$K0PtB89LyoZcx5RkwE89yOIIS9ONAeTA6cGjbRlpb3.Bnqt8CaGXy', NULL, 7, 10, 3, '1234567896', 1, '2025-09-16 10:40:24', '2025-09-30 06:07:39', NULL),
(10, 'Roby', 'staff.si@sistemsurat.com', '2025-09-16 10:40:24', '$2y$12$8y3.ShXEEhvMdeDvdp67LebUh7sWX5fvg..hZYQZywsDDMLBna8ya', NULL, 7, 11, 2, '1234567899', 1, '2025-09-16 10:40:24', '2025-09-30 06:08:10', NULL),
(11, 'Niken', 'staff.kimia@sistemsurat.com', '2025-09-16 10:40:24', '$2y$12$3u8eFFhunBuCiMyktdHZF.FzXKgWb7l4jxsb0jPwe6lHnHz3oIXYG', NULL, 7, 8, 1, '1234567877', 1, '2025-09-16 10:40:24', '2025-09-30 06:08:21', NULL),
(12, 'Staff Fakultas Test', 'staff.fakultas@test.com', '2025-09-17 00:43:44', '$2y$12$k2f.Zlkecw0Fowp4nCIA0OK4Bhd7CATPYKbt.7sHY3GaD3b9bjWlW', NULL, NULL, NULL, 1, NULL, 1, '2025-09-17 00:43:44', '2025-09-17 00:54:35', NULL),
(13, 'rezal', 'staff.kim2@sistemsurat.com', NULL, '$2y$12$eiJegaa2Sl5xct6VbHEzc.U2SOH6kYifOJOdBa3LTUHVxp1LNnin6', NULL, NULL, 8, 6, NULL, 1, '2025-10-03 05:39:49', '2025-10-03 05:39:49', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `approval_histories`
--
ALTER TABLE `approval_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `approval_histories_approvable_type_approvable_id_index` (`approvable_type`,`approvable_id`),
  ADD KEY `approval_histories_performed_by_index` (`performed_by`),
  ADD KEY `approval_histories_action_index` (`action`),
  ADD KEY `approval_histories_created_at_index` (`created_at`);

--
-- Indexes for table `audit_trails`
--
ALTER TABLE `audit_trails`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_trails_user_id_foreign` (`user_id`),
  ADD KEY `audit_trails_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `audit_trails_action_index` (`action`),
  ADD KEY `audit_trails_created_at_index` (`created_at`);

--
-- Indexes for table `barcode_signatures`
--
ALTER TABLE `barcode_signatures`
  ADD PRIMARY KEY (`id`),
  ADD KEY `barcode_signatures_fakultas_id_index` (`fakultas_id`);

--
-- Indexes for table `disposisi`
--
ALTER TABLE `disposisi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `disposisi_dari_user_foreign` (`dari_user`),
  ADD KEY `disposisi_surat_id_kepada_user_index` (`surat_id`,`kepada_user`),
  ADD KEY `disposisi_kepada_user_status_index` (`kepada_user`,`status`),
  ADD KEY `disposisi_deadline_index` (`deadline`),
  ADD KEY `disposisi_status_index` (`status`);

--
-- Indexes for table `disposisi_paralel`
--
ALTER TABLE `disposisi_paralel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `disposisi_paralel_surat_id_foreign` (`surat_id`),
  ADD KEY `disposisi_paralel_dari_jabatan_id_foreign` (`dari_jabatan_id`);

--
-- Indexes for table `dosen_wali`
--
ALTER TABLE `dosen_wali`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `dosen_wali_nid_unique` (`nid`),
  ADD KEY `dosen_wali_prodi_id_is_active_index` (`prodi_id`,`is_active`);

--
-- Indexes for table `fakultas`
--
ALTER TABLE `fakultas`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `fakultas_kode_fakultas_unique` (`kode_fakultas`),
  ADD KEY `fakultas_kode_fakultas_index` (`kode_fakultas`);

--
-- Indexes for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `jabatan_kode_jabatan_unique` (`kode_jabatan`),
  ADD KEY `jabatan_prodi_id_foreign` (`prodi_id`),
  ADD KEY `jabatan_fakultas_id_foreign` (`fakultas_id`);

--
-- Indexes for table `jenis_surat`
--
ALTER TABLE `jenis_surat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `jenis_surat_kode_surat_unique` (`kode_surat`),
  ADD KEY `jenis_surat_kode_surat_index` (`kode_surat`);

--
-- Indexes for table `lampiran`
--
ALTER TABLE `lampiran`
  ADD PRIMARY KEY (`id`),
  ADD KEY `lampiran_uploaded_by_foreign` (`uploaded_by`),
  ADD KEY `lampiran_surat_id_index` (`surat_id`),
  ADD KEY `lampiran_tipe_file_index` (`tipe_file`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `log_aktivitas_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `log_aktivitas_model_type_model_id_index` (`model_type`,`model_id`),
  ADD KEY `log_aktivitas_created_at_index` (`created_at`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `mahasiswa_nim_unique` (`nim`),
  ADD UNIQUE KEY `mahasiswa_email_unique` (`email`),
  ADD KEY `mahasiswa_prodi_id_status_index` (`prodi_id`,`status`),
  ADD KEY `mahasiswa_angkatan_index` (`angkatan`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_is_read_index` (`user_id`,`is_read`),
  ADD KEY `notifications_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `notifications_type_index` (`type`);

--
-- Indexes for table `pengajuan_surats`
--
ALTER TABLE `pengajuan_surats`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pengajuan_surats_tracking_token_unique` (`tracking_token`),
  ADD KEY `pengajuan_surats_prodi_id_foreign` (`prodi_id`),
  ADD KEY `pengajuan_surats_jenis_surat_id_foreign` (`jenis_surat_id`),
  ADD KEY `pengajuan_surats_surat_id_foreign` (`surat_id`),
  ADD KEY `pengajuan_surats_processed_by_foreign` (`processed_by`),
  ADD KEY `pengajuan_surats_status_prodi_id_index` (`status`,`prodi_id`),
  ADD KEY `pengajuan_surats_created_at_index` (`created_at`),
  ADD KEY `pengajuan_surats_tracking_token_index` (`tracking_token`),
  ADD KEY `pengajuan_surats_approved_by_foreign` (`approved_by`),
  ADD KEY `pengajuan_surats_rejected_by_foreign` (`rejected_by`),
  ADD KEY `pengajuan_surats_approved_by_prodi_foreign` (`approved_by_prodi`),
  ADD KEY `pengajuan_surats_rejected_by_prodi_foreign` (`rejected_by_prodi`),
  ADD KEY `pengajuan_surats_approved_by_fakultas_foreign` (`approved_by_fakultas`),
  ADD KEY `pengajuan_surats_rejected_by_fakultas_foreign` (`rejected_by_fakultas`),
  ADD KEY `pengajuan_surats_status_direct_to_fakultas_index` (`status`,`direct_to_fakultas`),
  ADD KEY `pengajuan_surats_approved_at_prodi_index` (`approved_at_prodi`),
  ADD KEY `pengajuan_surats_printed_by_foreign` (`printed_by`),
  ADD KEY `pengajuan_surats_completed_by_foreign` (`completed_by`),
  ADD KEY `pengajuan_surats_surat_generated_id_foreign` (`surat_generated_id`),
  ADD KEY `pengajuan_surats_surat_pengantar_generated_by_foreign` (`surat_pengantar_generated_by`),
  ADD KEY `pengajuan_surats_mahasiswa_id_index` (`mahasiswa_id`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `prodi`
--
ALTER TABLE `prodi`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `prodi_kode_prodi_unique` (`kode_prodi`),
  ADD KEY `prodi_fakultas_id_foreign` (`fakultas_id`),
  ADD KEY `prodi_kaprodi_id_foreign` (`kaprodi_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`),
  ADD KEY `settings_key_index` (`key`),
  ADD KEY `settings_group_index` (`group`);

--
-- Indexes for table `status_histories`
--
ALTER TABLE `status_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `status_histories_status_id_foreign` (`status_id`),
  ADD KEY `status_histories_user_id_foreign` (`user_id`),
  ADD KEY `status_histories_surat_id_created_at_index` (`surat_id`,`created_at`);

--
-- Indexes for table `status_surat`
--
ALTER TABLE `status_surat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `status_surat_kode_status_unique` (`kode_status`),
  ADD KEY `status_surat_kode_status_index` (`kode_status`);

--
-- Indexes for table `surat`
--
ALTER TABLE `surat`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `surat_nomor_surat_unique` (`nomor_surat`),
  ADD KEY `surat_jenis_id_foreign` (`jenis_id`),
  ADD KEY `surat_updated_by_foreign` (`updated_by`),
  ADD KEY `surat_deleted_by_foreign` (`deleted_by`),
  ADD KEY `surat_nomor_surat_index` (`nomor_surat`),
  ADD KEY `surat_tanggal_surat_index` (`tanggal_surat`),
  ADD KEY `surat_tipe_surat_index` (`tipe_surat`),
  ADD KEY `surat_status_index` (`status`),
  ADD KEY `surat_created_by_index` (`created_by`),
  ADD KEY `surat_tipe_surat_status_index` (`tipe_surat`,`status`),
  ADD KEY `surat_tanggal_surat_tipe_surat_index` (`tanggal_surat`,`tipe_surat`),
  ADD KEY `surat_tujuan_jabatan_id_foreign` (`tujuan_jabatan_id`),
  ADD KEY `surat_prodi_id_foreign` (`prodi_id`),
  ADD KEY `surat_fakultas_id_foreign` (`fakultas_id`);

--
-- Indexes for table `surat_generated`
--
ALTER TABLE `surat_generated`
  ADD PRIMARY KEY (`id`),
  ADD KEY `surat_generated_generated_by_foreign` (`generated_by`);

--
-- Indexes for table `template_surat`
--
ALTER TABLE `template_surat`
  ADD PRIMARY KEY (`id`),
  ADD KEY `template_surat_jenis_surat_id_foreign` (`jenis_surat_id`),
  ADD KEY `template_surat_created_by_foreign` (`created_by`),
  ADD KEY `template_surat_nama_template_index` (`nama_template`),
  ADD KEY `template_surat_is_active_index` (`is_active`);

--
-- Indexes for table `tracking`
--
ALTER TABLE `tracking`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tracking_surat_id_created_at_index` (`surat_id`,`created_at`),
  ADD KEY `tracking_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `tracking_action_index` (`action`);

--
-- Indexes for table `tracking_histories`
--
ALTER TABLE `tracking_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tracking_histories_pengajuan_id_created_at_index` (`pengajuan_id`,`created_at`),
  ADD KEY `tracking_histories_created_by_foreign` (`created_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_role_id_foreign` (`role_id`),
  ADD KEY `users_jabatan_id_foreign` (`jabatan_id`),
  ADD KEY `users_prodi_id_foreign` (`prodi_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `approval_histories`
--
ALTER TABLE `approval_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;

--
-- AUTO_INCREMENT for table `audit_trails`
--
ALTER TABLE `audit_trails`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `barcode_signatures`
--
ALTER TABLE `barcode_signatures`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `disposisi`
--
ALTER TABLE `disposisi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `disposisi_paralel`
--
ALTER TABLE `disposisi_paralel`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dosen_wali`
--
ALTER TABLE `dosen_wali`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT for table `fakultas`
--
ALTER TABLE `fakultas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `jabatan`
--
ALTER TABLE `jabatan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `jenis_surat`
--
ALTER TABLE `jenis_surat`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `lampiran`
--
ALTER TABLE `lampiran`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `pengajuan_surats`
--
ALTER TABLE `pengajuan_surats`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `prodi`
--
ALTER TABLE `prodi`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `status_histories`
--
ALTER TABLE `status_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `status_surat`
--
ALTER TABLE `status_surat`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `surat`
--
ALTER TABLE `surat`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `surat_generated`
--
ALTER TABLE `surat_generated`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `template_surat`
--
ALTER TABLE `template_surat`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tracking`
--
ALTER TABLE `tracking`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `tracking_histories`
--
ALTER TABLE `tracking_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `approval_histories`
--
ALTER TABLE `approval_histories`
  ADD CONSTRAINT `approval_histories_performed_by_foreign` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `audit_trails`
--
ALTER TABLE `audit_trails`
  ADD CONSTRAINT `audit_trails_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `disposisi`
--
ALTER TABLE `disposisi`
  ADD CONSTRAINT `disposisi_dari_user_foreign` FOREIGN KEY (`dari_user`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `disposisi_kepada_user_foreign` FOREIGN KEY (`kepada_user`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `disposisi_surat_id_foreign` FOREIGN KEY (`surat_id`) REFERENCES `surat` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `disposisi_paralel`
--
ALTER TABLE `disposisi_paralel`
  ADD CONSTRAINT `disposisi_paralel_dari_jabatan_id_foreign` FOREIGN KEY (`dari_jabatan_id`) REFERENCES `jabatan` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `disposisi_paralel_surat_id_foreign` FOREIGN KEY (`surat_id`) REFERENCES `surat` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `dosen_wali`
--
ALTER TABLE `dosen_wali`
  ADD CONSTRAINT `dosen_wali_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `jabatan`
--
ALTER TABLE `jabatan`
  ADD CONSTRAINT `jabatan_fakultas_id_foreign` FOREIGN KEY (`fakultas_id`) REFERENCES `fakultas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `jabatan_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `lampiran`
--
ALTER TABLE `lampiran`
  ADD CONSTRAINT `lampiran_surat_id_foreign` FOREIGN KEY (`surat_id`) REFERENCES `surat` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `lampiran_uploaded_by_foreign` FOREIGN KEY (`uploaded_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD CONSTRAINT `log_aktivitas_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD CONSTRAINT `mahasiswa_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `pengajuan_surats`
--
ALTER TABLE `pengajuan_surats`
  ADD CONSTRAINT `pengajuan_surats_approved_by_fakultas_foreign` FOREIGN KEY (`approved_by_fakultas`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_approved_by_prodi_foreign` FOREIGN KEY (`approved_by_prodi`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_completed_by_foreign` FOREIGN KEY (`completed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `pengajuan_surats_jenis_surat_id_foreign` FOREIGN KEY (`jenis_surat_id`) REFERENCES `jenis_surat` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengajuan_surats_mahasiswa_id_foreign` FOREIGN KEY (`mahasiswa_id`) REFERENCES `mahasiswa` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `pengajuan_surats_printed_by_foreign` FOREIGN KEY (`printed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `pengajuan_surats_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengajuan_surats_rejected_by_fakultas_foreign` FOREIGN KEY (`rejected_by_fakultas`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_rejected_by_foreign` FOREIGN KEY (`rejected_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_rejected_by_prodi_foreign` FOREIGN KEY (`rejected_by_prodi`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_surat_generated_id_foreign` FOREIGN KEY (`surat_generated_id`) REFERENCES `surat_generated` (`id`),
  ADD CONSTRAINT `pengajuan_surats_surat_id_foreign` FOREIGN KEY (`surat_id`) REFERENCES `surat` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengajuan_surats_surat_pengantar_generated_by_foreign` FOREIGN KEY (`surat_pengantar_generated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `prodi`
--
ALTER TABLE `prodi`
  ADD CONSTRAINT `prodi_fakultas_id_foreign` FOREIGN KEY (`fakultas_id`) REFERENCES `fakultas` (`id`),
  ADD CONSTRAINT `prodi_kaprodi_id_foreign` FOREIGN KEY (`kaprodi_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `status_histories`
--
ALTER TABLE `status_histories`
  ADD CONSTRAINT `status_histories_status_id_foreign` FOREIGN KEY (`status_id`) REFERENCES `status_surat` (`id`),
  ADD CONSTRAINT `status_histories_surat_id_foreign` FOREIGN KEY (`surat_id`) REFERENCES `surat` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `status_histories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `surat`
--
ALTER TABLE `surat`
  ADD CONSTRAINT `surat_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `surat_deleted_by_foreign` FOREIGN KEY (`deleted_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `surat_fakultas_id_foreign` FOREIGN KEY (`fakultas_id`) REFERENCES `fakultas` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `surat_jenis_id_foreign` FOREIGN KEY (`jenis_id`) REFERENCES `jenis_surat` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `surat_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `surat_tujuan_jabatan_id_foreign` FOREIGN KEY (`tujuan_jabatan_id`) REFERENCES `jabatan` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `surat_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `surat_generated`
--
ALTER TABLE `surat_generated`
  ADD CONSTRAINT `surat_generated_generated_by_foreign` FOREIGN KEY (`generated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `template_surat`
--
ALTER TABLE `template_surat`
  ADD CONSTRAINT `template_surat_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE RESTRICT,
  ADD CONSTRAINT `template_surat_jenis_surat_id_foreign` FOREIGN KEY (`jenis_surat_id`) REFERENCES `jenis_surat` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tracking`
--
ALTER TABLE `tracking`
  ADD CONSTRAINT `tracking_surat_id_foreign` FOREIGN KEY (`surat_id`) REFERENCES `surat` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tracking_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT;

--
-- Constraints for table `tracking_histories`
--
ALTER TABLE `tracking_histories`
  ADD CONSTRAINT `tracking_histories_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `tracking_histories_pengajuan_id_foreign` FOREIGN KEY (`pengajuan_id`) REFERENCES `pengajuan_surats` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_jabatan_id_foreign` FOREIGN KEY (`jabatan_id`) REFERENCES `jabatan` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_prodi_id_foreign` FOREIGN KEY (`prodi_id`) REFERENCES `prodi` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
