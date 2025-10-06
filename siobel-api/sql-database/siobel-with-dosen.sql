-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 10, 2021 at 03:36 PM
-- Server version: 10.4.13-MariaDB
-- PHP Version: 7.4.7

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `siobel`
--

-- --------------------------------------------------------

--
-- Table structure for table `dosens`
--

CREATE TABLE `dosens` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `jurusan_id` int(10) UNSIGNED DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nidn` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosens`
--

INSERT INTO `dosens` (`id`, `user_id`, `jurusan_id`, `nama`, `nidn`, `created_at`, `updated_at`) VALUES
(1, 2, 20, 'dosen 1', '11111', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(2, 3, 20, 'dosen 2', '22222', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(3, 4, 20, 'dosen 3', '33333', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(4, 5, 20, 'dosen 4', '44444', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(5, 6, 20, 'dosen 5', '55555', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(6, 12, NULL, 'Dra.Ec. Niniek Imaningsih, MP', '196111201987032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(7, 13, NULL, 'Cholid Fadil. S.Sos, M.Pd', '374100802651', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(8, 14, NULL, 'Prof.Dr. Syamsul Huda, SE, MT', '195908281990031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(9, 15, NULL, 'Dra. Endang Iryanti, MM', '196201081990032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(10, 16, NULL, 'Drs.Ec. Hery Pujoprastyono, MM', '196203181988031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(11, 17, NULL, 'Dr. Indrawati Yuhertiana, MM.Ak, CA, CMA', '196610171993032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(12, 18, NULL, 'Drs.Ec. R. Sjarif Hidajat, M.Si', '196006141988031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(13, 19, NULL, 'Drs. H. Zawawi, SE, M.Pd, MM', '370069600601', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(14, 20, NULL, 'Ir. Sigit Dwi Nugroho, M.Si', '195906281988031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(15, 21, NULL, 'Ir. Mulyanto, M.Si', '195702231990031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(16, 22, NULL, 'Dr. Ir. Ramdan Hidayat, MS', '19620205198703100000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(17, 23, NULL, 'Drh. Wiludjeng Widajati, MP', '196102031993032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(18, 24, NULL, 'Ir. Didik Utomo Pribadi, MP', '196112021989031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(19, 25, NULL, 'Ir. Guniarti, MM', '195807161990032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(20, 26, NULL, 'Ir. Mu’tasim Billah, MT', '196005041987031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(21, 27, NULL, 'Ir. Sutiyono, MT', '196007131987031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(22, 28, NULL, 'Ir. Akmal Suryadi, MT', '196501121990031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(23, 29, NULL, 'Dr. Bambang Priyanto, SU', '195012031977031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(24, 30, NULL, 'Ir. Mohamad Mirwan, ST., MT', '376020401931', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(25, 31, NULL, 'Drs. Imam Gozali, MM', '196509101993031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(26, 32, NULL, 'Dra. Sri Wibawani,M.Si', '196704061994032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(27, 33, NULL, 'Kalvin Edo Wahyudi, S.Sos., M. KP', '17119890218005', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(28, 34, NULL, 'Dr. I Gede Susrama Mas Diyasa, ST, MT', '370060602101', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(29, 35, NULL, 'Dr. Jojok Dwiridotjahjono., M.Si', '3701195000421', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(30, 36, NULL, 'Ir. Purwadi, MP', '196207191990031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(31, 37, NULL, 'Drs. Saifuddin Zuhri, M.Si', '370069400351', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(32, 38, NULL, 'Dr. Lukman Arif, M.Si', '196411021994031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(33, 39, NULL, 'Dr. Suprapto, MM', '3578061412550000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(34, 40, NULL, 'Prihandono Wibowo, M.Hub.Int', '198702092018031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(35, 41, NULL, 'Nurul Azizah, S.AB, M.AB', '17219910501002', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(36, 42, NULL, 'Ir. Yuliatin Ali Syamsiah, MM', '195907281991032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(37, 43, NULL, 'Dr. Sutrisno, SH., M.Hum', '196012121988031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(38, 44, NULL, 'Dra.Ec. Nurjanti Takarini, M.Si', '196508141991032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(39, 45, NULL, 'Panggung Handoko, SH. S.Sos., MM', '196609261992031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(40, 46, NULL, 'Chrystia Aji Putra.,S.Kom ., MT', '386101002961', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(41, 47, NULL, 'Dr. Ir. Ni Ketut Sari, MT', '196507311992032000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(42, 48, NULL, 'Asif Faroqi, S.Kom, M. Kom', '198705192018031000', '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(43, 49, NULL, 'Tri Lathif Mardi Suryanto, S.Kom, MT', '389021303521', '2021-01-10 14:09:34', '2021-01-10 14:09:34');

-- --------------------------------------------------------

--
-- Table structure for table `dosen_kelas`
--

CREATE TABLE `dosen_kelas` (
  `kelas_id` int(10) UNSIGNED NOT NULL,
  `dosen_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dosen_kelas`
--

INSERT INTO `dosen_kelas` (`kelas_id`, `dosen_id`, `created_at`, `updated_at`) VALUES
(1, 12, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(2, 13, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(3, 14, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(4, 12, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(5, 9, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(6, 9, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(7, 10, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(8, 9, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(9, 10, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(10, 9, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(11, 10, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(12, 10, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(13, 11, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(14, 12, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(15, 12, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(16, 12, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(17, 7, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(18, 13, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(19, 12, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(20, 14, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(21, 14, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(22, 15, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(23, 15, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(24, 16, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(24, 17, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(25, 17, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(25, 18, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(26, 17, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(27, 18, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(27, 19, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(28, 16, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(28, 19, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(29, 20, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(30, 20, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(31, 20, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(32, 21, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(33, 21, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(34, 22, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(35, 22, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(36, 22, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(37, 23, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(38, 23, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(39, 20, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(40, 20, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(41, 24, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(42, 24, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(43, 24, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(44, 25, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(45, 25, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(46, 25, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(47, 26, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(47, 27, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(48, 26, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(48, 27, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(49, 26, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(49, 28, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(50, 26, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(50, 28, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(51, 29, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(51, 30, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(52, 29, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(52, 30, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(53, 29, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(53, 30, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(54, 29, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(54, 30, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(55, 31, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(56, 28, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(57, 32, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(58, 32, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(59, 33, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(60, 33, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(61, 34, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(61, 35, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(62, 34, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(62, 35, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(63, 34, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(64, 25, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(65, 36, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(66, 25, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(67, 36, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(68, 37, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(68, 38, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(69, 9, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(69, 39, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(70, 37, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(70, 38, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(71, 37, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(71, 38, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(72, 9, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(72, 39, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(73, 17, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(74, 40, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(75, 40, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(76, 40, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(77, 41, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(78, 42, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(79, 43, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(80, 1, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(80, 2, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(81, 3, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(82, 4, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(83, 5, '2021-01-10 14:09:34', '2021-01-10 14:09:34');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `fakultas`
--

CREATE TABLE `fakultas` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `fakultas`
--

INSERT INTO `fakultas` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'Ekonomi dan Bisnis', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 'Pertanian', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 'Teknik', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(4, 'Ilmu sosial dan Ilmu Politik', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(5, 'Arsitektur dan Desain', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(6, 'Hukum', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(7, 'Ilmu Komputer', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(8, 'Fakultas A (hanya untuk testing)', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `indikators`
--

CREATE TABLE `indikators` (
  `id` int(10) UNSIGNED NOT NULL,
  `rubrik_id` int(10) UNSIGNED DEFAULT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `indikators`
--

INSERT INTO `indikators` (`id`, `rubrik_id`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 1, 'Menjaga tanah air dan pekarangan serta seluruh ruang wilayah Indonesia', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 1, 'Jiwa dan raganya bangga sebagai bangsa Indonesia', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 1, 'Jiwa patriotisme terhadap bangsa dan negaranya', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(4, 1, 'Menjaga nama baik bangsa dan negara/ Memberikan konstribusi pada kemajuan bangsa dan negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(5, 1, 'Bangga menggunakan hasil produk bangsa Indonesia', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(6, 2, 'Berpartisipasi aktif dalam organisasi kemasyarakatan, profesi maupun politik', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(7, 2, 'Menjalankan hak dan kewajiban sebagai warga negara sesuai peraturan perundang-undangan yang berlaku', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(8, 2, 'Ikut serta dalam pemilihan umum', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(9, 2, 'Berpikir, bersikap dan berbuat yang terbaik bagi bangsa dan negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(10, 2, 'Berpartisipasi dalam menjaga kedaulatan bangsa dan negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(11, 3, 'Paham nilai-nilai dalam pancasila', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(12, 3, 'Mengamalkan nilai-nilai pancasila dalam kehidupan sehari-hari', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(13, 3, 'Mengamalkan nilai-nilai pancasila dalam kehidupan sehari-hari', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(14, 3, 'Senantiasa mengembangkan nilai-nilai pancasila', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(15, 4, 'Bersedia mengorbankan waktu, tenaga, dan pikirannya untuk kemajuan bangsa dan negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(16, 4, 'Siap membela bangsa dan negara dari berbagai macam ancaman', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(17, 4, 'Berpartisipasi aktif dalam pembangunan masyarakat, bangsa dan negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(18, 4, 'Gemar membantu sesama warga negara yang mengalami kesulitan', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(19, 4, 'Yakin dan percaya bahwa pengorbanan untuk bangsa dan negaranya tidak sia-sia', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(20, 5, 'Memiliki kecerdasan emosional dan spiritual serta intelejensia', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(21, 5, 'Senantiasa memelihara jiwa dan raga', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(22, 5, 'Senantiasa bersyukur dan berdoa atas kenikmatan yang telah diberikan Tuhan Yang Maha Esa', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(23, 5, 'Gemar Berolahraga', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(24, 5, 'Senantiasa menjaga kesehatan', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(25, 5, 'Memiliki pengetahuan tentang Peraturan Baris Berbaris (PBB)', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `jurusans`
--

CREATE TABLE `jurusans` (
  `id` int(10) UNSIGNED NOT NULL,
  `fakultas_id` int(10) UNSIGNED NOT NULL,
  `kode` varchar(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jurusans`
--

INSERT INTO `jurusans` (`id`, `fakultas_id`, `kode`, `nama`, `created_at`, `updated_at`) VALUES
(1, 1, '011', 'Ekonomi Pembangunan', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 1, '012', 'Manajemen', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 1, '013', 'Akuntansi', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(4, 2, '024', 'Agribisnis', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(5, 2, '025', 'Agriteknologi', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(6, 3, '031', 'Teknik Kimia', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(7, 3, '032', 'Teknik Industri', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(8, 3, '033', 'Teknologi Pangan', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(9, 3, '034', 'Teknik Lingkungan', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(10, 3, '035', 'Teknik Sipil', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(11, 4, '041', 'Administrasi Publik', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(12, 4, '042', 'Administrasi Bisnis', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(13, 4, '043', 'Ilmu Komunikasi', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(14, 4, '044', 'Hubungan Internasional', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(15, 5, '051', 'Arsitektur', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(16, 5, '052', 'Desain Komunikasi Visual', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(17, 6, '071', 'Ilmu Hukum', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(18, 7, '081', 'Informatika', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(19, 7, '082', 'Sistem Informasi', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(20, 8, 'XXX', 'Jurusan A (hanya untuk testing)', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `kegiatans`
--

CREATE TABLE `kegiatans` (
  `id` int(10) UNSIGNED NOT NULL,
  `indikator_id` int(10) UNSIGNED DEFAULT NULL,
  `tipe_submisi_id` int(10) UNSIGNED DEFAULT NULL,
  `sifat` tinyint(4) DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_poin` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kegiatans`
--

INSERT INTO `kegiatans` (`id`, `indikator_id`, `tipe_submisi_id`, `sifat`, `nama`, `max_poin`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'Bercocok tanam', 3, NULL, NULL),
(2, 1, 1, 2, 'Memilah sampah', 3, NULL, NULL),
(3, 2, 1, 1, 'Memakai batik pada saat kuliah', 3, NULL, NULL),
(4, 2, 1, 2, 'Menggunakan atribut lambang negara pada perangkat pribadi', 5, NULL, NULL),
(5, 3, 3, 1, 'Menyanyikan lagu nasional', 5, NULL, NULL),
(6, 4, 1, 2, 'Berprestasi pada lomba/kompetisi tingkat nasional maupun regional (pada tahun 2020)', 10, NULL, NULL),
(7, 5, 1, 2, 'Makan makanan tradisional', 3, NULL, NULL),
(8, 5, 1, 2, 'Menggunakan produk Indonesia', 3, NULL, NULL),
(9, 6, 1, 2, 'Menjadi pengurus aktif dalam organisasi kemasyarakatan', 5, NULL, NULL),
(10, 6, 1, 2, 'Menjadi pengurus aktif dalam organisasi keagamaan', 5, NULL, NULL),
(11, 7, 1, 1, 'Memiliki E-KTP / SIM / BPJS', 2, NULL, NULL),
(12, 7, 1, 2, 'Berkendara dengan kelengkapan standard dan sesuai peraturan lalu lintas', 2, NULL, NULL),
(13, 8, 1, 2, 'Aktif sebagai pemilih pada pilkada maupun pemilu', 3, NULL, NULL),
(14, 8, 1, 2, 'Aktif sebagai panitia pemilu', 3, NULL, NULL),
(15, 9, 1, 1, 'Mengibarkan bendera merah putih pada tgl 10 November', 5, NULL, NULL),
(16, 9, 1, 2, 'Mengunjungi/ ziarah taman makam pahlawan atau museum', 7, NULL, NULL),
(17, 9, 1, 1, 'Mengunjungi/ ziarah taman makam pahlawan atau museum', 4, NULL, NULL),
(18, 10, 1, 2, 'Belanja menggunakan rupiah', 2, NULL, NULL),
(19, 10, 1, 2, 'Melaksanakan kegiatan wirausaha', 5, NULL, NULL),
(20, 11, 3, 1, 'Melafalkan sila-sila pancasila', 5, NULL, NULL),
(21, 12, 3, 1, 'Membaca kitab suci agama yang dianut', 5, NULL, NULL),
(22, 13, 3, 1, 'Memiliki pertemanan dengan yang berbeda suku maupun agama', 5, NULL, NULL),
(23, 14, 3, 1, '(Bebas, silakan tentukan sendiri sila berapa yang anda pilih)', 5, NULL, NULL),
(24, 15, 1, 2, 'Membuat artikel bertema bela negara yang dimuat di media cetak / elektronik', 9, NULL, NULL),
(25, 15, 1, 1, 'Membuat artikel bertema bela negara yang dimuat di blog pribadi', 4, NULL, NULL),
(26, 16, 1, 2, 'Ikut serta dalam kegiatan siskamling', 5, NULL, NULL),
(27, 16, 1, 2, 'Ikut serta dalam kegiatan gugus covid', 7, NULL, NULL),
(28, 16, 1, 2, 'Ikut serta kegiatan anti narkoba', 7, NULL, NULL),
(29, 17, 1, 1, 'Kampanye poster bela negara di akun medsos pribadi masing-masing', 4, NULL, NULL),
(30, 17, 1, 2, 'Menjadi pengurus organisasi lingkungan / masyarakat', 5, NULL, NULL),
(31, 18, 1, 2, 'Menjadi tutor pembelajaran', 5, NULL, NULL),
(32, 18, 1, 2, 'Aktif donor darah', 8, NULL, NULL),
(33, 18, 1, 2, 'Relawan bencana alam', 10, NULL, NULL),
(34, 19, 1, 1, 'Menolong orang lain tanpa pamrih atau imbalan apapun juga', 3, NULL, NULL),
(35, 20, 1, 2, 'Menunjukkan prestasi dari bidang/ ilmu yang di pelajarinya', 8, NULL, NULL),
(36, 21, 1, 1, 'Aktivitas besama keluarga', 3, NULL, NULL),
(37, 22, 1, 1, 'Menunjukkan keaktifandalam kegiatan keagamaan sesuai agama yang dianut/ diyakini', 3, NULL, NULL),
(38, 23, 3, 2, 'Olah raga joging / berlari', 3, NULL, NULL),
(39, 23, 3, 2, 'Olah raga joging / berlari', 3, NULL, NULL),
(40, 23, 3, 2, 'Olah raga push up', 3, NULL, NULL),
(41, 23, 3, 2, 'Olah raga lain', 3, NULL, NULL),
(42, 24, 1, 1, 'Menggunakan masker ketika bepergian', 3, NULL, NULL),
(43, 24, 1, 2, 'Gemar mengkonsumsimakanan sehat / buah / sayuran (khususnya produk lokal Indonesia)', 3, NULL, NULL),
(44, 25, 3, 2, 'Melakukan kegiatan / praktek gerakan baris berbaris perorangan atau melakukan kegiatan yg didasari sikap PBB. (contohnya: berdiri dg sikap sempurna saat mendengarkan lagu kebangsaan) atau pratek memimpin orang lain melakukan baris berbaris', 3, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kelas`
--

CREATE TABLE `kelas` (
  `id` int(10) UNSIGNED NOT NULL,
  `jurusan_id` int(10) UNSIGNED DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kelas`
--

INSERT INTO `kelas` (`id`, `jurusan_id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 1, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 1, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 1, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(4, 1, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(5, 2, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(6, 2, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(7, 2, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(8, 2, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(9, 2, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(10, 2, 'F', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(11, 2, 'J', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(12, 2, 'K', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(13, 3, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(14, 3, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(15, 3, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(16, 3, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(17, 3, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(18, 3, 'F', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(19, 3, 'J', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(20, 4, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(21, 4, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(22, 4, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(23, 4, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(24, 5, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(25, 5, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(26, 5, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(27, 5, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(28, 5, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(29, 6, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(30, 6, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(31, 6, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(32, 6, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(33, 6, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(34, 7, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(35, 7, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(36, 7, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(37, 7, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(38, 7, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(39, 8, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(40, 8, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(41, 9, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(42, 9, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(43, 9, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(44, 10, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(45, 10, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(46, 10, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(47, 11, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(48, 11, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(49, 11, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(50, 11, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(51, 12, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(52, 12, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(53, 12, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(54, 12, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(55, 13, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(56, 13, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(57, 13, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(58, 13, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(59, 13, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(60, 13, 'F', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(61, 14, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(62, 14, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(63, 14, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(64, 15, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(65, 15, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(66, 16, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(67, 16, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(68, 17, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(69, 17, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(70, 17, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(71, 17, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(72, 17, 'E', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(73, 18, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(74, 18, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(75, 18, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(76, 18, 'D', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(77, 19, 'A', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(78, 19, 'B', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(79, 19, 'C', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(80, 20, 'Kelas A (hanya untuk testing)', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(81, 20, 'Kelas B (hanya untuk testing)', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(82, 20, 'Kelas C (hanya untuk testing)', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(83, 20, 'Kelas D (hanya untuk testing)', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(10) UNSIGNED NOT NULL,
  `event` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `request` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `response` longtext COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswas`
--

CREATE TABLE `mahasiswas` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `jurusan_id` int(10) UNSIGNED DEFAULT NULL,
  `kelas_id` int(10) UNSIGNED DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `npm` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswas`
--

INSERT INTO `mahasiswas` (`id`, `user_id`, `jurusan_id`, `kelas_id`, `nama`, `npm`, `created_at`, `updated_at`) VALUES
(1, 7, 4, 80, 'mahasiswa 1', '101010101', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(2, 8, 5, 80, 'mahaiswa 2', '202020202', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(3, 9, 5, 81, 'mahaiswa 3', '303030303', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(4, 10, 5, 82, 'mahaiswa 4', '404040404', '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(5, 11, 5, 83, 'mahaiswa 5', '505050505', '2021-01-10 14:09:32', '2021-01-10 14:09:32');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2019_08_19_000000_create_failed_jobs_table', 1),
(3, '2020_11_25_225839_create_logs_table', 1),
(4, '2020_11_25_230903_create_rubriks_table', 1),
(5, '2020_11_26_003159_create_roles_table', 1),
(6, '2020_11_26_003552_create_indikators_table', 1),
(7, '2020_11_26_004310_create_jurusans_table', 1),
(8, '2020_11_26_004444_create_fakultas_table', 1),
(9, '2020_11_26_004539_create_submisis_table', 1),
(10, '2020_11_26_004559_create_tipe_submisis_table', 1),
(11, '2020_11_26_020158_create_kelas_table', 1),
(12, '2020_12_14_023410_create_kegiatans_table', 1),
(13, '2020_12_26_215442_create_mahasiswas_table', 1),
(14, '2020_12_26_215826_create_dosens_table', 1),
(15, '2020_12_30_001758_create_nilai_totals_table', 1),
(16, '2021_01_03_114650_create_dosen_kelas_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `nilai_totals`
--

CREATE TABLE `nilai_totals` (
  `id` int(10) UNSIGNED NOT NULL,
  `mahasiswa_id` int(10) UNSIGNED DEFAULT NULL,
  `nilai_total` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'admin', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 'dosen', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 'mahasiswa', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `rubriks`
--

CREATE TABLE `rubriks` (
  `id` int(10) UNSIGNED NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rubriks`
--

INSERT INTO `rubriks` (`id`, `keterangan`, `created_at`, `updated_at`) VALUES
(1, 'Nilai Cinta Tanah Air', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 'Nilai Kesadaran Berbangsa dan Bernegara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 'Nilai Keyakinan Pancasila Sebagai Ideologi Negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(4, 'Nilai Rela Berkorban Untuk Bangsa dan Negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(5, 'Nilai Memiliki Kemampuan Awal Bela Negara', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `submisis`
--

CREATE TABLE `submisis` (
  `id` int(10) UNSIGNED NOT NULL,
  `mahasiswa_id` int(10) UNSIGNED DEFAULT NULL,
  `kegiatan_id` int(10) UNSIGNED DEFAULT NULL,
  `path` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nilai` int(11) NOT NULL DEFAULT 0,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tipe_submisis`
--

CREATE TABLE `tipe_submisis` (
  `id` int(10) UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tipe_submisis`
--

INSERT INTO `tipe_submisis` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(1, 'dokumen', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(2, 'gambar', '2021-01-10 14:09:31', '2021-01-10 14:09:31'),
(3, 'video', '2021-01-10 14:09:31', '2021-01-10 14:09:31');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL DEFAULT 3,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `email`, `password`, `token`, `created_at`, `updated_at`) VALUES
(1, 1, 'siobeladmin@gmail.com', '$2y$10$4yi9eO9e/W7vwHb0xkYZJOR2jV2KIIFFj5FfKRmHVnbGOFN4vU1aC', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(2, 2, 'dosen1@gmail.com', '$2y$10$nmdp/dIlXbv3YaBgTFo0T.RPPHMtDRO.1kPHUnJAo1vqYmoW4lble', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(3, 2, 'dosen2@gmail.com', '$2y$10$u7f63w.4AEI5MKgyIg9Q/OCisO0hVmJknLgEm7dxKv64ipKbbCCLK', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(4, 2, 'dosen3@gmail.com', '$2y$10$v/Ds8POsL2KQ5Pov4ynLZ.kQDMsDwym2JuTX99fxcCYk6Yo2VSI5S', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(5, 2, 'dosen4@gmail.com', '$2y$10$4Q1aZgNYVXUG15k8a/8z8u/xDAkuxGbAOKq.W8NBOXtKiRTde/WDS', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(6, 2, 'dosen5@gmail.com', '$2y$10$VOcHl0l7nsKUwg8E9xTN7evjBXD/xKuIlX6fQSuJC8f8axRiukFLC', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(7, 3, 'mahasiswa1@gmail.com', '$2y$10$98n17sPrdJRJzA6J.pqTJ.IYUzrCBFui5s4BzPeaW2NMLQjgwfWe6', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(8, 3, 'mahasiswa2@gmail.com', '$2y$10$fJPqTaZ693SkYhATL7kPmesa3JV5Y.hGi553zut.pGa7BYfWuyPi6', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(9, 3, 'mahasiswa3@gmail.com', '$2y$10$rcnR9PnILLJYk2aWk4F4gOqqZ50rdTTOeYzShfOY2EvBmchrvpdGy', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(10, 3, 'mahasiswa4@gmail.com', '$2y$10$aWzKH.pIsD17WJJ1KkO0B.8M95HorlFOHKxZcMGjDPcFL1O9Wzo1C', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(11, 3, 'mahasiswa5@gmail.com', '$2y$10$4EAJ28XPsXb1mviky/1/revtDXtig65EcljdrxSYLMi4T3vulavgW', NULL, '2021-01-10 14:09:32', '2021-01-10 14:09:32'),
(12, 2, 'imaningsih', '$2y$10$H7U5JExkHUzCdgNzFL.xROPOQ2R8QMP/nV0.AmdfRkZrOHgmGHMZ2', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(13, 2, 'fadil', '$2y$10$yQx6vwlSlDH6kgnBZKJ09.BnUnsac3NsOaJJnKVjjnwR8TeuhC.Tm', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(14, 2, 'huda', '$2y$10$wecM3qrKudLZKGqwTrRyeu2WMNRKLrWJcakiJjBKanDJ6ZgvCSCNO', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(15, 2, 'iryanti', '$2y$10$24FqqXr7qluNeAR18WsAz.gOaRWBaLIQBaCH0V6G1KozPZd3fGtcy', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(16, 2, 'pujoprastyono', '$2y$10$BRtl6D8MTSEjZduWneHPhup/lfnO2BNtqB9RcQ2rCdTa3wNTXfSyG', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(17, 2, 'yuhertiana', '$2y$10$mSKCg96fqbmrYuWpTOh7ee9IL8UdavK3Lk6JCc5I.keVxeqTHjHue', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(18, 2, 'hidajat', '$2y$10$vPN32xMquPy8gNARNHQb3uzu/l1y8kJiFMxkh1mBZhjNFB.WDfgH2', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(19, 2, 'zawawi', '$2y$10$TPpAW3icFPeoNw3n22/Y.uj5ZCK6dvlFQF40nWcgVti1CQjOmsLHS', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(20, 2, 'nugroho', '$2y$10$fzwkXqXmqvWjaTg217VuWupfx4hbGUJ/3KHU2jk6AJm4u6csUX5XC', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(21, 2, 'mulyanto', '$2y$10$r3mkar8NLDpwCGmuEdStle.xieNUx1QULjmEz/A1830uCRiDPD1Mu', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(22, 2, 'hidayat', '$2y$10$pVNglIzjUIc4.weIEsFGVeXYAhNxMIOKexEkkMAxlKgC4rCT4ANNu', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(23, 2, 'widajati', '$2y$10$WgzILSyuHyK8LxNL1qukqeygiPNDcJEn87h3qa.LWbByB1unAiBu6', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(24, 2, 'pribadi', '$2y$10$e166ykTXRmACZ/qmRXWQnun7fAfU5amHo/9gc/Ku5yzQ5Umdjo2WW', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(25, 2, 'guniarti', '$2y$10$fJkOx91WXibnple3dzeRiOmbrcJX2/pEvlnKXXQLyh/ilkKbeb266', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(26, 2, 'billah', '$2y$10$arMM1xxomz6HhbwUgMcjTekf6GXX7cIYI2l2wDCmQDpPmOTjdSAU2', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(27, 2, 'sutiyono', '$2y$10$dZaO9nARr8ntgY6Xs7sBze/of7rVrSyUKa4Rms2H8uxJ.BWMGxVjW', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(28, 2, 'suryadi', '$2y$10$/8GrqqPln1fjOg5UjbdcB.GltsaKq2YWOvByVUYz9KnyDVYQHfala', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(29, 2, 'priyanto', '$2y$10$9TGOZl8UJf444LgKFwKn/eApRrtWaC/JsBb7oqktvUpsnfDlbisO.', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(30, 2, 'mirwan', '$2y$10$g/0eSJzihppK4Z2Kge9ym.smU/FaswyMWvVOBmLO7lQKSrHf31.pu', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(31, 2, 'gozali', '$2y$10$ujot3RfXd8kxutS8X8O6lOhfjrRytTpVVn1qGItOUR22uZOhSzxL6', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(32, 2, 'wibawani', '$2y$10$W1axILESN5c91fJb7BBFuOtBxb38pwGjVceBY8oLPDQVowpZloEPe', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(33, 2, 'wahyudi', '$2y$10$QtjWwGZ5tF1CKiIfCTsln.68U2Dz4/QMXkKPlsJkVWSpJjNX1SE56', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(34, 2, 'diyasa', '$2y$10$Wn/jO8XruC3dWWOBN71bCeQp1FqHYEIqfaREDbhqN1tI3Ucj1MM5m', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(35, 2, 'dwiridotjahjono', '$2y$10$ovlDuIrQwdqYPYTrIA.ulOXxLwFAiUpOKlyqj27YDOP8d7nhsT/zK', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(36, 2, 'purwadi', '$2y$10$bEVxyZ9v3jCx/C60jqFCGeQ0/fjes8tpN3456MjnvYsJEGpYK3Yky', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(37, 2, 'zuhri', '$2y$10$SuB/ZyOK8Q1Bnq7i8W93YOantU1984B1iZ1S11jGrncSNNqhnjEpS', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(38, 2, 'arif', '$2y$10$FglGhm94JIqIH9xqun0nBeEKalPk6bD5M7ASxJ/a2UiwHUjv.Xoyu', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(39, 2, 'suprapto', '$2y$10$.O6QfupNKe/RGfNIB4s0y.AfKMIYh87eLqV8ArZf/306YQEsS/JlG', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(40, 2, 'wibowo', '$2y$10$4Df8MmUZhvis6TJGGfQ4jut2wWojgQfQH3lJ8ycbSws8CBkBN9Jw2', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(41, 2, 'azizah', '$2y$10$x7DKqf9ByGfI0ze2/Oez0uULPt4Hl5ELb7O7LsZ1RFEn32BGQToOi', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(42, 2, 'syamsiah', '$2y$10$n0sV9lnke/HZ46cX2xB23O7kbPd8IWT6SSIAcB1V.sQrEk/YvE8ny', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(43, 2, 'sutrisno', '$2y$10$7HeWlJunX/ZKo8ByFI8RVuQtBWaoLDhgx1YfCeSjEQJ0QZ9X03sPC', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(44, 2, 'takarini', '$2y$10$4wvexwVvAl.qNpzSJTtQmu1bWNV0p92m7aqtWGEc9hBWNQSxQoA.m', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(45, 2, 'handoko', '$2y$10$ezsnUSp7VYji.buNDV4q8e..0s3JgYQyCAzrl84FcSwyFn.june26', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(46, 2, 'putra', '$2y$10$Ti89QgwzxIkr1DE7iorqD.fICUEWKQCUVEU5qqUVeWL8.ACZzmQUC', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(47, 2, 'sari', '$2y$10$2YecW7Y6b/kYK8loexlAlungGbixUWLQTX3FshpsiHo.riH4N030K', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(48, 2, 'faroqi', '$2y$10$CMcHQeDDGlHFSi3Hp8uUxOXfAt50.UPMBm75Yv74uWR3ofaarhzlm', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34'),
(49, 2, 'suryanto', '$2y$10$fHjoHFnjSgDjgoep6HmOU.LuNOfYiUAN2vlrjAwTe2N0dVjaIfm7K', NULL, '2021-01-10 14:09:34', '2021-01-10 14:09:34');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dosens`
--
ALTER TABLE `dosens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dosen_kelas`
--
ALTER TABLE `dosen_kelas`
  ADD PRIMARY KEY (`kelas_id`,`dosen_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `fakultas`
--
ALTER TABLE `fakultas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `indikators`
--
ALTER TABLE `indikators`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `jurusans`
--
ALTER TABLE `jurusans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kegiatans`
--
ALTER TABLE `kegiatans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `kelas`
--
ALTER TABLE `kelas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `nilai_totals`
--
ALTER TABLE `nilai_totals`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rubriks`
--
ALTER TABLE `rubriks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `submisis`
--
ALTER TABLE `submisis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tipe_submisis`
--
ALTER TABLE `tipe_submisis`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dosens`
--
ALTER TABLE `dosens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fakultas`
--
ALTER TABLE `fakultas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `indikators`
--
ALTER TABLE `indikators`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `jurusans`
--
ALTER TABLE `jurusans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `kegiatans`
--
ALTER TABLE `kegiatans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=84;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `nilai_totals`
--
ALTER TABLE `nilai_totals`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `rubriks`
--
ALTER TABLE `rubriks`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `submisis`
--
ALTER TABLE `submisis`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tipe_submisis`
--
ALTER TABLE `tipe_submisis`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
