-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 31, 2020 at 04:34 PM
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
-- Table structure for table `anggota_kelas`
--

CREATE TABLE `anggota_kelas` (
  `id` int(10) UNSIGNED NOT NULL,
  `kelas_id` int(10) UNSIGNED DEFAULT NULL,
  `dosen_id` int(10) UNSIGNED DEFAULT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(1, 2, 2, 'dosen 1', '11111', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 3, 3, 'dosen 2', '22222', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(1, 'Ekonomi dan Bisnis', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 'Pertanian', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 'Teknik', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(4, 'Ilmu sosial dan Ilmu Politik', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(5, 'Arsitektur dan Desain', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(6, 'Hukum', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(7, 'Ilmu Komputer', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(1, 1, 'Menjaga tanah air dan pekarangan serta seluruh ruang wilayah Indonesia', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 1, 'Jiwa dan raganya bangga sebagai bangsa Indonesia', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 1, 'Jiwa patriotisme terhadap bangsa dan negaranya', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(4, 1, 'Menjaga nama baik bangsa dan negara/ Memberikan konstribusi pada kemajuan bangsa dan negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(5, 1, 'Bangga menggunakan hasil produk bangsa Indonesia', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(6, 2, 'Berpartisipasi aktif dalam organisasi kemasyarakatan, profesi maupun politik', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(7, 2, 'Menjalankan hak dan kewajiban sebagai warga negara sesuai peraturan perundang-undangan yang berlaku', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(8, 2, 'Ikut serta dalam pemilihan umum', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(9, 2, 'Berpikir, bersikap dan berbuat yang terbaik bagi bangsa dan negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(10, 2, 'Berpartisipasi dalam menjaga kedaulatan bangsa dan negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(11, 3, 'Paham nilai-nilai dalam pancasila', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(12, 3, 'Mengamalkan nilai-nilai pancasila dalam kehidupan sehari-hari', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(13, 3, 'Mengamalkan nilai-nilai pancasila dalam kehidupan sehari-hari', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(14, 3, 'Senantiasa mengembangkan nilai-nilai pancasila', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(15, 4, 'Bersedia mengorbankan waktu, tenaga, dan pikirannya untuk kemajuan bangsa dan negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(16, 4, 'Siap membela bangsa dan negara dari berbagai macam ancaman', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(17, 4, 'Berpartisipasi aktif dalam pembangunan masyarakat, bangsa dan negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(18, 4, 'Gemar membantu sesama warga negara yang mengalami kesulitan', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(19, 4, 'Yakin dan percaya bahwa pengorbanan untuk bangsa dan negaranya tidak sia-sia', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(20, 5, 'Memiliki kecerdasan emosional dan spiritual serta intelejensia', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(21, 5, 'Senantiasa memelihara jiwa dan raga', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(22, 5, 'Senantiasa bersyukur dan berdoa atas kenikmatan yang telah diberikan Tuhan Yang Maha Esa', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(23, 5, 'Gemar Berolahraga', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(24, 5, 'Senantiasa menjaga kesehatan', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(25, 5, 'Memiliki pengetahuan tentang Peraturan Baris Berbaris (PBB)', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(1, 1, '011', 'Ekonomi Pembangunan', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 1, '012', 'Manajemen', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 1, '013', 'Akuntansi', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(4, 2, '024', 'Agriteknologi', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(5, 2, '025', 'Agribisnis', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(6, 3, '031', 'Teknik Kimia', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(7, 3, '032', 'Teknik Industri', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(8, 3, '033', 'Teknologi Pangan', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(9, 3, '034', 'Teknik Lingkungan', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(10, 3, '035', 'Teknik Sipil', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(11, 4, '041', 'Administrasi Publik', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(12, 4, '042', 'Administrasi Bisnis', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(13, 4, '043', 'Ilmu Komunikasi', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(14, 4, '044', 'Hubungan Internasional', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(15, 5, '051', 'Arsitektur', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(16, 5, '052', 'Desain Komunikasi Visual', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(17, 6, '071', 'Ilmu Hukum', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(18, 7, '081', 'Informatika', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(19, 7, '082', 'Sistem Informasi', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(11, 7, 2, 1, 'Memiliki E-KTP / SIM / BPJS', 2, NULL, NULL),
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
  `anggota_kelas_id` int(10) UNSIGNED DEFAULT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `npm` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswas`
--

INSERT INTO `mahasiswas` (`id`, `user_id`, `jurusan_id`, `anggota_kelas_id`, `nama`, `npm`, `created_at`, `updated_at`) VALUES
(1, 4, 4, NULL, 'mahasiswa 1', '101010101', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 5, 5, NULL, 'mahaiswa 2', '202020202', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(7, '2020_11_26_004021_create_nilais_table', 1),
(8, '2020_11_26_004310_create_jurusans_table', 1),
(9, '2020_11_26_004444_create_fakultas_table', 1),
(10, '2020_11_26_004539_create_submisis_table', 1),
(11, '2020_11_26_004559_create_tipe_submisis_table', 1),
(12, '2020_11_26_020158_create_kelas_table', 1),
(13, '2020_12_14_023410_create_kegiatans_table', 1),
(14, '2020_12_26_215442_create_mahasiswas_table', 1),
(15, '2020_12_26_215826_create_dosens_table', 1),
(16, '2020_12_28_163103_create_anggota_kelas_table', 1),
(17, '2020_12_30_001758_create_nilai_totals_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `nilais`
--

CREATE TABLE `nilais` (
  `id` int(10) UNSIGNED NOT NULL,
  `mahasiswa_id` int(10) UNSIGNED DEFAULT NULL,
  `kegiatan_id` int(10) UNSIGNED DEFAULT NULL,
  `nilai` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `nilai_totals`
--

CREATE TABLE `nilai_totals` (
  `id` int(10) UNSIGNED NOT NULL,
  `mahasiswa_id` int(10) UNSIGNED DEFAULT NULL,
  `nilai_total` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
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
(1, 'admin', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 'dosen', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 'mahasiswa', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(1, 'Nilai Cinta Tanah Air', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 'Nilai Kesadaran Berbangsa dan Bernegara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 'Nilai Keyakinan Pancasila Sebagai Ideologi Negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(4, 'Nilai Rela Berkorban Untuk Bangsa dan Negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(5, 'Nilai Memiliki Kemampuan Awal Bela Negara', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

-- --------------------------------------------------------

--
-- Table structure for table `submisis`
--

CREATE TABLE `submisis` (
  `id` int(10) UNSIGNED NOT NULL,
  `mahasiswa_id` int(10) UNSIGNED DEFAULT NULL,
  `kegiatan_id` int(10) UNSIGNED DEFAULT NULL,
  `path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` tinyint(4) DEFAULT NULL,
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
(1, 'dokumen', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 'gambar', '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 'video', '2020-12-31 15:32:56', '2020-12-31 15:32:56');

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
(1, 1, 'siobeladmin@gmail.com', '$2y$10$n6hVNp5xur7YSnRMD/CAZuGLVJMjm5xvKgj0YNdHf3pqcaLB/0uKO', NULL, '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(2, 2, 'dosen1@gmail.com', '$2y$10$GEpwA7Qkv5mnlYPT5PKpJ.NDVrRowu225xz3esKOvil/gz1V088nK', NULL, '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(3, 2, 'dosen2@gmail.com', '$2y$10$SVaXqeHog7aysl5YPq906Omo8XDTu9MLIDA.1IPrJs06Uyuupql42', NULL, '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(4, 3, 'mahasiswa1@gmail.com', '$2y$10$.mKwSa2j0SvRqL7bsIobF.mugiKoIHtd2sFwsX4Qsx8cKKJAbOFkK', NULL, '2020-12-31 15:32:56', '2020-12-31 15:32:56'),
(5, 3, 'mahasiswa2@gmail.com', '$2y$10$h0DUeKK5gMQYHOVNnQZzDeJP.0pWlI.wax6nDeG8MRCvAp0pifAEu', NULL, '2020-12-31 15:32:56', '2020-12-31 15:32:56');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `anggota_kelas`
--
ALTER TABLE `anggota_kelas`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dosens`
--
ALTER TABLE `dosens`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `nilais`
--
ALTER TABLE `nilais`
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
-- AUTO_INCREMENT for table `anggota_kelas`
--
ALTER TABLE `anggota_kelas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dosens`
--
ALTER TABLE `dosens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `fakultas`
--
ALTER TABLE `fakultas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `indikators`
--
ALTER TABLE `indikators`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `jurusans`
--
ALTER TABLE `jurusans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `kegiatans`
--
ALTER TABLE `kegiatans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `kelas`
--
ALTER TABLE `kelas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `mahasiswas`
--
ALTER TABLE `mahasiswas`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `nilais`
--
ALTER TABLE `nilais`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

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
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
