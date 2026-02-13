-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 01, 2024 at 01:08 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lembah_harau`
--

-- --------------------------------------------------------

--
-- Table structure for table `account`
--

CREATE TABLE `account` (
  `id` varchar(7) NOT NULL,
  `username` varchar(255) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone` varchar(13) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `role_id` varchar(6) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `attraction`
--

CREATE TABLE `attraction` (
  `id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(50) NOT NULL,
  `status` varchar(10) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `address` varchar(100) NOT NULL,
  `price_for_package` int DEFAULT NULL,
  `open` time DEFAULT NULL,
  `close` time DEFAULT NULL,
  `employee_name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `description` text,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `video_url` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `attraction`
--

INSERT INTO `attraction` (`id`, `name`, `status`, `address`, `price_for_package`, `open`, `close`, `employee_name`, `phone`, `description`, `geom`, `lat`, `lng`, `video_url`, `created_at`, `updated_at`) VALUES
('A10', 'Kolam Pemandian Air Panas', 'Ordinary', 'Pakan Rabaa Tengah, Kabupaten Solok Selatan, Sumatera Barat', 0, '18:00:00', '03:00:00', 'Harau Sky', NULL, 'Kolam Pemandian Air Panas Pakan Rabaa merupakan salah satu destinasi wisata unggulan di Solok Selatan yang menawarkan pengalaman relaksasi di sumber air panas alami. Terletak di kaki perbukitan dengan pemandangan alam yang indah, kolam ini menjadi tempat yang populer bagi wisatawan yang ingin menikmati air panas yang dipercaya memiliki manfaat kesehatan, terutama untuk meredakan kelelahan dan nyeri otot.\r\n\r\n', 0x000000000106000000010000000103000000010000000a0000006076f39daf3f5940451dbe99d89bf6bf09d9ecb4b03f5940676fc4a0519cf6bf4af98943b43f59400dee5f7ee09bf6bf7b9f58d8b23f59402b0a7de3609bf6bfd5988217b33f59404165ccd9199bf6bf9778e588af3f5940fe582e1b429af6bf5f6d4332ab3f5940e3e4330f239bf6bff2492383ac3f59402bf31ab9859bf6bf8707c7faae3f59401e76f439f49bf6bf6076f39daf3f5940451dbe99d89bf6bf, '-1.41293232', '100.99505428', '', '2023-12-22 11:49:58', '2023-12-22 11:49:58'),
('A11', 'Puncak Langik Garden', 'Ordinary', 'Ps. Muara Labuh, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 0, '15:00:00', '23:00:00', 'Harau Sky', NULL, 'Puncak Langik Garden, yang terletak di Muaro Labuh, Solok Selatan, adalah destinasi wisata yang menawarkan pemandangan alam yang menakjubkan. Dengan ketinggian mencapai 1.200 mdpl, tempat ini menyuguhkan panorama hijau yang memukau dan suasana yang sejuk, ideal untuk beristirahat dan bersantai. Puncak Langik Garden dilengkapi dengan berbagai fasilitas, termasuk spot foto yang instagramable, gazebo, dan area bermain, menjadikannya tempat yang cocok untuk keluarga maupun pengunjung yang mencari pengalaman alam. Para pengunjung juga dapat menikmati berbagai aktivitas outdoor sambil merasakan keindahan alam Minangkabau yang kental.\r\n\r\n\r\n', 0x0000000001060000000100000001030000000100000005000000355308e3734359403536b04de98af7bf4383b26f76435940afef898a3d8af7bfc150f91378435940f4f0a3fb988af7bfe26aa4c27543594009e38dc0598bf7bf355308e3734359403536b04de98af7bf, '-1.47134791', '101.05408610', '', '2023-12-22 11:49:58', '2023-12-22 11:49:58'),
('A12', 'Watek Ducati', 'Ordinary', 'Ps. Muara Labuh, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 0, '15:00:00', '23:00:00', 'Harau Sky', NULL, 'Watek Ducati, terletak di Kecamatan Pauh Duo, Solok Selatan, adalah desa wisata yang menawarkan pengalaman unik di tengah kolam. Destinasi ini dikenal dengan kolam pemandian air panas dan dingin yang jernih, serta kolam ikan nila yang menyertainya. Selain itu, Watek Ducati menyediakan berbagai aktivitas menarik, termasuk wisata kuliner dengan ikan segar, atraksi edukatif, serta spot-spot menarik untuk keluarga dan komunitas. Dalam ajang Peduli Wisata Award Sumatera Barat 2024, Watek Ducati berhasil meraih posisi lima besar, mencerminkan potensinya sebagai destinasi wisata yang terus berkembang\r\n\r\n\r\n', 0x000000000106000000010000000103000000010000000c000000051f3e849a45594093b25e01794df8bfa916beb09a455940719ee614524df8bf4ac8a88b9a4559408495c0383b4df8bf2d513e79994559401654c4af284df8bfcc7ec51d99455940c5dfe8f5464df8bf6eea1aa798455940aea432cd7f4df8bf9bb00cac984559404ff77697d24df8bf19bc21359a4559403f48f490df4df8bf51a22fed9b455940ef7c4f25c34df8bf950505a39b4559407b6633187c4df8bf1eccaf0e9b455940d9200b5b704df8bf051f3e849a45594093b25e01794df8bf, '-1.51893544', '101.08753060', '', '2023-12-22 11:49:58', '2023-12-22 11:49:58'),
('A4', 'Menara Songket', 'Ordinary', 'Koto Baru, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 5000, '00:10:00', '22:00:00', NULL, NULL, 'Menara Songket merupakan ikon budaya Solok Selatan yang menggambarkan kekayaan tradisi tenun songket Minangkabau. Dengan desain unik dan lokasi strategis, menara ini menjadi salah satu daya tarik utama bagi wisatawan yang ingin menikmati keindahan seni lokal.', 0x00000000010600000001000000010300000001000000050000005c83961db843594006721817b2b4f7bfe1d8cb72be435940a18a011139b4f7bf9d467f20bf435940d14c233a0ab5f7bf9e3dcfb4ba435940c50e2b7decb5f7bf5c83961db843594006721817b2b4f7bf, '-1.48168729', '101.05831394', '', '2023-11-26 16:19:36', '2023-12-22 11:38:25'),
('A5', 'Ruang Terbuka Hijau Muaro Labuah', 'Ordinary', 'Ps. Muara Labuh, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27775', 0, '00:00:00', '23:59:00', NULL, NULL, 'Ruang Terbuka Hijau Muaro Labuah adalah area rekreasi yang nyaman di tengah kota, menawarkan suasana asri dengan pemandangan hijau yang menyegarkan. Tempat ini sering digunakan sebagai lokasi bersantai, berolahraga, atau berkumpul bersama keluarga.', 0x0000000001060000000100000001030000000100000005000000d7dd9fa177435940b7d3a86d4ba9f7bf6c7c07407b4359404d9da5b073a8f7bf9f2b86407e435940fe627aa16da9f7bf098d1ea27a4359409c14db961caaf7bfd7dd9fa177435940b7d3a86d4ba9f7bf, '-1.47882260', '101.05436873', '', '2023-11-26 16:26:07', '2023-12-22 11:31:35'),
('A6', 'Pujasera', 'Ordinary', 'Ps. Muara Labuh, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 2000, '09:00:00', '23:00:00', 'pemerintah', NULL, 'Pujasera Solok Selatan merupakan tempat kuliner yang populer dengan berbagai pilihan makanan khas daerah. Tersedia beragam jenis makanan mulai dari hidangan tradisional hingga modern yang disajikan dengan suasana yang nyaman dan ramah keluarga.', 0x0000000001060000000100000001030000000100000009000000d9dce99c69435940910450450cacf7bfd0ad19296a4359401d3ff98757acf7bf3dda35806e435940bf355dedb7abf7bf1666912d714359409d743c65f1aaf7bf96bad80e744359406bb81d8ef9a9f7bf04a3ab7472435940a4a32685d6a9f7bf2f6a6e796f435940b8ca27e2f7aaf7bf4b4afd866d435940c003bf3689abf7bfd9dce99c69435940910450450cacf7bf, '-1.47900568', '101.05388615', '', '2023-11-26 16:27:54', '2023-12-22 11:23:38'),
('A7', 'Kawasan Saribu Rumah Gadang', 'Unique', 'Koto Baru, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 0, '00:00:00', '23:59:00', 'Edo', NULL, 'Kawasan Saribu Rumah Gadang merupakan pusat warisan budaya Minangkabau yang terletak di Solok Selatan, menampilkan lebih dari seratus rumah gadang, rumah tradisional dengan arsitektur khas yang telah bertahan selama ratusan tahun. Kawasan ini menjadi cerminan nyata dari sistem kekerabatan <i>matrilineal</i> masyarakat Minangkabau, di mana rumah gadang diwariskan melalui garis ibu. Sebagian besar rumah gadang yang ada dibangun dengan kayu pilihan dan dihiasi dengan ukiran tradisional Minangkabau yang kaya makna filosofis, seperti motif <i>\"itiak pulang patang\"</i> dan <i>\"taluak paku,\"</i> yang melambangkan keharmonisan alam dan kehidupan.<br><br>\nStruktur bangunan rumah gadang yang menjulang tinggi dengan atap berbentuk gonjong (tanduk kerbau) menjadi ciri khas yang memberikan lanskap kawasan ini tampilan yang spektakuler. Beberapa rumah gadang, seperti Rumah Gadang Rajo Mulie, dibangun pada abad ke-19 dan masih dihuni oleh keturunan asli hingga saat ini. Kawasan ini juga telah dijadikan situs cagar budaya, dengan beberapa rumah gadang berfungsi sebagai homestay bagi wisatawan, memberikan kesempatan untuk merasakan langsung kehidupan tradisional Minangkabau​.<br><br>\nSejarah kawasan ini tidak hanya mencerminkan kehidupan masyarakat Minangkabau di masa lalu, tetapi juga perubahan sosial yang terjadi selama berabad-abad. Pada tahun 2018, pemerintah setempat meluncurkan program revitalisasi untuk melestarikan rumah gadang yang rusak akibat usia dan kurangnya perawatan. Saat ini, kawasan ini menjadi salah satu destinasi wisata budaya paling ikonik di Sumatera Barat, menarik ribuan pengunjung setiap tahun​.', 0x0000000001030000000100000026000000847f57bfea435940fe70490d21aaf7bf2489793bfc4359408d3b052fe1abf7bf304216c30944594090e668dee4adf7bf2491d72b0744594053f8c491a2b1f7bf5a3db8b7f043594060b910c214b4f7bf9caa93bbf24359409ac5ea4af7b7f7bffa89a8ce0f44594080d094d01fc4f7bfad771b9c1b4459400475a63955cdf7bf4d90a898f34359401e2f9fe4ded3f7bf25f37626de435940e350b15842d3f7bf34982855d0435940d6d68f95bfd1f7bf0a424975c4435940a8b306d8d3cdf7bfa2b953bbaf435940a626682596c7f7bfd6a857619d435940525646a684c5f7bf6c67b439924359400878c1ce82c4f7bf922feff48a4359402bd1d035dbc2f7bf60302f6e874359403dcdb7fa3ac0f7bf0c16444b88435940f8614267aabef7bf0069342c8b4359400e465642a6bdf7bf28fe07ae95435940c7c0097d46bbf7bfd69ccaf88c43594012d670c294b6f7bf0ceb3a02a543594085662dc988b2f7bf693cabf0ae435940b689a8d436b5f7bfa887bd2ab943594000f9253b66b3f7bff41036a4c0435940016106b1d3b2f7bfb07b034ac5435940ffa4f87905b2f7bfe06272fbc943594001a3723e35b1f7bf40d40c62cd43594002a2623e4eb0f7bf8806a7adcd435940029aad2e3ab0f7bf84da4d95d443594001fa1d761eaef7bf5486d8d0d5435940027f72facbadf7bf70ac50e6d74359400191f28640adf7bfc4993f76dc43594001708c390facf7bfd8b4e7d9dc43594000a06fd3ebabf7bf0c7bdd99de43594000fe79b24cabf7bf34b9819de3435940fed0881db6aaf7bf241772f8e643594000dc085b51aaf7bf847f57bfea435940fe70490d21aaf7bf, '-1.48127543', '101.06008013', 'geopark_lembah_harau.mp4', '2023-12-22 03:40:13', '2023-12-22 03:40:13'),
('A8', 'Jembatan Kuning Kotobaru', 'Ordinary', 'Koto Baru, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 0, '00:00:00', '23:59:00', NULL, NULL, 'Jembatan Kuning Kotobaru merupakan jembatan ikonik di Solok Selatan yang menghubungkan berbagai wilayah dengan pemandangan sungai dan pegunungan. Dengan warna kuning cerah, jembatan ini menjadi spot populer untuk berfoto dan menikmati suasana sekitar.', 0x0000000001060000000100000001030000000100000005000000a3e46541b3435940a863523060cbf7bf75283dc7b34359405abbccf183cbf7bf29acc687bb43594012e7b62bf7c9f7bf7e6cb4f8ba435940d52e8291d4c9f7bfa3e46541b3435940a863523060cbf7bf, '-1.48690038', '101.05815809', '', '2023-12-22 11:41:50', '2023-12-22 11:41:50'),
('A9', 'Jembatan Merah Koto Baru', 'Ordinary', 'Jl. Batang Labuah, Ps. Muara Labuh, Kec. Sungai Pagu, Kabupaten Solok Selatan, Sumatera Barat 27776', 0, '09:00:00', '17:00:00', 'Harau Sky', NULL, 'Jembatan Merah Koto Baru adalah jembatan bersejarah di Solok Selatan yang dikenal dengan struktur unik dan warna merah mencolok. Selain fungsinya sebagai penghubung wilayah, jembatan ini juga menawarkan pemandangan sungai dan perbukitan di sekitarnya.', 0x0000000001060000000100000001030000000100000005000000dbf050229b4359405defb021d8b5f7bf8b1a2f9ca04359406e6fcfa1f2b7f7bf8562cb18a143594096236dc3e1b7f7bf28944fa99b4359400996347abfb5f7bfdbf050229b4359405defb021d8b5f7bf, '-1.48227847', '101.05663244', '', '2023-12-22 11:49:58', '2023-12-22 11:49:58');

-- --------------------------------------------------------

--
-- Table structure for table `attraction_facility`
--

CREATE TABLE `attraction_facility` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `attraction_facility`
--

INSERT INTO `attraction_facility` (`id`, `name`, `created_at`, `updated_at`) VALUES
('01', 'Toilet', '2023-11-11 19:08:52', '2023-11-11 19:08:52'),
('02', 'Area Parkir', '2023-11-11 19:09:06', '2023-11-11 19:17:00');

-- --------------------------------------------------------

--
-- Table structure for table `attraction_facility_detail`
--

CREATE TABLE `attraction_facility_detail` (
  `attraction_id` varchar(2) NOT NULL,
  `attraction_facility_id` varchar(2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `attraction_facility_detail`
--

INSERT INTO `attraction_facility_detail` (`attraction_id`, `attraction_facility_id`, `created_at`, `updated_at`) VALUES
('A4', '01', '2023-12-22 11:38:25', '2023-12-22 11:38:25'),
('A4', '02', '2023-12-22 11:38:25', '2023-12-22 11:38:25'),
('A5', '01', '2023-12-22 11:31:35', '2023-12-22 11:31:35'),
('A5', '02', '2023-12-22 11:31:35', '2023-12-22 11:31:35'),
('A6', '01', '2023-12-22 11:23:38', '2023-12-22 11:23:38'),
('A8', '01', '2023-12-22 11:41:50', '2023-12-22 11:41:50'),
('A8', '02', '2023-12-22 11:41:50', '2023-12-22 11:41:50'),
('A9', '01', '2023-12-22 11:49:58', '2023-12-22 11:49:58'),
('A9', '02', '2023-12-22 11:49:58', '2023-12-22 11:49:58');

-- --------------------------------------------------------

--
-- Table structure for table `attraction_gallery`
--

CREATE TABLE `attraction_gallery` (
  `id` varchar(3) NOT NULL,
  `attraction_id` varchar(2) NOT NULL,
  `url` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `attraction_gallery`
--

INSERT INTO `attraction_gallery` (`id`, `attraction_id`, `url`, `created_at`, `updated_at`) VALUES
('001', 'A6', 'A6-1.jpg', '2023-12-22 11:23:38', '2023-12-22 11:23:38'),
('002', 'A6', 'A6-2.jpg', '2023-12-22 11:23:38', '2023-12-22 11:23:38'),
('003', 'A6', 'A6-3.jpg', '2023-12-22 11:23:38', '2023-12-22 11:23:38'),
('006', 'A5', 'A5-1.jpg', '2023-12-22 11:31:35', '2023-12-22 11:31:35'),
('007', 'A5', 'A5-2.jpg', '2023-12-22 11:31:35', '2023-12-22 11:31:35'),
('008', 'A5', 'A5-3.jpg', '2023-12-22 11:31:35', '2023-12-22 11:31:35'),
('009', 'A4', 'A4-1.jpg', '2023-12-22 11:38:25', '2023-12-22 11:38:25'),
('010', 'A4', 'A4-2.jpg', '2023-12-22 11:38:25', '2023-12-22 11:38:25'),
('011', 'A8', 'A8-1.jpg', '2023-12-22 11:41:50', '2023-12-22 11:41:50'),
('012', 'A8', 'A8-2.jpg', '2023-12-22 11:41:50', '2023-12-22 11:41:50'),
('013', 'A8', 'A8-3.jpg', '2023-12-22 11:41:50', '2023-12-22 11:41:50'),
('014', 'A9', 'A9-1.jpg', '2023-12-22 11:49:58', '2023-12-22 11:49:58'),
('015', 'A9', 'A9-2.jpg', '2023-12-22 11:49:58', '2023-12-22 11:49:58'),
('016', 'A7', 'A7-1.jpg', NULL, NULL),
('017', 'A7', 'A7-2.jpg', NULL, NULL),
('018', 'A7', 'A7-3.jpg', NULL, NULL),
('019', 'A7', 'A7-4.jpg', NULL, NULL),
('020', 'A7', 'A7-5.jpg', NULL, NULL),
('021', 'A4', 'A4-3.jpg', NULL, NULL),
('022', 'A9', 'A9-3.jpg', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `attraction_ticket_price`
--

CREATE TABLE `attraction_ticket_price` (
  `id` varchar(2) NOT NULL,
  `attraction_id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `price` int UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `attraction_ticket_price`
--

INSERT INTO `attraction_ticket_price` (`id`, `attraction_id`, `name`, `price`, `created_at`, `updated_at`) VALUES
('01', 'A6', 'Masuk Pujasera', 2000, '2023-11-30 19:00:34', '2023-11-30 19:00:34'),
('06', 'A4', 'Tiket Masuk Pengunjung ', 5000, '2024-01-11 14:15:23', '2024-01-11 14:15:23');

-- --------------------------------------------------------

--
-- Table structure for table `auth_activation_attempts`
--

CREATE TABLE `auth_activation_attempts` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups`
--

CREATE TABLE `auth_groups` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `auth_groups`
--

INSERT INTO `auth_groups` (`id`, `name`, `description`) VALUES
(1, 'user', 'Registered Visitor'),
(2, 'owner', 'Object Owner'),
(3, 'admin', 'Site Administrator');

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_permissions`
--

CREATE TABLE `auth_groups_permissions` (
  `group_id` int UNSIGNED NOT NULL DEFAULT '0',
  `permission_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `auth_groups_users`
--

CREATE TABLE `auth_groups_users` (
  `group_id` int UNSIGNED NOT NULL DEFAULT '0',
  `user_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `auth_groups_users`
--

INSERT INTO `auth_groups_users` (`group_id`, `user_id`) VALUES
(1, 1),
(1, 2),
(1, 3),
(1, 4),
(1, 10),
(1, 11),
(1, 23),
(1, 28),
(2, 9),
(2, 13),
(2, 14),
(2, 15),
(2, 16),
(2, 17),
(2, 18),
(2, 19),
(2, 20),
(2, 21),
(2, 22),
(2, 23),
(2, 24),
(2, 25),
(2, 26),
(3, 7);

-- --------------------------------------------------------

--
-- Table structure for table `auth_logins`
--

CREATE TABLE `auth_logins` (
  `id` int UNSIGNED NOT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `user_id` int UNSIGNED DEFAULT NULL,
  `date` datetime NOT NULL,
  `success` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `auth_logins`
--

INSERT INTO `auth_logins` (`id`, `ip_address`, `email`, `user_id`, `date`, `success`) VALUES
(1, '::1', 'accowner1@email.com', 5, '2023-10-28 23:21:02', 1),
(2, '::1', 'accadmin1@email.com', 7, '2023-10-30 02:11:02', 1),
(3, '::1', 'accadmin1@email.com', 7, '2023-10-30 07:48:29', 1),
(4, '::1', 'accadmin1@email.com', 7, '2023-10-30 22:18:45', 1),
(5, '::1', 'accadmin1@email.com', 7, '2023-10-31 03:09:19', 1),
(6, '::1', 'accadmin1@email.com', 7, '2023-10-31 21:56:40', 1),
(7, '::1', 'accadmin1@email.com', 7, '2023-11-01 09:32:34', 1),
(8, '::1', 'accadmin1@email.com', 7, '2023-11-01 22:07:00', 1),
(9, '::1', 'accadmin1@email.com', 7, '2023-11-02 01:17:50', 1),
(10, '::1', 'accadmin1@email.com', 7, '2023-11-02 07:25:57', 1),
(11, '::1', 'accadmin1@email.com', 7, '2023-11-03 21:38:58', 1),
(12, '::1', 'accadmin1@email.com', 7, '2023-11-06 02:05:10', 1),
(13, '::1', 'accadmin1@email.com', 7, '2023-11-06 07:47:44', 1),
(14, '::1', 'accadmin1@email.com', 7, '2023-11-07 05:38:01', 1),
(15, '::1', 'accadmin1@email.com', 7, '2023-11-07 07:39:13', 1),
(16, '::1', 'accadmin1@email.com', 7, '2023-11-07 19:02:46', 1),
(17, '::1', 'accadmin1@email.com', 7, '2023-11-08 00:27:50', 1),
(18, '::1', 'accadmin1@email.com', 7, '2023-11-08 18:59:27', 1),
(19, '::1', 'accadmin1@email.com', 7, '2023-11-09 03:33:24', 1),
(20, '::1', 'accadmin1@email.com', 7, '2023-11-10 02:30:12', 1),
(21, '::1', 'accadmin1@email.com', 7, '2023-11-10 06:20:49', 1),
(22, '::1', 'accadmin1@email.com', 7, '2023-11-10 21:10:36', 1),
(23, '::1', 'accadmin1@email.com', 7, '2023-11-11 01:52:42', 1),
(24, '::1', 'accadmin1@email.com', 7, '2023-11-11 08:50:47', 1),
(25, '::1', 'accadmin1@email.com', 7, '2023-11-11 21:28:10', 1),
(26, '::1', 'accadmin1@email.com', 7, '2023-11-12 01:26:20', 1),
(27, '::1', 'accadmin1@email.com', 7, '2023-11-12 07:25:43', 1),
(28, '::1', 'accadmin1@email.com', 7, '2023-11-12 23:35:22', 1),
(29, '::1', 'accowner1@email.com', 5, '2023-11-13 00:05:58', 1),
(30, '::1', 'accadmin1@email.com', 7, '2023-11-13 00:11:59', 1),
(31, '::1', 'accadmin1@email.com', 7, '2023-11-14 02:33:23', 1),
(32, '::1', 'accadmin1@email.com', 7, '2023-11-14 07:40:24', 1),
(33, '::1', 'accadmin1@email.com', 7, '2023-11-14 22:00:47', 1),
(34, '::1', 'accadmin1@email.com', 7, '2023-11-15 02:16:40', 1),
(35, '::1', 'accadmin1@email.com', 7, '2023-11-15 21:36:33', 1),
(36, '::1', 'accadmin1@email.com', 7, '2023-11-16 02:10:23', 1),
(37, '::1', 'accowner1@email.com', 5, '2023-11-16 02:11:23', 1),
(38, '::1', 'accadmin1@email.com', 7, '2023-11-16 02:19:44', 1),
(39, '::1', 'accadmin1@email.com', 7, '2023-11-16 06:11:22', 1),
(40, '::1', 'accowner1@email.com', 5, '2023-11-16 07:29:18', 1),
(41, '::1', 'accadmin1@email.com', 7, '2023-11-16 07:37:45', 1),
(42, '::1', 'accowner1@email.com', 5, '2023-11-16 07:47:21', 1),
(43, '::1', 'accadmin1@email.com', 7, '2023-11-16 07:49:02', 1),
(44, '::1', 'accowner1@email.com', 5, '2023-11-16 08:03:44', 1),
(45, '::1', 'accadmin1@email.com', 7, '2023-11-16 08:09:38', 1),
(46, '::1', 'accadmin1@email.com', 7, '2023-11-16 08:48:55', 1),
(47, '::1', 'accadmin1@email.com', 7, '2023-11-16 21:18:52', 1),
(48, '::1', 'accadmin1@email.com', 7, '2023-11-17 02:05:09', 1),
(49, '::1', 'accadmin1@email.com', 7, '2023-11-19 18:42:49', 1),
(50, '::1', 'accadmin1@email.com', 7, '2023-11-20 06:09:42', 1),
(51, '::1', 'accadmin1@email.com', 7, '2023-11-26 02:31:49', 1),
(52, '::1', 'accadmin1', NULL, '2023-11-26 23:17:37', 0),
(53, '::1', 'accadmin1@email.com', 7, '2023-11-26 23:17:57', 1),
(54, '::1', 'accadmin1@email.com', 7, '2023-11-28 21:41:18', 1),
(55, '::1', 'accowner1@email.com', 5, '2023-11-28 21:47:07', 1),
(56, '::1', 'accadmin1@email.com', 7, '2023-12-01 01:56:48', 1),
(57, '::1', 'accadmin1@email.com', 7, '2023-12-02 03:36:44', 1),
(58, '::1', 'accadmin1@email.com', 7, '2023-12-02 19:17:36', 1),
(59, '::1', 'accadmin1', NULL, '2023-12-03 23:12:12', 0),
(60, '::1', 'accadmin1@email.com', 7, '2023-12-03 23:12:23', 1),
(61, '::1', 'accadmin1@email.com', 7, '2023-12-04 09:30:57', 1),
(62, '::1', 'accowner1@email.com', 5, '2023-12-04 09:33:01', 1),
(63, '::1', 'accowner1@email.com', 5, '2023-12-04 20:54:07', 1),
(64, '::1', 'untunggjamari@gmail.com', 8, '2023-12-04 22:35:45', 1),
(65, '::1', 'accowner1@email.com', 5, '2023-12-04 23:00:01', 1),
(66, '::1', 'accowner1@email.com', 5, '2023-12-05 01:23:06', 1),
(67, '::1', 'accadmin1@email.com', 7, '2023-12-05 01:32:07', 1),
(68, '::1', 'accowner1@email.com', 5, '2023-12-05 01:45:51', 1),
(69, '::1', 'accadmin1@email.com', 7, '2023-12-05 01:58:42', 1),
(70, '::1', 'accowner1@email.com', 5, '2023-12-05 02:13:42', 1),
(71, '::1', 'accowner1@email.com', 5, '2023-12-05 06:37:04', 1),
(72, '::1', 'accadmin1@email.com', 7, '2023-12-05 09:58:38', 1),
(73, '::1', 'accowner1@email.com', 5, '2023-12-05 10:00:21', 1),
(74, '::1', 'accowner1@email.com', 5, '2023-12-05 20:04:31', 1),
(75, '::1', 'accowner1@email.com', 5, '2023-12-06 02:52:09', 1),
(76, '::1', 'accadmin1@email.com', 7, '2023-12-06 07:37:50', 1),
(77, '::1', 'accowner1', NULL, '2023-12-06 21:29:22', 0),
(78, '::1', 'accadmin1@email.com', 7, '2023-12-06 21:29:32', 1),
(79, '::1', 'accadmin1@email.com', 7, '2023-12-07 00:22:23', 1),
(80, '::1', 'accowner1@email.com', 5, '2023-12-07 00:23:08', 1),
(81, '::1', 'accowner1@email.com', 5, '2023-12-07 05:15:33', 1),
(82, '::1', 'accowner1@email.com', 5, '2023-12-07 20:23:10', 1),
(83, '::1', 'accadmin1@email.com', 7, '2023-12-07 21:59:08', 1),
(84, '::1', 'accowner1@email.com', 5, '2023-12-07 22:00:40', 1),
(85, '::1', 'accowner1@email.com', 5, '2023-12-08 01:54:42', 1),
(86, '::1', 'accowner1@email.com', 5, '2023-12-08 06:29:12', 1),
(87, '::1', 'accowner1@email.com', 5, '2023-12-08 10:26:11', 1),
(88, '::1', 'andi@gmail.com', 9, '2023-12-08 10:29:33', 1),
(89, '::1', 'accadmin1@email.com', 7, '2023-12-08 10:43:28', 1),
(90, '::1', 'andi@gmail.com', 9, '2023-12-08 10:45:56', 1),
(91, '::1', 'andi@gmail.com', 9, '2023-12-08 18:17:49', 1),
(92, '::1', 'accadmin1@email.com', 7, '2023-12-08 18:36:15', 1),
(93, '::1', 'accowner1@email.com', 5, '2023-12-09 21:09:05', 1),
(94, '::1', 'andi@gmail.com', 9, '2023-12-09 21:09:58', 1),
(95, '::1', 'accowner1@email.com', 5, '2023-12-10 07:28:14', 1),
(96, '::1', 'andi@gmail.com', 9, '2023-12-10 07:29:24', 1),
(97, '::1', 'andi@gmail.com', 9, '2023-12-10 19:11:52', 1),
(98, '::1', 'accadmin1@email.com', 7, '2023-12-10 20:24:47', 1),
(99, '::1', 'andi@gmail.com', 9, '2023-12-10 20:27:49', 1),
(100, '::1', 'accadmin1@email.com', 7, '2023-12-10 20:53:15', 1),
(101, '::1', 'andi@gmail.com', 9, '2023-12-10 20:54:45', 1),
(102, '::1', 'andi@gmail.com', 9, '2023-12-11 01:31:35', 1),
(103, '::1', 'andi@gmail.com', 9, '2023-12-11 07:22:27', 1),
(104, '::1', 'andi@gmail.com', 9, '2023-12-11 20:25:21', 1),
(105, '::1', 'andi@gmail.com', 9, '2023-12-12 02:23:51', 1),
(106, '::1', 'andi@gmail.com', 9, '2023-12-12 10:39:12', 1),
(107, '::1', 'andi@gmail.com', 9, '2023-12-12 19:25:12', 1),
(108, '::1', 'accadmin1@email.com', 7, '2023-12-13 00:43:16', 1),
(109, '::1', 'andi@gmail.com', 9, '2023-12-13 02:56:54', 1),
(110, '::1', 'andi@gmail.com', 9, '2023-12-13 20:12:08', 1),
(111, '::1', 'untunggjamari@gmail.com', 8, '2023-12-14 01:18:56', 1),
(112, '::1', 'ari@gmail.com', 10, '2023-12-14 01:20:37', 1),
(113, '::1', 'andi@gmail.com', 9, '2023-12-14 06:36:05', 1),
(114, '::1', 'daffa@gmail.com', 11, '2023-12-14 20:28:47', 1),
(115, '::1', 'daffa@gmail.com', 11, '2023-12-15 00:40:44', 1),
(116, '::1', 'daffa@gmail.com', 11, '2023-12-15 20:32:42', 1),
(117, '::1', 'daffa@gmail.com', 11, '2023-12-16 06:56:43', 1),
(118, '::1', 'daffa@gmail.com', 11, '2023-12-16 20:41:47', 1),
(119, '::1', 'andi@gmail.com', 9, '2023-12-16 21:16:45', 1),
(120, '::1', 'daffa@gmail.com', 11, '2023-12-16 21:49:29', 1),
(121, '::1', 'accowner1@email.com', 5, '2023-12-16 22:51:25', 1),
(122, '::1', 'daffa@gmail.com', 11, '2023-12-16 22:53:17', 1),
(123, '::1', 'daffa@gmail.com', 11, '2023-12-17 06:32:15', 1),
(124, '::1', 'daffa@gmail.com', 11, '2023-12-17 19:14:31', 1),
(125, '::1', 'daffa@gmail.com', 11, '2023-12-18 00:09:18', 1),
(126, '::1', 'andi@gmail.com', 9, '2023-12-18 05:22:36', 1),
(127, '::1', 'daffa@gmail.com', 11, '2023-12-18 09:00:18', 1),
(128, '::1', 'andi@gmail.com', 9, '2023-12-18 10:24:30', 1),
(129, '::1', 'daffa@gmail.com', 11, '2023-12-18 10:30:40', 1),
(130, '::1', 'daffa@gmail.com', 11, '2023-12-18 21:22:47', 1),
(131, '::1', 'andi@gmail.com', 9, '2023-12-18 22:13:33', 1),
(132, '::1', 'daffa@gmail.com', 11, '2023-12-18 22:14:13', 1),
(133, '::1', 'andi@gmail.com', 9, '2023-12-18 22:17:17', 1),
(134, '::1', 'daffa@gmail.com', 11, '2023-12-18 23:58:12', 1),
(135, '::1', 'andi@gmail.com', 9, '2023-12-19 01:08:42', 1),
(136, '::1', 'daffa@gmail.com', 11, '2023-12-19 01:18:33', 1),
(137, '::1', 'andi@gmail.com', 9, '2023-12-19 01:22:31', 1),
(138, '::1', 'daffa@gmail.com', 11, '2023-12-19 02:06:02', 1),
(139, '::1', 'andi@gmail.com', 9, '2023-12-19 03:41:37', 1),
(140, '::1', 'daffa@gmail.com', 11, '2023-12-19 03:43:02', 1),
(141, '::1', 'daffa@gmail.com', 11, '2023-12-19 08:34:20', 1),
(142, '::1', 'daffa@gmail.com', 11, '2023-12-19 19:47:19', 1),
(143, '::1', 'andi@gmail.com', 9, '2023-12-19 21:34:48', 1),
(144, '::1', 'daffa@gmail.com', 11, '2023-12-19 21:38:45', 1),
(145, '::1', 'andi@gmail.com', 9, '2023-12-19 21:39:34', 1),
(146, '::1', 'daffa@gmail.com', 11, '2023-12-19 21:45:20', 1),
(147, '::1', 'andi@gmail.com', 9, '2023-12-19 21:54:23', 1),
(148, '::1', 'daffa@gmail.com', 11, '2023-12-19 22:22:06', 1),
(149, '::1', 'andi@gmail.com', 9, '2023-12-19 22:33:55', 1),
(150, '::1', 'daffa@gmail.com', 11, '2023-12-19 23:33:22', 1),
(151, '::1', 'andi@gmail.com', 9, '2023-12-20 00:04:16', 1),
(152, '::1', 'daffa@gmail.com', 11, '2023-12-20 00:53:34', 1),
(153, '::1', 'andi@gmail.com', 9, '2023-12-20 01:49:23', 1),
(154, '::1', 'daffa@gmail.com', 11, '2023-12-20 20:22:56', 1),
(155, '::1', 'daffa@gmail.com', 11, '2023-12-20 21:43:50', 1),
(156, '::1', 'andi@gmail.com', 9, '2023-12-21 01:48:03', 1),
(157, '::1', 'daffa@gmail.com', 11, '2023-12-21 02:02:28', 1),
(158, '::1', 'andi@gmail.com', 9, '2023-12-21 03:49:53', 1),
(159, '::1', 'daffa@gmail.com', 11, '2023-12-21 18:53:04', 1),
(160, '::1', 'andi@gmail.com', 9, '2023-12-21 21:32:56', 1),
(161, '::1', 'accadmin1@email.com', 7, '2023-12-22 10:31:28', 1),
(162, '::1', 'accadmin1', NULL, '2023-12-22 17:55:44', 0),
(163, '::1', 'accadmin1@email.com', 7, '2023-12-22 17:55:53', 1),
(164, '::1', 'andi@gmail.com', 9, '2023-12-22 19:05:21', 1),
(165, '::1', 'daffa@gmail.com', 11, '2023-12-22 19:10:57', 1),
(166, '::1', 'ade@gmail.com', 12, '2023-12-22 19:40:55', 1),
(167, '::1', 'ade@gmail.com', 12, '2023-12-22 19:42:41', 1),
(168, '::1', 'ade@gmail.com', 12, '2023-12-22 19:43:44', 1),
(169, '::1', 'andi@gmail.com', 9, '2023-12-22 19:44:16', 1),
(170, '::1', 'daffa@gmail.com', 11, '2023-12-22 21:12:53', 1),
(171, '::1', 'andi@gmail.com', 9, '2023-12-23 23:06:50', 1),
(172, '::1', 'daffa@gmail.com', 11, '2023-12-24 21:55:41', 1),
(173, '::1', 'daffa@gmail.com', 11, '2023-12-25 02:30:39', 1),
(174, '::1', 'daffa@gmail.com', 11, '2023-12-25 06:16:40', 1),
(175, '::1', 'daffa@gmail.com', 11, '2023-12-25 20:53:33', 1),
(176, '::1', 'daffa@gmail.com', 11, '2023-12-26 20:21:44', 1),
(177, '::1', 'andi@gmail.com', 9, '2023-12-26 22:19:27', 1),
(178, '::1', 'daffa@gmail.com', 11, '2023-12-27 07:45:26', 1),
(179, '::1', 'daffa@gmail.com', 11, '2023-12-27 19:31:02', 1),
(180, '::1', 'daffa@gmail.com', 11, '2023-12-28 03:57:52', 1),
(181, '::1', 'daffa@gmail.com', 11, '2023-12-28 06:43:41', 1),
(182, '::1', 'daffa@gmail.com', 11, '2023-12-28 19:13:24', 1),
(183, '::1', 'andi@gmail.com', 9, '2023-12-28 21:00:35', 1),
(184, '::1', 'daffa@gmail.com', 11, '2023-12-29 00:38:36', 1),
(185, '::1', 'andi@gmail.com', 9, '2023-12-29 18:28:32', 1),
(186, '::1', 'daffa@gmail.com', 11, '2023-12-29 18:29:14', 1),
(187, '::1', 'andi@gmail.com', 9, '2023-12-29 21:12:46', 1),
(188, '::1', 'andi@gmail.com', 9, '2023-12-30 21:08:15', 1),
(189, '::1', 'daffa', NULL, '2023-12-30 21:08:23', 0),
(190, '::1', 'daffa@gmail.com', 11, '2023-12-30 21:08:42', 1),
(191, '::1', 'daffa@gmail.com', 11, '2023-12-31 02:20:51', 1),
(192, '::1', 'daffa@gmail.com', 11, '2023-12-31 05:27:26', 1),
(193, '::1', 'daffa@gmail.com', 11, '2023-12-31 07:58:09', 1),
(194, '::1', 'andi@gmail.com', 9, '2023-12-31 08:20:53', 1),
(195, '::1', 'daffa@gmail.com', 11, '2023-12-31 18:52:02', 1),
(196, '::1', 'andi@gmail.com', 9, '2023-12-31 19:44:52', 1),
(197, '::1', 'daffa@gmail.com', 11, '2024-01-01 01:48:51', 1),
(198, '::1', 'andi@gmail.com', 9, '2024-01-01 02:41:16', 1),
(199, '::1', 'andi@gmail.com', 9, '2024-01-01 05:42:30', 1),
(200, '::1', 'daffa@gmail.com', 11, '2024-01-01 05:42:54', 1),
(201, '::1', 'daffa@gmail.com', 11, '2024-01-01 19:59:47', 1),
(202, '::1', 'andi@gmail.com', 9, '2024-01-01 22:45:28', 1),
(203, '::1', 'daffa@gmail.com', 11, '2024-01-02 02:36:39', 1),
(204, '::1', 'andi@gmail.com', 9, '2024-01-02 02:36:51', 1),
(205, '::1', 'andi@gmail.com', 9, '2024-01-02 06:06:48', 1),
(206, '::1', 'daffa@gmail.com', 11, '2024-01-02 06:07:01', 1),
(207, '::1', 'andi@gmail.com', 9, '2024-01-02 19:56:08', 1),
(208, '::1', 'daffa@gmail.com', 11, '2024-01-02 19:56:11', 1),
(209, '::1', 'daffa@gmail.com', 11, '2024-01-03 20:28:35', 1),
(210, '::1', 'andi@gmail.com', 9, '2024-01-03 20:28:51', 1),
(211, '::1', 'daffa@gmail.com', 11, '2024-01-03 23:58:50', 1),
(212, '::1', 'daffa@gmail.com', 11, '2024-01-04 20:44:13', 1),
(213, '::1', 'andi@gmail.com', 9, '2024-01-04 21:26:21', 1),
(214, '::1', 'andi@gmail.com', 9, '2024-01-05 01:45:59', 1),
(215, '::1', 'daffa@gmail.com', 11, '2024-01-05 01:46:25', 1),
(216, '::1', 'daffa@gmail.com', 11, '2024-01-05 07:24:44', 1),
(217, '::1', 'andi@gmail.com', 9, '2024-01-05 07:25:04', 1),
(218, '::1', 'andi@gmail.com', 9, '2024-01-05 20:17:59', 1),
(219, '::1', 'daffa@gmail.com', 11, '2024-01-05 20:18:27', 1),
(220, '::1', 'andi@gmail.com', 9, '2024-01-06 01:55:36', 1),
(221, '::1', 'andi@gmail.com', 9, '2024-01-06 21:03:07', 1),
(222, '::1', 'andi@gmail.com', 9, '2024-01-07 19:10:58', 1),
(223, '::1', 'daffa@gmail.com', 11, '2024-01-07 20:04:02', 1),
(224, '::1', 'daffa@gmail.com', 11, '2024-01-07 23:21:44', 1),
(225, '::1', 'andi@gmail.com', 9, '2024-01-07 23:21:50', 1),
(226, '::1', 'daffa@gmail.com', 11, '2024-01-08 01:43:46', 1),
(227, '::1', 'andi@gmail.com', 9, '2024-01-08 23:11:47', 1),
(228, '::1', 'daffa@gmail.com', 11, '2024-01-08 23:11:55', 1),
(229, '::1', 'andi@gmail.com', 9, '2024-01-09 02:10:52', 1),
(230, '::1', 'daffa@gmail.com', 11, '2024-01-09 21:31:27', 1),
(231, '::1', 'andi', NULL, '2024-01-09 21:32:07', 0),
(232, '::1', 'andi@gmail.com', 9, '2024-01-09 21:32:24', 1),
(233, '::1', 'andi@gmail.com', 9, '2024-01-10 02:56:25', 1),
(234, '::1', 'andi@gmail.com', 9, '2024-01-10 20:23:37', 1),
(235, '::1', 'daffa@gmail.com', 11, '2024-01-10 20:23:56', 1),
(236, '::1', 'andi@gmail.com', 9, '2024-01-10 22:55:55', 1),
(237, '::1', 'andi@gmail.com', 9, '2024-01-11 01:05:32', 1),
(238, '::1', 'daffa@gmail.com', 11, '2024-01-11 06:52:58', 1),
(239, '::1', 'andi@gmail.com', 9, '2024-01-11 06:53:04', 1),
(240, '::1', 'daffa@gmail.com', 11, '2024-01-11 21:10:29', 1),
(241, '::1', 'accadmin1@email.com', 7, '2024-01-11 21:10:48', 1),
(242, '::1', 'accadmin1', NULL, '2024-01-12 02:55:20', 0),
(243, '::1', 'accadmin1@email.com', 7, '2024-01-12 02:55:31', 1),
(244, '::1', 'daffa@gmail.com', 11, '2024-01-12 02:55:38', 1),
(245, '::1', 'daffa@gmail.com', 11, '2024-01-12 07:37:59', 1),
(246, '::1', 'andi', NULL, '2024-01-12 07:38:54', 0),
(247, '::1', 'daffa@gmail.com', 11, '2024-01-12 22:57:35', 1),
(248, '::1', 'daffa@gmail.com', 11, '2024-01-13 02:57:32', 1),
(249, '::1', 'accadmin1@email.com', 7, '2024-01-13 03:40:27', 1),
(250, '::1', 'daffa@gmail.com', 11, '2024-01-13 19:09:13', 1),
(251, '::1', 'andi', NULL, '2024-01-13 19:09:25', 0),
(252, '::1', 'andi@gmail.com', 9, '2024-01-13 19:09:32', 1),
(253, '::1', 'daffa@gmail.com', 11, '2024-01-14 21:32:50', 1),
(254, '::1', 'accadmin1@email.com', 7, '2024-01-14 22:09:50', 1),
(255, '::1', 'andi@gmail.com', 9, '2024-01-15 01:31:00', 1),
(256, '::1', 'daffa@gmail.com', 11, '2024-01-15 01:31:06', 1),
(257, '::1', 'daffa@gmail.com', 11, '2024-01-15 06:07:24', 1),
(258, '::1', 'andi@gmail.com', 9, '2024-01-15 06:57:13', 1),
(259, '::1', 'andi@gmail.com', 9, '2024-01-15 09:20:45', 1),
(260, '::1', 'daffa@gmail.com', 11, '2024-01-16 21:12:37', 1),
(261, '::1', 'andi@gmail.com', 9, '2024-01-16 21:12:44', 1),
(262, '::1', 'daffa@gmail.com', 11, '2024-01-16 23:22:36', 1),
(263, '::1', 'daffa@gmail.com', 11, '2024-01-17 01:43:37', 1),
(264, '::1', 'accadmin1@email.com', 7, '2024-01-17 02:32:20', 1),
(265, '::1', 'andi@gmail.com', 9, '2024-01-17 02:41:00', 1),
(266, '::1', 'andi@gmail.com', 9, '2024-01-17 07:30:10', 1),
(267, '::1', 'daffa@gmail.com', 11, '2024-01-17 07:30:30', 1),
(268, '::1', 'daffa@gmail.com', 11, '2024-01-17 19:58:14', 1),
(269, '::1', 'andi@gmail.com', 9, '2024-01-17 20:41:03', 1),
(270, '::1', 'daffa@gmail.com', 11, '2024-01-18 02:31:34', 1),
(271, '::1', 'andi@gmail.com', 9, '2024-01-18 02:31:41', 1),
(272, '::1', 'accadmin1@email.com', 7, '2024-01-18 02:46:18', 1),
(273, '::1', 'accadmin1@email.com', 7, '2024-01-18 20:45:42', 1),
(274, '::1', 'accadmin1@email.com', 7, '2024-01-19 21:39:30', 1),
(275, '::1', 'accadmin1@email.com', 7, '2024-01-20 01:57:21', 1),
(276, '::1', 'accadmin1@email.com', 7, '2024-01-20 05:55:15', 1),
(277, '::1', 'accadmin1@email.com', 7, '2024-01-20 08:35:27', 1),
(278, '::1', 'ade@gmail.com', 12, '2024-01-20 08:48:19', 1),
(279, '::1', 'daffa@gmail.com', 11, '2024-01-20 10:27:30', 1),
(280, '::1', 'ade@gmail.com', 12, '2024-01-20 10:29:48', 1),
(281, '::1', 'accadmin1@email.com', 7, '2024-01-20 19:32:40', 1),
(282, '::1', 'daffa@gmail.com', 11, '2024-01-20 19:40:47', 1),
(283, '::1', 'ade@gmail.com', 12, '2024-01-20 19:41:27', 1),
(284, '::1', 'ade@gmail.com', 12, '2024-01-22 02:57:29', 1),
(285, '::1', 'daffa@gmail.com', 11, '2024-01-22 02:57:34', 1),
(286, '::1', 'daffa@gmail.com', 11, '2024-01-22 21:00:26', 1),
(287, '::1', 'ade@gmail.com', 12, '2024-01-22 21:01:09', 1),
(288, '::1', 'ade@gmail.com', 12, '2024-01-23 02:42:04', 1),
(289, '::1', 'daffa@gmail.com', 11, '2024-01-23 02:42:09', 1),
(290, '::1', 'ade@gmail.com', 12, '2024-01-23 19:53:50', 1),
(291, '::1', 'daffa@gmail.com', 11, '2024-01-23 19:53:57', 1),
(292, '::1', 'daffa@gmail.com', 11, '2024-01-23 23:24:06', 1),
(293, '::1', 'ade@gmail.com', 12, '2024-01-23 23:24:19', 1),
(294, '::1', 'daffa@gmail.com', 11, '2024-01-24 06:44:10', 1),
(295, '::1', 'andi@gmail.com', 9, '2024-01-24 06:54:19', 1),
(296, '::1', 'daffa@gmail.com', 11, '2024-01-24 19:31:44', 1),
(297, '::1', 'andi@gmail.com', 9, '2024-01-24 19:31:53', 1),
(298, '::1', 'andi@gmail.com', 9, '2024-01-24 22:41:10', 1),
(299, '::1', 'daffa@gmail.com', 11, '2024-01-24 22:41:21', 1),
(300, '::1', 'daffa@gmail.com', 11, '2024-01-25 06:01:20', 1),
(301, '::1', 'andi@gmail.com', 9, '2024-01-25 07:04:00', 1),
(302, '::1', 'ade@gmail.com', 12, '2024-01-25 08:21:30', 1),
(303, '::1', 'daffa@gmail.com', 11, '2024-01-25 19:39:17', 1),
(304, '::1', 'andi@gmail.com', 9, '2024-01-25 19:39:23', 1),
(305, '::1', 'andi', NULL, '2024-01-26 02:20:14', 0),
(306, '::1', 'daffa@gmail.com', 11, '2024-01-26 02:20:21', 1),
(307, '::1', 'andi@gmail.com', 9, '2024-01-26 02:20:26', 1),
(308, '::1', 'daffa@gmail.com', 11, '2024-01-26 07:00:39', 1),
(309, '::1', 'daffa@gmail.com', 11, '2024-01-26 18:15:27', 1),
(310, '::1', 'andi@gmail.com', 9, '2024-01-26 18:33:36', 1),
(311, '::1', 'ade@gmail.com', 12, '2024-01-26 19:42:10', 1),
(312, '::1', 'andi@gmail.com', 9, '2024-01-26 20:16:11', 1),
(313, '::1', 'andi@gmail.com', 9, '2024-01-27 01:01:35', 1),
(314, '::1', 'accadmin1@email.com', 7, '2024-02-25 20:25:15', 1),
(315, '::1', 'accadmin1@email.com', 7, '2024-02-26 19:03:06', 1),
(316, '::1', 'aurahomesta@gmail.com', 13, '2024-02-26 19:27:40', 1),
(317, '::1', 'accadmin1@email.com', 7, '2024-02-27 02:08:36', 1),
(318, '::1', 'accadmin1@email.com', 7, '2024-02-27 02:56:55', 1),
(319, '::1', 'accadmin1@email.com', 7, '2024-02-27 06:23:56', 1),
(320, '::1', 'andi@gmail.com', 9, '2024-02-27 08:38:46', 1),
(321, '::1', 'accadmin1@email.com', 7, '2024-02-27 08:58:10', 1),
(322, '::1', 'andi@gmail.com', 9, '2024-02-27 20:28:47', 1),
(323, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-02-28 01:45:13', 1),
(324, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-02-28 01:46:22', 1),
(325, '::1', 'homestayauraaccount', NULL, '2024-02-28 03:47:09', 0),
(326, '::1', 'aurahomesta@gmail.com', 13, '2024-02-28 03:47:26', 1),
(327, '::1', 'accadmin1@email.com', 7, '2024-02-28 03:58:49', 1),
(328, '::1', 'mutia', NULL, '2024-06-09 22:26:09', 0),
(329, '::1', 'admin1', NULL, '2024-06-09 22:26:27', 0),
(330, '::1', 'ayaris2110@gmail.com', 23, '2024-06-09 22:27:02', 1),
(331, '::1', 'ayaris2110@gmail.com', 23, '2024-06-09 23:41:38', 1),
(332, '::1', 'ayaris2110@gmail.com', 23, '2024-06-11 02:25:43', 1),
(333, '::1', 'ayaris2110@gmail.com', 23, '2024-06-11 11:22:58', 1),
(334, '::1', 'ayaris2110@gmail.com', 23, '2024-06-12 03:16:20', 1),
(335, '::1', 'ayaris2110@gmail.com', 23, '2024-06-12 04:05:24', 1),
(336, '::1', 'user1', NULL, '2024-06-12 04:12:51', 0),
(337, '::1', 'ayaris2110@gmail.com', 23, '2024-06-12 04:12:57', 1),
(338, '::1', 'user1', NULL, '2024-06-12 23:06:31', 0),
(339, '::1', 'ayaris2110@gmail.com', 23, '2024-06-12 23:06:35', 1),
(340, '::1', 'ayaris2110@gmail.com', 23, '2024-06-13 22:58:11', 1),
(341, '::1', 'ayaris2110@gmail.com', 23, '2024-06-14 03:09:15', 1),
(342, '::1', 'ayaris2110@gmail.com', 23, '2024-06-14 03:54:36', 1),
(343, '::1', 'ayaris2110@gmail.com', 23, '2024-06-14 09:30:31', 1),
(344, '::1', 'ayaris2110@gmail.com', 23, '2024-06-14 22:15:51', 1),
(345, '::1', 'ayaris2110@gmail.com', 23, '2024-06-16 09:49:30', 1),
(346, '::1', 'user1', NULL, '2024-06-18 05:09:36', 0),
(347, '::1', 'ayaris2110@gmail.com', 23, '2024-06-18 05:09:44', 1),
(348, '::1', 'ayaris2110@gmail.com', 23, '2024-06-20 23:27:55', 1),
(349, '::1', 'ayaris2110@gmail.com', 23, '2024-06-21 03:53:43', 1),
(350, '::1', 'ayaris2110@gmail.com', 23, '2024-06-21 03:54:06', 1),
(351, '::1', 'ayaris2110@gmail.com', 23, '2024-06-21 08:25:08', 1),
(352, '::1', 'ayaris2110@gmail.com', 23, '2024-06-22 03:45:09', 1),
(353, '::1', 'ayaris2110@gmail.com', 23, '2024-06-22 08:41:41', 1),
(354, '::1', 'ayaris2110@gmail.com', 23, '2024-06-23 08:33:15', 1),
(355, '::1', 'ayaris2110@gmail.com', 23, '2024-06-23 23:44:15', 1),
(356, '::1', 'ayaris2110@gmail.com', 23, '2024-06-26 01:50:32', 1),
(357, '::1', 'ayaris2110@gmail.com', 23, '2024-06-26 09:59:24', 1),
(358, '::1', 'ayaris2110@gmail.com', 23, '2024-06-26 21:09:53', 1),
(359, '::1', 'ayaris2110@gmail.com', 23, '2024-06-27 10:43:21', 1),
(360, '::1', 'ayaris2110@gmail.com', 23, '2024-06-27 10:43:34', 1),
(361, '::1', 'user2', NULL, '2024-07-02 08:22:11', 0),
(362, '::1', 'ayaris2110@gmail.com', 23, '2024-07-02 08:22:24', 1),
(363, '::1', 'ayaris2110@gmail.com', 23, '2024-07-03 07:17:12', 1),
(364, '::1', 'ayaris2110@gmail.com', 23, '2024-07-03 21:06:43', 1),
(365, '::1', 'ayaris2110@gmail.com', 23, '2024-07-06 10:16:45', 1),
(366, '::1', 'user1', NULL, '2024-07-08 02:36:15', 0),
(367, '::1', 'ayaris2110@gmail.com', 23, '2024-07-08 02:36:20', 1),
(368, '::1', 'ayaris2110@gmail.com', 23, '2024-07-10 05:42:15', 1),
(369, '::1', 'ayaris2110@gmail.com', 23, '2024-07-10 07:46:04', 1),
(370, '::1', 'ayaris2110@gmail.com', 23, '2024-07-11 02:16:46', 1),
(371, '::1', 'ayaris2110@gmail.com', 23, '2024-07-13 10:03:15', 1),
(372, '::1', 'ayaris2110@gmail.com', 23, '2024-07-14 23:13:50', 1),
(373, '::1', 'ayaris2110@gmail.com', 23, '2024-07-15 03:17:05', 1),
(374, '::1', 'ayaris2110@gmail.com', 23, '2024-07-15 03:17:16', 1),
(375, '::1', 'ayaris2110@gmail.com', 23, '2024-07-15 08:00:05', 1),
(376, '::1', 'ayaris2110@gmail.com', 23, '2024-07-15 08:00:15', 1),
(377, '::1', 'ayaris2110@gmail.com', 23, '2024-07-15 22:49:46', 1),
(378, '::1', 'ayaris2110@gmail.com', 23, '2024-07-16 02:40:23', 1),
(379, '::1', 'ayaris2110@gmail.com', 23, '2024-07-16 03:04:09', 1),
(380, '::1', 'ayaris2110@gmail.com', 23, '2024-07-17 23:06:43', 1),
(381, '::1', 'ayaris2110@gmail.com', 23, '2024-07-18 11:54:15', 1),
(382, '::1', 'ayaris2110@gmail.com', 23, '2024-07-19 02:34:59', 1),
(383, '::1', 'ayaris2110@gmail.com', 23, '2024-07-20 02:35:14', 1),
(384, '::1', 'ayaris2110@gmail.com', 23, '2024-07-23 05:17:31', 1),
(385, '::1', 'ayaris2110@gmail.com', 23, '2024-07-23 10:06:05', 1),
(386, '::1', 'ayaris2110@gmail.com', 23, '2024-07-24 02:34:46', 1),
(387, '::1', 'ayaris2110@gmail.com', 23, '2024-07-24 03:07:22', 1),
(388, '::1', 'ayaris2110@gmail.com', 23, '2024-07-24 09:31:04', 1),
(389, '::1', 'ayaris2110@gmail.com', 23, '2024-07-25 02:42:01', 1),
(390, '::1', 'ayaris2110@gmail.com', 23, '2024-07-26 02:36:30', 1),
(391, '::1', 'ayaris2110@gmail.com', 23, '2024-07-27 00:42:45', 1),
(392, '::1', 'ayaris2110@gmail.com', 23, '2024-07-28 10:55:48', 1),
(393, '::1', 'ayaris2110@gmail.com', 23, '2024-07-29 01:04:11', 1),
(394, '::1', 'user1', NULL, '2024-07-29 05:53:07', 0),
(395, '::1', 'ayaris2110@gmail.com', 23, '2024-07-29 05:53:12', 1),
(396, '::1', 'aurahomesta@gmail.com', 13, '2024-07-29 10:03:41', 1),
(397, '::1', 'owner1', NULL, '2024-07-29 10:07:46', 0),
(398, '::1', 'aurahomesta@gmail.com', 13, '2024-07-29 10:07:50', 1),
(399, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-07-29 10:09:45', 1),
(400, '::1', 'ayaris2110@gmail.com', 23, '2024-07-29 10:34:49', 1),
(401, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-07-30 01:56:47', 1),
(402, '::1', 'user1', NULL, '2024-07-30 02:00:06', 0),
(403, '::1', 'ayaris2110@gmail.com', 23, '2024-07-30 02:00:10', 1),
(404, '::1', 'ayaris2110@gmail.com', 23, '2024-07-30 06:03:23', 1),
(405, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-07-31 02:08:56', 1),
(406, '::1', 'ayaris2110@gmail.com', 23, '2024-07-31 02:32:51', 1),
(407, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-07-31 22:10:20', 1),
(408, '::1', 'owner0', NULL, '2024-08-02 10:47:16', 0),
(409, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-08-02 10:47:22', 1),
(410, '::1', 'homestayharausyafiq@gmail.com', 9, '2024-08-04 09:37:33', 1),
(411, '::1', 'user2', NULL, '2024-08-04 09:39:31', 0),
(412, '::1', 'aventureman.idris2110@gmail.com', 24, '2024-08-04 09:39:56', 1),
(413, '::1', 'mutia', NULL, '2024-09-09 12:34:23', 0),
(414, '::1', 'user1', NULL, '2024-09-09 12:34:31', 0),
(415, '::1', 'ayaris2110@gmail.com', 23, '2024-09-09 12:34:34', 1),
(416, '::1', 'aurahomesta@gmail.com', 13, '2024-09-19 20:20:14', 1),
(417, '::1', 'aurahomesta@gmail.com', 13, '2024-09-20 10:05:01', 1),
(418, '::1', 'accadmin1@email.com', 7, '2024-09-22 18:12:58', 1),
(419, '::1', 'accadmin1@email.com', 7, '2024-09-22 18:21:41', 1),
(420, '::1', 'accadmin1@email.com', 7, '2024-09-22 22:46:26', 1),
(421, '::1', 'accadmin1@email.com', 7, '2024-09-23 01:13:57', 1),
(422, '::1', 'accadmin1@email.com', 7, '2024-09-23 21:34:23', 1),
(423, '::1', 'user1', NULL, '2024-09-28 02:33:09', 0),
(424, '::1', 'user', NULL, '2024-09-28 06:40:05', 0),
(425, '::1', 'hallo@gmail.com', 28, '2024-09-28 09:05:04', 1),
(426, '::1', 'hallo@gmail.com', 28, '2024-09-28 21:59:13', 1),
(427, '::1', 'owner15@gmail.com', 26, '2024-09-28 22:23:04', 1),
(428, '::1', 'aurahomesta@gmail.com', 13, '2024-09-28 22:25:21', 1),
(429, '::1', 'owner15@gmail.com', 26, '2024-09-28 23:00:51', 1),
(430, '::1', 'hallo@gmail.com', 28, '2024-09-30 06:49:13', 1),
(431, '::1', 'hallo@gmail.com', 28, '2024-09-30 11:05:51', 1),
(432, '::1', 'hallo@gmail.com', 28, '2024-09-30 22:47:04', 1),
(433, '::1', 'owner15@gmail.com', 26, '2024-09-30 22:50:31', 1),
(434, '::1', 'accadmin1@email.com', 7, '2024-10-01 08:06:37', 1);

-- --------------------------------------------------------

--
-- Table structure for table `auth_permissions`
--

CREATE TABLE `auth_permissions` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `auth_reset_attempts`
--

CREATE TABLE `auth_reset_attempts` (
  `id` int UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `ip_address` varchar(255) NOT NULL,
  `user_agent` varchar(255) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `auth_tokens`
--

CREATE TABLE `auth_tokens` (
  `id` int UNSIGNED NOT NULL,
  `selector` varchar(255) NOT NULL,
  `hashedValidator` varchar(255) NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `expires` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `auth_users_permissions`
--

CREATE TABLE `auth_users_permissions` (
  `user_id` int UNSIGNED NOT NULL DEFAULT '0',
  `permission_id` int UNSIGNED NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

-- --------------------------------------------------------

--
-- Table structure for table `city`
--

CREATE TABLE `city` (
  `id` varchar(3) NOT NULL,
  `name` varchar(35) NOT NULL,
  `geom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `city`
--

INSERT INTO `city` (`id`, `name`, `geom`) VALUES
('C01', 'Agam Regency', 'C01.geojson'),
('C02', 'Dharmasraya Regency', 'C02.geojson'),
('C03', 'Kepulauan Mentawai Regency', 'C03.geojson'),
('C05', 'Padang Pariaman Regency', 'C05.geojson'),
('C06', 'Pasaman Regency', 'C06.geojson'),
('C07', 'Pasaman Barat Regency', 'C07.geojson'),
('C08', 'Pesisir Selatan Regency', 'C08.geojson'),
('C09', 'Sijunjung Regency', 'C09.geojson'),
('C10', 'Solok Regency', 'C10.geojson'),
('C11', 'Solok Selatan Regency', 'C11.geojson'),
('C12', 'Tanah Datar Regency', 'C12.geojson'),
('C13', 'Bukittinggi City', 'C13.geojson'),
('C14', 'Padang City', 'C14.geojson'),
('C15', 'Padang Panjang City', 'C15.geojson'),
('C16', 'Pariaman City', 'C16.geojson'),
('C17', 'Payakumbuh City', 'C17.geojson'),
('C18', 'Sawahlunto City', 'C18.geojson'),
('C19', 'Solok City', 'C19.geojson'),
('C21', 'Lima Puluh Kota Regency', 'C20.geojson');

-- --------------------------------------------------------

--
-- Table structure for table `country`
--

CREATE TABLE `country` (
  `id` varchar(3) NOT NULL,
  `name` varchar(25) NOT NULL,
  `geom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `country`
--

INSERT INTO `country` (`id`, `name`, `geom`) VALUES
('N01', 'Singapura', 'N01.geojson'),
('N02', 'Malaysia', 'N02.geojson'),
('N03', 'Indonesia', 'N03.geojson');

-- --------------------------------------------------------

--
-- Table structure for table `culinary_place`
--

CREATE TABLE `culinary_place` (
  `id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(50) NOT NULL,
  `address` varchar(100) DEFAULT NULL,
  `employee_name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `open` time DEFAULT NULL,
  `close` time DEFAULT NULL,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `culinary_place`
--

INSERT INTO `culinary_place` (`id`, `name`, `address`, `employee_name`, `phone`, `open`, `close`, `geom`, `lat`, `lng`, `description`, `created_at`, `updated_at`) VALUES
('C1', 'Rumah Makan Barokah', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, '081261884909', '12:00:00', '18:00:00', 0x00000000010600000001000000010300000001000000050000004319542798435940ed37774fa9a9f7bf55388460994359403cdcfa33d4a8f7bfa54f65e39a435940c8605f4cfea8f7bf6f6cafd199435940f7273c40c6a9f7bf4319542798435940ed37774fa9a9f7bf, '-1.47893691', '101.05623765', 'Bintang Fajar adalah tempat kuliner yang menghadirkan keajaiban rasa melalui kreasinya, yaitu Rakik Kacang. Ini bukan sekadar camilan, melainkan sebuah seni kuliner yang meramu kacang pilihan menjadi gurih dan renyah dengan sentuhan rahasia yang memikat lidah.', '2023-12-02 01:13:25', '2023-12-03 16:13:39'),
('C2', 'Pujasera', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, '082267248766', '10:00:00', '18:00:00', 0x0000000001060000000100000001030000000100000009000000d9dce99c69435940910450450cacf7bfd0ad19296a4359401d3ff98757acf7bf3dda35806e435940bf355dedb7abf7bf1666912d714359409d743c65f1aaf7bf96bad80e744359406bb81d8ef9a9f7bf04a3ab7472435940a4a32685d6a9f7bf2f6a6e796f435940b8ca27e2f7aaf7bf4b4afd866d435940c003bf3689abf7bfd9dce99c69435940910450450cacf7bf, '-1.47900568', '101.05388615', NULL, '2023-12-02 01:29:02', '2023-12-02 01:29:02'),
('C3', 'Ampera Nasi Goreng Masakan Bukittinggi', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, NULL, '19:00:00', '23:00:00', 0x0000000001060000000100000001030000000100000005000000a319bfb6e0435940f9ac5aa1d0c0f7bff2332a2ee14359406c950c440ec1f7bf5af416eae24359408c344a87ecc0f7bf62ac7a6de2435940db823a4cacc0f7bfa319bfb6e0435940f9ac5aa1d0c0f7bf, '-1.48459129', '101.06064739', NULL, '2023-12-02 12:33:23', '2023-12-02 13:14:54'),
('C4', 'Ampera Aura Zaky', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, NULL, '10:00:00', '21:00:00', 0x00000000010600000001000000010300000001000000050000000cb86a9cc7435940c2b3755982b9f7bf7742e2fac84359408a65822badb9f7bfc2092fc0c94359407c156baa5eb9f7bf2f7b9535c8435940fe9f735b2db9f7bf0cb86a9cc7435940c2b3755982b9f7bf, '-1.48278166', '101.05911647', NULL, '2023-12-02 13:18:41', '2023-12-02 13:18:41'),
('C5', 'Top Chicken', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, NULL, '10:00:00', '22:00:00', 0x00000000010600000001000000010300000001000000050000008a3cc06ae6435940d1bc2b8481c1f7bfc86ff7eae7435940e22ec75f62c1f7bf3c3b66dce8435940f615794603c2f7bf7f313e35e7435940d412c6c421c2f7bf8a3cc06ae6435940d1bc2b8481c1f7bf, '-1.48477483', '101.06099796', NULL, '2023-12-02 13:22:18', '2023-12-02 13:22:18'),
('C6', 'Rumah Makan Ida', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, NULL, '10:00:00', '22:00:00', 0x0000000001060000000100000001030000000100000006000000d83ada97964359404cd4b1ab7aa9f7bfd83ada97964359404cd4b1ab7aa9f7bf02a79c9b95435940a690e91664a9f7bff278ac2a96435940e8000de207a9f7bffe7a621f9743594088a5f7851da9f7bfd83ada97964359404cd4b1ab7aa9f7bf, '-1.47883495', '101.05603172', NULL, '2023-12-02 13:22:18', '2023-12-02 13:22:18');

-- --------------------------------------------------------

--
-- Table structure for table `culinary_place_gallery`
--

CREATE TABLE `culinary_place_gallery` (
  `id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `culinary_place_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `url` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `culinary_place_gallery`
--

INSERT INTO `culinary_place_gallery` (`id`, `culinary_place_id`, `url`, `created_at`, `updated_at`) VALUES
('004', 'C2', 'C2-1.jpg', '2023-12-02 01:29:02', '2023-12-02 01:29:02'),
('005', 'C3', 'C3-1.jpg', '2023-12-02 13:14:54', '2023-12-02 13:14:54'),
('006', 'C4', 'C4-1.jpg', '2023-12-02 13:18:41', '2023-12-02 13:18:41'),
('007', 'C5', 'C5-1.jpg', '2023-12-02 13:22:18', '2023-12-02 13:22:18'),
('012', 'C1', 'C1-1.jpg', '2023-12-03 16:13:40', '2023-12-03 16:13:40'),
('013', 'C1', 'C1-2.jpg', '2023-12-03 16:13:40', '2023-12-03 16:13:40');

-- --------------------------------------------------------

--
-- Table structure for table `culinary_product`
--

CREATE TABLE `culinary_product` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `culinary_product`
--

INSERT INTO `culinary_product` (`id`, `name`, `created_at`, `updated_at`) VALUES
('01', 'Nasi Goreng', '2023-11-10 00:51:16', '2023-12-02 15:10:30'),
('02', 'Rakik Kacang', '2023-11-10 19:00:55', '2023-11-10 19:00:55'),
('03', 'Roti Bakar', '2023-11-11 19:01:31', '2023-11-11 19:01:31'),
('04', 'Cheese Tea', '2023-12-02 15:12:39', '2023-12-02 15:12:39');

-- --------------------------------------------------------

--
-- Table structure for table `culinary_product_detail`
--

CREATE TABLE `culinary_product_detail` (
  `culinary_place_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `culinary_product_id` varchar(2) NOT NULL,
  `price` int UNSIGNED NOT NULL,
  `image_url` text,
  `description` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `culinary_product_detail`
--

INSERT INTO `culinary_product_detail` (`culinary_place_id`, `culinary_product_id`, `price`, `image_url`, `description`, `created_at`, `updated_at`) VALUES
('C1', '02', 5000, 'C1P-1.jpg', NULL, '2023-12-02 01:23:06', '2023-12-02 01:23:06');

-- --------------------------------------------------------

--
-- Table structure for table `event`
--

CREATE TABLE `event` (
  `id` varchar(3) NOT NULL,
  `name` varchar(40) NOT NULL,
  `description` text,
  `ticket_price` int DEFAULT '0',
  `event_organizer` varchar(50) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `event`
--

INSERT INTO `event` (`id`, `name`, `description`, `ticket_price`, `event_organizer`, `phone`, `geom`, `lat`, `lng`, `created_at`, `updated_at`) VALUES
('E01', 'Panjat Tebing', 'Event ini menyediakan ruang untuk edukasi dan promosi keamanan dalam beraktivitas panjat tebing. Terdapat workshop dan sesi diskusi yang melibatkan para ahli panjat tebing, bertujuan untuk meningkatkan pemahaman peserta tentang keselamatan dan teknik panjat tebing yang benar.', 100000, 'Komunitas Merah Putih', '082268090256', 0xe6100000010300000001000000050000002a5cb4b1b62a59403a5c92c6a615bdbf295cb4b7b02a5940bd73c0c22e33bdbf2a5cb40bb72a5940cce149c16e3ebdbf2a5cb49dbb2a594078fda9c3262cbdbf2a5cb4b1b62a59403a5c92c6a615bdbf, '-0.10116888', '100.66670607', '2023-12-12 18:35:07', '2024-01-20 12:36:29'),
('E02', 'Art and Culture Festival', 'Art and Culture Festival di Lembah Harau adalah sebuah perayaan yang memukau, merayakan kekayaan warisan seni dan budaya yang khas dari daerah ini. Terletak di tengah-tengah keindahan alam Lembah Harau, acara ini menggabungkan keunikan seni, musik, tarian, dan warisan budaya untuk menciptakan pengalaman yang tak terlupakan.', 0, 'Nagari Lembah Harau', '081261499095', 0xe610000001030000000100000005000000c3df818e672a5940979c44a4d5d9bebfc4df815e6a2a5940f00c31a45cdabebfc4df815e6a2a594001844ca383e0bebfc3df81bb672a594001844ca383e0bebfc3df818e672a5940979c44a4d5d9bebf, '-0.12056235', '100.66265643', '2024-01-19 19:22:26', '2024-01-19 19:22:26');

-- --------------------------------------------------------

--
-- Table structure for table `event_date`
--

CREATE TABLE `event_date` (
  `event_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_date`
--

INSERT INTO `event_date` (`event_id`, `date`) VALUES
('E01', '2023-12-14'),
('E01', '2023-12-20'),
('E01', '2024-01-16'),
('E01', '2024-01-18'),
('E02', '2024-01-16');

-- --------------------------------------------------------

--
-- Table structure for table `event_gallery`
--

CREATE TABLE `event_gallery` (
  `id` varchar(3) NOT NULL,
  `event_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `url` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `event_gallery`
--

INSERT INTO `event_gallery` (`id`, `event_id`, `url`, `created_at`, `updated_at`) VALUES
('003', 'E02', 'E2-1.jpg', '2024-01-19 19:22:26', '2024-01-19 19:22:26'),
('004', 'E02', 'E2-2.jpg', '2024-01-19 19:22:26', '2024-01-19 19:22:26'),
('005', 'E02', 'E2-3.jpg', '2024-01-19 19:22:26', '2024-01-19 19:22:26'),
('006', 'E01', 'E1-1.jpg', '2024-01-20 12:36:29', '2024-01-20 12:36:29');

-- --------------------------------------------------------

--
-- Table structure for table `homestay`
--

CREATE TABLE `homestay` (
  `id` varchar(3) NOT NULL,
  `name` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `status` varchar(10) NOT NULL,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `owner` int UNSIGNED NOT NULL,
  `open` time DEFAULT NULL,
  `close` time DEFAULT NULL,
  `description` text,
  `price` int NOT NULL,
  `video_url` text,
  `cek` tinyint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `homestay`
--

INSERT INTO `homestay` (`id`, `name`, `address`, `status`, `geom`, `lat`, `lng`, `owner`, `open`, `close`, `description`, `price`, `video_url`, `cek`, `created_at`, `updated_at`) VALUES
('H01', 'Homestay 02', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x00000000010600000001000000010300000001000000060000000efe6829cf43594001d87e4bdfb6f7bf0efe6829cf43594001d87e4bdfb6f7bfa123d25bcd435940812a1c8b02b7f7bfb7cd1469ce435940e59b5400beb7f7bf15a09d16d0435940f0930bf59db7f7bf0efe6829cf43594001d87e4bdfb6f7bf, '-1.48226368', '101.05949955', 9, '10:00:00', '18:00:00', 'Homestay Harau Syafiq adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H02', 'Homestay 01', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x0000000001060000000100000001030000000100000005000000819f9168ca43594031e02bfae5b6f7bf7650c1b5c8435940261705230eb7f7bf52357c47ca435940920d5321beb7f7bf29afd8f0cb43594015d4576d92b7f7bf819f9168ca43594031e02bfae5b6f7bf, '-1.48223686', '101.05921523', 13, '10:00:00', '18:00:00', 'Homestay Aura adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 12:59:05', '2024-02-26 14:05:06'),
('H03', 'Homestay 03', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x0000000001060000000100000001030000000100000005000000943d9a2ac743594032f44d4f5cb9f7bf9b0c6681c8435940c0dd24f497b9f7bf90e83e19c7435940c0e820d516baf7bfcf4325d8c543594002b036c4d5b9f7bf943d9a2ac743594032f44d4f5cb9f7bf, '-1.48278663', '101.05904822', 14, '10:00:00', '18:00:00', 'Meliya Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('H04', 'Homestay 04', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x00000000010600000001000000010300000001000000050000004dea5c06ba4359406a7aa0991db9f7bf8217648cbc435940417442300cb9f7bf86cc1044bd4359401743e1b5deb9f7bfdc95b37eba43594095c3c033fbb9f7bf4dea5c06ba4359406a7aa0991db9f7bf, '-1.48281576', '101.05828115', 15, '10:00:00', '18:00:00', 'Abyan Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:04:25', '2024-02-26 16:06:12'),
('H05', 'Homestay 05', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000b00000067fecf5ac543594046a139d3b6c0f7bf4d904611c74359408c2cd57ca3c0f7bf2197044ac7435940a0cb95dcf9c0f7bf644ca1a3c8435940898b5942eec0f7bf408401f1c843594051f8706455c1f7bfe7120a05c64359401b78fd7670c1f7bf9e553febc5435940c7834ff24ec1f7bf6e2f726fc54359406e476a1a54c1f7bfa259564bc54359408d4b65d321c1f7bf0adba9b7c54359409cd443611bc1f7bf67fecf5ac543594046a139d3b6c0f7bf, '-1.48464587', '101.05898453', 16, '10:00:00', '18:00:00', 'Homestay Bilza adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:12:45', '2024-02-26 16:12:45'),
('H06', 'Homestay 06', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x0000000001060000000100000001030000000100000005000000cd7c3b12bb435940e08a7f28a7c5f7bf1a6dcc5cbe43594084ceae1346c5f7bfcc995ecbbf43594065b83b8105c6f7bfea24eb6abc4359407defc4035dc6f7bfcd7c3b12bb435940e08a7f28a7c5f7bf, '-1.48574417', '101.05844588', 17, '10:00:00', '18:00:00', 'Homestay IBU adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:24:11', '2024-02-26 16:24:11'),
('H07', 'Homestay 07', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000700000002e7fee9cb435940ac042cffdccbf7bf4df6b1acce435940b560a0a58fcbf7bf41ea6c8cd04359406174b89f5cccf7bfbda8a72dcf435940b76049fc78ccf7bf0239e792ce435940ed06df1432ccf7bfd4e9a5c2cc435940cbb0a4c158ccf7bf02e7fee9cb435940ac042cffdccbf7bf, '-1.48729528', '101.05948819', 18, '10:00:00', '18:00:00', 'Dangau pitossa adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H08', 'Homestay 08', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000900000083cae9c3c743594022da8ae8a6c4f7bfceb02832c94359406649204892c4f7bf0d393ad7c9435940cb3b3ffb2cc5f7bf9028178dc843594065669c073fc5f7bfc152fb68c8435940664d173f25c5f7bf8dfb8bd8c7435940d83253d930c5f7bfb7f4cd9fc743594071bcff19efc4f7bfa48e7216c843594078d1c37fe3c4f7bf83cae9c3c743594022da8ae8a6c4f7bf, '-1.48557037', '101.05912797', 19, '10:00:00', '18:00:00', 'Oston Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H09', 'Homestay 09', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0xe6100000010300000001000000050000003c1b76f5082b594075ac5c818d15bcbf3c1bf6fa0a2b5940d7cd907ec12cbcbf3b1b36b70e2b59400bbf187f5c28bcbf3c1b36f50c2b59400e667980ef1cbcbf3c1b76f5082b594075ac5c818d15bcbf, '-1.48068956', '101.06100976', 20, '10:00:00', '18:00:00', 'Oston Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('H10', 'Homestay 10', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0xe61000000103000000010000000b0000006d9223fd2a2b59407b6a1e0c4e06bcbf6e92e3dd2f2b5940b31efe0b5c07bcbf6e9263c72f2b594053cd2409171fbcbf6d9223e6322b594094b20909f81fbcbf6e92a3cf322b59404e4ba307922bbcbf6e92e321282b594068dd9d07bf2bbcbf6e92632a272b5940ad4404092520bcbf6d9223492a2b59400a275009af1dbcbf6e92233b292b59407905720bee0bbcbf6e92e3c42a2b5940a168770bc10bbcbf6d9223fd2a2b59407b6a1e0c4e06bcbf, '-1.48175512', '101.06008124', 21, '10:00:00', '18:00:00', 'Oston Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('H11', 'Homestay 11', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000c0000007a1a5023c4435940809c3de877bdf7bf40e83d87c5435940cef91b7671bdf7bfbecfec7cc5435940d66051c3acbdf7bf5facc6d9c5435940721a580daebdf7bfa138efdec543594023d521bad4bdf7bf058db796c543594023d521bad4bdf7bf39b79b72c543594091e2bb5d23bef7bfb575d613c4435940f97cddcf29bef7bf73e9ad0ec4435940f97cddcf29bef7bf73e9ad0ec4435940f97cddcf29bef7bf73e9ad0ec4435940f97cddcf29bef7bf7a1a5023c4435940809c3de877bdf7bf, '-1.48382701', '101.05886107', 22, '10:00:00', '18:00:00', 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H12', 'Homestay 12', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000c000000e7bbb232c8435940348e25a0bcbcf7bfedc9d57cc94359408669c793aabcf7bf0587a096c9435940c1698af6cfbcf7bfd3089bdbca435940aa9f54a6c5bcf7bfe4b3d223cb435940dbb47515fdbcf7bfb8c4be1cca43594099dcaa6238bdf7bf22cfecdcc8435940c3ee086f4abdf7bf2be15ac2c8435940909a34c92cbdf7bf5ee6960ec8435940f08a82a630bdf7bf64f829e0c74359400ffc6ecbfbbcf7bfc0dac175c843594006a7460ff4bcf7bfe7bbb232c8435940348e25a0bcbcf7bf, '-1.48365332', '101.05915438', 23, '10:00:00', '18:00:00', 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H13', 'Homestay 13', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x0000000001060000000100000001030000000100000007000000431d6cacc3435940a7d1e922d6c2f7bff684fe86c543594053b199aac6c2f7bfea4f4512c64359405481edaa9cc3f7bff55b8a32c44359406fdc22fba6c3f7bff55b8a32c44359406fdc22fba6c3f7bff55b8a32c44359406fdc22fba6c3f7bf431d6cacc3435940a7d1e922d6c2f7bf, '-1.48515171', '101.05887946', 24, '10:00:00', '18:00:00', 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H14', 'Homestay 14', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000900000053aab035c2435940755b9ba876bef7bf99b54c98c54359409d989aa5a7bef7bf5b2d3bf3c44359405791ceef13bff7bf3338108cc4435940cb24c15b11bff7bf15748739c4435940ed65171b53bff7bf144b13e5c2435940f2e0c6a243bff7bf779bc43cc343594062c46a9ccfbef7bf02bc4307c24359409a09d73fb3bef7bf53aab035c2435940755b9ba876bef7bf, '-1.48408041', '101.05881840', 25, '10:00:00', '18:00:00', 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H15', 'Homestay 15', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'homestay', 0x000000000106000000010000000103000000010000000b0000008bdca889d2435940b3035d4c39caf7bfc15c8c6ed443594079d78cb010caf7bf124bf99cd44359400a96f65025caf7bf925f3347d5435940f0eece941dcaf7bfa1c17770d5435940b00d7ebe3fcaf7bf97634aa7d4435940d629e11453caf7bf11c9edecd4435940fb4ff39488caf7bf1f02bec1d34359409cb47a02a3caf7bf086fd783d3435940cced8c9974caf7bf7045abebd2435940de96d5c782caf7bf8bdca889d2435940b3035d4c39caf7bf, '-1.48689041', '101.05981498', 26, '10:00:00', '18:00:00', 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 150000, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H16', 'Rumah Gadang Batam Murni', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000060000000efe6829cf43594001d87e4bdfb6f7bf0efe6829cf43594001d87e4bdfb6f7bfa123d25bcd435940812a1c8b02b7f7bfb7cd1469ce435940e59b5400beb7f7bf15a09d16d0435940f0930bf59db7f7bf0efe6829cf43594001d87e4bdfb6f7bf, '-1.48215199', '101.05953436', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H17', 'Rumah Gadang 01', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000009000000afd0d91fc7435940ad55164238c7f7bfe1233250c84359402484a55722c7f7bf2105db50c74359404f5646c07ac6f7bf2e63081ac8435940d4f0f9ec6bc6f7bf72713ccfc74359401201220742c6f7bf7ad201ebc443594040f0b30590c6f7bfb4ab7c2bc5435940a2e71359d4c6f7bf8a5dba68c643594008f2b64cc2c6f7bfafd0d91fc7435940ad55164238c7f7bf, '-1.48601131', '101.05902521', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H18', 'Rumah Gadang 02', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000600000076c58232c74359406375133948c7f7bfe3736153c8435940a16095ba2fc7f7bfa7414fb7c9435940ebee9bd329c8f7bfc1abc1a0c843594040f605743ec8f7bf3c937096c843594040f605743ec8f7bf76c58232c74359406375133948c7f7bf, '-1.48620388', '101.05907854', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H19', 'Rumah Gadang 03', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000090000007a152f18c7435940a5a5f63b9ec8f7bff01d24a2c9435940f3ae574b7fc8f7bf8bc95beac94359406f8eca7cc7c8f7bfdebbdf78c9435940b648f238cfc8f7bff74ec6b6c943594001f30ea806c9f7bf597603bac843594064fe646a17c9f7bff6255262c8435940b786ffccd1c8f7bf574d8f65c7435940367e341ddcc8f7bf7a152f18c7435940a5a5f63b9ec8f7bf, '-1.48650608', '101.05912454', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H20', 'Rumah Gadang 04', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000005000000acef993ec84359408111087274c9f7bffe067bc1c9435940ce73ab6562c9f7bfb0459947ca43594020ae75a0edc9f7bfdb1567bac8435940c9d5d8f600caf7bfacef993ec84359408111087274c9f7bf, '-1.48670852', '101.05915845', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H21', 'Rumah Gadang 05', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000005000000aa6a3df5c8435940ad8f33f831caf7bfb2c4535eca435940c10ad7eb1fcaf7bfdab97ec5ca4359408340303c95caf7bfd9900a71c9435940d285a026abcaf7bfaa6a3df5c8435940ad8f33f831caf7bf, '-1.48691139', '101.05922044', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H22', 'Rumah Gadang 06', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000005000000b6a5a46fca435940472dda6850cbf7bf65e0ab95cb435940086c21502ccbf7bfe62171f4cc43594046868d7ea5cbf7bf7c7392d3cb435940b64e749dd2cbf7bfb6a5a46fca435940472dda6850cbf7bf, '-1.48717473', '101.05929221', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H23', 'Rumah Gadang 07', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000b0000007ebbc1ffd74359404c6e9987ecc9f7bf67514f16d94359409cece6b8c9c9f7bfc6a1006ed9435940f1d1923debc9f7bf04a80663da4359409601ddc9c7c9f7bf42301808db43594022af3ec20ccaf7bf2d78d4d5d843594062dec77659caf7bf3f5c24afd84359401ffa71b448caf7bf8c9bfa78d8435940e787a35f52caf7bf944ea83dd8435940ae8e0bb934caf7bf29c93d71d8435940b54cddb22bcaf7bf7ebbc1ffd74359404c6e9987ecc9f7bf, '-1.48683411', '101.06011941', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H24', 'Rumah Gadang 08', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000900000070eda449d14359408ae5402e98c9f7bf3035709dd3435940699d3b4265c9f7bffc0a8cc1d3435940ca4db9c07dc9f7bf3f19c076d3435940fb72fba48ac9f7bf8f8521f5d3435940cda3cd87e5c9f7bfb9d3e3b7d243594046e672c205caf7bfdc9b836ad24359404c9c81b4d6c9f7bfb0f7c19ed1435940a35c9f81dcc9f7bf70eda449d14359408ae5402e98c9f7bf, '-1.48673676', '101.05974914', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H25', 'Rumah Gadang 09', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000050000009b099ed2ce435940d38766345bc7f7bf47408e98d04359400c4f4fb156c7f7bf1d474cd1d04359405921aaa3fdc7f7bf9a879222cf435940539d030b0fc8f7bf9b099ed2ce435940d38766345bc7f7bf, '-1.48626102', '101.05959254', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H26', 'Rumah Gadang 10', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000070000001560202ecf435940b878ef9da1c0f7bfdfdca4f6d0435940de6ce5ae9fc0f7bfc09610f4d0435940fd5fb84ac8c0f7bfb9e7798fd04359402c12bf94c9c0f7bfda2d0e92d0435940f6b1a20858c1f7bfbfefa74fcf43594078c4b6e65bc1f7bf1560202ecf435940b878ef9da1c0f7bf, '-1.48458968', '101.05956086', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H27', 'Rumah Gadang Gajah Maram', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000d00000068917768d24359408554f0576dbff7bff303dfdbd3435940ea8edf1e6abff7bff303dfdbd343594010107c67b9bff7bf74181986d44359406d6a7f0cbabff7bf1777fe92d44359406b9b406c10c0f7bf144a73ded3435940f56a5b9415c0f7bfbaa858ebd343594073c860db47c0f7bf1d52a19ed2435940e6af8fe150c0f7bf3567938cd2435940e1e4bd48f7bff7bf0f726825d243594016f3c737f9bff7bfab9fab1dd2435940454bdd18ccbff7bf0df05c75d243594027e2cf84c9bff7bf68917768d24359408554f0576dbff7bf, '-1.48431720', '101.05976218', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H28', 'Rumah Gadang 12', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000005000000e9809d4ad44359401daf98d74eb9f7bfce941fb1d543594009898ee84cb9f7bf6dc262a9d543594032d1a5bde3b9f7bf290dc64fd443594035ad9bcee1b9f7bfe9809d4ad44359401daf98d74eb9f7bf, '-1.48280790', '101.05988636', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H29', 'Rumah Gadang 13', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000090000001314a41dd4435940bb288e404eb8f7bfc9fd41a8d5435940f38b91e54eb8f7bff07478bfd54359406f8479093eb9f7bf1314a41dd4435940cc0c879d40b9f7bf1314a41dd443594009aeb004e7b8f7bf30aba1bbd34359400638be98e9b8f7bfac9250b1d34359405e42d179bcb8f7bf91fb5213d4435940aadfcdd4bbb8f7bf1314a41dd4435940bb288e404eb8f7bf, '-1.48264434', '101.05986088', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H30', 'Rumah Gadang 14', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000005000000169286efd34359404d4f75ae97b7f7bf715c1537d54359401cd645a88eb7f7bf82be5960d543594059312cd21bb8f7bf27f4ca18d44359406ce9435520b8f7bf169286efd34359404d4f75ae97b7f7bf, '-1.48238294', '101.05984496', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H31', 'Rumah Gadang 15', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000009000000625afaf0d2435940f88bbcfd6ab6f7bfd13564c6d4435940a01827a14eb6f7bf9a07698ad5435940213fae16fab6f7bf8efebbbcd3435940578f437316b7f7bf14991877d343594041da3a2ce4b6f7bf199d2fd7d243594047e29938f6b6f7bf1a1f3b87d24359406ba73f79b4b6f7bf5fd8ee40d34359403761e7b6a3b6f7bf625afaf0d2435940f88bbcfd6ab6f7bf, '-1.48209065', '101.05981071', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H32', 'Rumah Gadang 16', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000009000000edb8ad51d24359409469654ae6b5f7bfabd3edf0d34359404110a731c2b5f7bf0371f183d4435940fe68d4e72bb6f7bfebb496f1d2435940c0a6920050b6f7bf24101de2d2435940331863fa46b6f7bfbc8ec975d243594090db8bb64eb6f7bf8ce6f049d2435940c0ced78c2cb6f7bfcbf00d9fd24359407a0c9e9721b6f7bfedb8ad51d24359409469654ae6b5f7bf, '-1.48193090', '101.05977089', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H33', 'Rumah Gadang 17', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000005000000723178f9bd43594088789b5aa1c1f7bf3d8b2953c0435940fe9d82f556c1f7bffdf92de2c143594059b8958f34c2f7bf32a07c88bf435940444088206fc2f7bf723178f9bd43594088789b5aa1c1f7bf, '-1.48479642', '101.05855091', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H34', 'Rumah Gadang 18', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000050000001e0a7fd9b2435940741e55570fbef7bfbd552fd4b4435940553b2c5ae9bdf7bf6022332ab6435940bda9ee05f8bef7bfa73482f6b34359400467618227bff7bf1e0a7fd9b2435940741e55570fbef7bf, '-1.48397003', '101.05788247', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H35', 'Rumah Gadang 19', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000007000000b1b515eed6435940c2145654a3b5f7bf01851dadd94359402a38522b8db5f7bf14f11dd3d9435940a212eb351db6f7bf4116191ed84359409394c78a23b6f7bf1e3e18d2d74359407480ef7bccb5f7bf13536b07d7435940e4a12611ceb5f7bfb1b515eed6435940c2145654a3b5f7bf, '-1.48190484', '101.06011032', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H36', 'Rumah Gadang 20', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000009000000122ca9fbda43594052aeee6288b4f7bf70fd5771dc435940931490f976b4f7bfc3e3591cdd435940f0d678ac26b5f7bfbc7900addb43594018f1315633b5f7bf3f3aaa5adb4359402016a8effbb4f7bf1a62a90edb435940c05d161affb4f7bf9e2253bcda4359408700e7f3c2b4f7bfdf9c5441db435940e549d309bbb4f7bf122ca9fbda43594052aeee6288b4f7bf, '-1.48164105', '101.06030333', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H37', 'Rumah Gadang 21', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000500000008cf0ea8d7435940e5ded13032b6f7bfb1cbd5c0d9435940ee8894c328b6f7bfc85542efd943594050936913f3b6f7bf0ef865f6d7435940e49a04c7fbb6f7bf08cf0ea8d7435940e5ded13032b6f7bf, '-1.48208208', '101.06010092', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H38', 'Rumah Gadang 22', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000050000003224cf0ddc43594096b577387eb5f7bf4dc82b47dd4359400ccef55773b5f7bf7197ce8cdd435940da7f1eabfbb5f7bfba466a19dc435940568f307801b6f7bf3224cf0ddc43594096b577387eb5f7bf, '-1.48183092', '101.06034304', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H39', 'Rumah Gadang 23', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000600000040830897d9435940992cb6518ab8f7bf1e9d4323db435940827477757db8f7bfcacc13cddb435940e7c4c5122bb9f7bfcacc13cddb435940e7c4c5122bb9f7bf234213dfd943594034d2b0ca3bb9f7bf40830897d9435940992cb6518ab8f7bf, '-1.48260428', '101.06021218', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H40', 'Rumah Gadang 24', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000070000005cd52eccdd4359403c011cb18fb3f7bfb9d97702df43594056823b6881b3f7bfd2541d85df435940eee56c9aefb3f7bffa5fedf0dd43594085c7261207b4f7bfe6586ed8dd435940837b9a85ebb3f7bf4a42d61dde435940fd402a61e4b3f7bf5cd52eccdd4359403c011cb18fb3f7bf, '-1.48137592', '101.06045394', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H41', 'Rumah Gadang 25', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x000000000106000000010000000103000000010000000e0000006b89bfcbd8435940754ec5f277b2f7bfdb5a74e5d9435940ea77cf5b5ab2f7bfb4c09c1eda435940f7d8f2dd73b2f7bfe67cd4eeda4359403a290b7b60b2f7bfe67cd4eeda4359403a290b7b60b2f7bf77ae4d9adb435940f4ef04dda5b2f7bf33eb96b1da4359405eb6fa73c3b2f7bf84cd7fdeda435940463d8700dfb2f7bf9f7f0ad1d94359400e4d4178f6b2f7bf863e7883d943594028aca6b7d0b2f7bf8504654ed9435940e6f416dcd7b2f7bf201bfd08d9435940f7000cf7aab2f7bfbea5bb2dd9435940fa296ee7a7b2f7bf6b89bfcbd8435940754ec5f277b2f7bf, '-1.48112835', '101.06017190', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H42', 'Rumah Gadang 26', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x0000000001060000000100000001030000000100000007000000ceb4accf9a43594059db6a9597aaf7bffac5d8c59c435940016d787ac4aaf7bf7b9bde329c4359405061572518abf7bfeca378bc9b4359405fb048f10dabf7bf61e6257b9b435940981d92f540abf7bf8b2b091c9a4359408211665922abf7bfceb4accf9a43594059db6a9597aaf7bf, '-1.47917133', '101.05635654', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24'),
('H43', 'Rumah Gadang 27', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'none', 0x00000000010600000001000000010300000001000000090000000917a5378c43594095a157b57ba7f7bf1436d77b8b435940fc9392e7e9a7f7bf472c22818c435940831ce554ffa7f7bf46f20e4c8c43594064650ad718a8f7bfc9ca427e8d43594096a92f5932a8f7bf418116a78d435940b7a137c214a8f7bf840aba5a8e4359404611ec1f27a8f7bf76b174e18e435940a88d8b1cc2a7f7bf0917a5378c43594095a157b57ba7f7bf, '-1.47851061', '101.05548137', 27, NULL, NULL, 'Limpato Homestay adalah sebuah penginapan yang nyaman dan bersahaja yang terletak di Lembah Harau, sebuah destinasi alam yang indah di Sumatera Barat, Indonesia. Penginapan ini menawarkan pengalaman menginap yang autentik dan dekat dengan alam, dengan pemandangan yang memukau dari tebing batu yang mengelilingi lembah.', 0, NULL, 0, '2024-02-26 19:17:47', '2024-02-26 19:20:24');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_additional_amenities`
--

CREATE TABLE `homestay_additional_amenities` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `additional_amenities_id` varchar(3) NOT NULL,
  `name` varchar(50) NOT NULL,
  `category` varchar(1) NOT NULL,
  `price` int NOT NULL,
  `is_order_count_per_day` varchar(1) NOT NULL,
  `is_order_count_per_person` varchar(1) NOT NULL,
  `is_order_count_per_room` varchar(1) NOT NULL,
  `stock` int NOT NULL,
  `description` text NOT NULL,
  `image_url` text NOT NULL,
  `created_at` timestamp NOT NULL,
  `updated_at` timestamp NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `homestay_facility`
--

CREATE TABLE `homestay_facility` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `homestay_facility`
--

INSERT INTO `homestay_facility` (`id`, `name`, `created_at`, `updated_at`) VALUES
('01', 'Area Parkir', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('02', 'Taman', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('03', 'Spot Foto', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('04', 'Mushalla', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('05', 'Kantin', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('06', 'Gazebo', '2023-10-28 15:51:29', '2023-10-28 15:51:29');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_facility_detail`
--

CREATE TABLE `homestay_facility_detail` (
  `homestay_id` varchar(3) NOT NULL,
  `facility_id` varchar(2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `homestay_facility_detail`
--

INSERT INTO `homestay_facility_detail` (`homestay_id`, `facility_id`, `created_at`, `updated_at`) VALUES
('H01', '01', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H01', '02', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H01', '03', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H01', '04', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H01', '05', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H01', '06', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('H02', '01', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('H02', '02', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('H02', '03', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('H02', '06', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('H03', '01', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('H03', '03', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('H03', '05', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('H03', '06', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('H04', '01', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('H04', '02', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('H04', '03', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('H05', '01', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('H05', '02', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('H05', '03', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('H05', '05', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('H05', '06', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('H06', '01', '2024-02-26 16:24:11', '2024-02-26 16:24:11'),
('H07', '01', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H07', '02', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H07', '03', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H07', '04', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H07', '05', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H07', '06', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('H08', '01', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H08', '02', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H08', '03', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H08', '04', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H08', '05', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H08', '06', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('H09', '01', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('H09', '02', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('H09', '03', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('H09', '05', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('H09', '06', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('H10', '01', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('H10', '02', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('H10', '03', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('H10', '04', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('H10', '06', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('H11', '01', '2024-02-26 19:20:24', '2024-02-26 19:20:24'),
('H11', '06', '2024-02-26 19:20:24', '2024-02-26 19:20:24');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_gallery`
--

CREATE TABLE `homestay_gallery` (
  `id` varchar(3) NOT NULL,
  `homestay_id` varchar(3) NOT NULL,
  `url` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `homestay_gallery`
--

INSERT INTO `homestay_gallery` (`id`, `homestay_id`, `url`, `created_at`, `updated_at`) VALUES
('001', 'H01', '1708996942_a0187ce30534a5d19779.jpg', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('002', 'H01', '1708996756_23818827877eb8777f4f.jpg', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('003', 'H01', '1708996733_0459e7788d8cd3204108.jpg', '2024-02-26 12:22:25', '2024-02-26 12:22:25'),
('004', 'H01', '1708996735_ad723e3380fffc979c22.jpg', '2024-02-26 12:22:26', '2024-02-26 12:22:26'),
('005', 'H01', '1708996733_669be0e9573b4cc7bd81.jpg', '2024-02-26 12:22:26', '2024-02-26 12:22:26'),
('006', 'H01', '1708996704_30f2c3d0080c208f327f.jpg', '2024-02-26 12:22:26', '2024-02-26 12:22:26'),
('007', 'H02', '1709003046_136681fff32821764426.jpg', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('008', 'H02', '1709003048_526e1184880a0be1b510.jpg', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('009', 'H02', '1709003048_cea56da3bcd3e294d4ca.jpg', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('010', 'H02', '1709003046_fa1fd3796cf0e0a6524f.jpg', '2024-02-26 14:05:06', '2024-02-26 14:05:06'),
('011', 'H03', '1709009913_38ec234c6c8410d8f024.jpg', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('012', 'H03', '1709009901_64202b8e394cc2aad90f.jpg', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('013', 'H03', '1709009902_7aa91ee4c6b4b7664b38.jpg', '2024-02-26 15:58:36', '2024-02-26 15:58:36'),
('014', 'H04', '1709010307_2ab7305c50f7691a1a3c.jpg', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('015', 'H04', '1709010307_e958d35b54973534718a.jpg', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('016', 'H04', '1709010311_59592c3b76ed99cdbc40.jpg', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('017', 'H04', '1709010311_9a0dca992e1bdcc61496.jpg', '2024-02-26 16:06:12', '2024-02-26 16:06:12'),
('018', 'H05', '1709010753_123aa13d80dceeebc438.jpg', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('019', 'H05', '1709010753_fb8b97fef7c9b5726fd6.jpg', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('020', 'H05', '1709010756_20509d45f03a50ec2795.jpg', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('021', 'H05', '1709010756_37ea35ccf9b09dd17bc2.jpg', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('022', 'H05', '1709010751_05d184d986687335ea72.jpg', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('023', 'H05', '1709010750_b848d619d4223be3749a.jpg', '2024-02-26 16:12:46', '2024-02-26 16:12:46'),
('024', 'H06', '1709011448_819d97a6d86d3dc6294f.jpg', '2024-02-26 16:24:11', '2024-02-26 16:24:11'),
('025', 'H07', '1709012184_96150c0d81232727ad9d.jpg', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('026', 'H07', '1709012157_192c3c457d626e89d983.jpg', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('027', 'H07', '1709012136_a35f9801b8f5f331eff8.jpg', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('028', 'H07', '1709012113_5c38dcf83657d231773c.jpg', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('029', 'H07', '1709012112_83b76692148ec9b1b9d3.jpg', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('030', 'H07', '1709012115_6b82af8c4149003fdf52.jpg', '2024-02-26 16:36:27', '2024-02-26 16:36:27'),
('031', 'H08', '1709012606_c7b17b2ec7e4c265d284.jpg', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('032', 'H08', '1709012604_c399f4fadbeb4e943625.jpg', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('033', 'H08', '1709012603_8256e6540187320d4a74.jpg', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('034', 'H08', '1709012606_4a8028d98071cdc4dafc.jpg', '2024-02-26 16:43:34', '2024-02-26 16:43:34'),
('035', 'H09', '1709012814_d99a10ab32c005a0c3d7.jpg', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('036', 'H09', '1709012811_80bd16e0bfb315386cb2.jpg', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('037', 'H09', '1709012811_8a5597f02c03e659b2ae.jpg', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('038', 'H09', '1709012813_6633d657e10d01382dcb.jpg', '2024-02-26 16:47:02', '2024-02-26 16:47:02'),
('039', 'H10', '1709013336_9cf3df566c684739671d.jpg', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('040', 'H10', '1709013328_235f274ef77dad5b9707.jpg', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('041', 'H10', '1709013308_880ffbabd9297a05a02a.jpg', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('042', 'H10', '1709013312_eab8d2fd7f414955cbb7.jpg', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('043', 'H10', '1709013308_bba2e566121a4fd432b7.jpg', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('044', 'H10', '1709013311_f6a981f624467a133917.jpg', '2024-02-26 16:55:41', '2024-02-26 16:55:41'),
('045', 'H11', '1709022020_203ac63eadbc7865792b.jpg', '2024-02-26 19:20:24', '2024-02-26 19:20:24'),
('046', 'H11', '1709022021_0c0449818d7637b39352.jpg', '2024-02-26 19:20:24', '2024-02-26 19:20:24'),
('047', 'H11', '1709022022_ea237737fe250c819431.jpg', '2024-02-26 19:20:24', '2024-02-26 19:20:24');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_unit`
--

CREATE TABLE `homestay_unit` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `unit_type` varchar(2) NOT NULL,
  `unit_number` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(25) NOT NULL,
  `price` int NOT NULL,
  `capacity` int DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `homestay_unit`
--

INSERT INTO `homestay_unit` (`homestay_id`, `unit_type`, `unit_number`, `name`, `price`, `capacity`, `description`, `created_at`, `updated_at`) VALUES
('H01', '1', '1', 'Kamar 1', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 01:56:15', '2024-02-27 02:36:04'),
('H01', '1', '10', 'Kamar 10', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 13:39:10', '2024-02-27 13:39:10'),
('H01', '1', '11', 'Kamar 11', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 13:42:10', '2024-02-27 13:42:10'),
('H01', '1', '12', 'Kamar 12', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 13:43:37', '2024-02-27 13:43:37'),
('H01', '1', '13', 'Kamar 13', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 13:44:48', '2024-02-27 13:44:48'),
('H01', '1', '14', 'Rumah Barbie', 600000, 8, 'This villa is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 14:28:13', '2024-02-27 14:28:13'),
('H01', '1', '2', 'Kamar 2', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 02:49:40', '2024-02-27 02:49:40'),
('H01', '1', '3', 'Kamar 3', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 02:51:43', '2024-02-27 02:51:43'),
('H01', '1', '4', 'Kamar 4', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 02:54:11', '2024-02-27 02:54:11'),
('H01', '1', '5', 'Kamar 5', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 02:56:21', '2024-02-27 02:56:21'),
('H01', '1', '6', 'Kamar 6', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 02:58:49', '2024-02-27 02:58:49'),
('H01', '1', '7', 'Kamar 7', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 03:01:02', '2024-02-27 03:01:02'),
('H01', '1', '8', 'Kamar 8', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 13:36:04', '2024-02-27 13:36:04'),
('H01', '1', '9', 'Kamar 9', 350000, 3, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 13:37:49', '2024-02-27 13:37:49'),
('H02', '1', '1', 'Kamar 1', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 20:58:10', '2024-02-27 20:58:10'),
('H02', '1', '2', 'Kamar 2', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:00:43', '2024-02-27 21:00:43'),
('H02', '1', '3', 'Kamar 3', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:01:09', '2024-02-27 21:01:09'),
('H02', '1', '4', 'Kamar 4', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:02:08', '2024-02-27 21:02:08'),
('H02', '1', '5', 'Kamar 5', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:02:52', '2024-02-27 21:02:52'),
('H02', '1', '6', 'Kamar 6', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:11:35', '2024-02-27 21:11:35'),
('H02', '1', '7', 'Kamar 7', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:12:31', '2024-02-27 21:12:31'),
('H02', '1', '8', 'Kamar 8', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:13:30', '2024-02-27 21:13:30'),
('H02', '1', '9', 'Kamar 9 ', 350000, 2, 'This homestay room is a comfortable place to rest during your holiday. With simple but attractive decoration, this room is equipped with a comfortable bed and is clean', '2024-02-27 21:14:30', '2024-02-27 21:14:30');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_unit_facility`
--

CREATE TABLE `homestay_unit_facility` (
  `id` varchar(2) NOT NULL,
  `name` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `homestay_unit_facility`
--

INSERT INTO `homestay_unit_facility` (`id`, `name`, `created_at`, `updated_at`) VALUES
('02', 'AC', '2023-12-06 14:34:36', '2023-12-06 14:34:36'),
('03', 'Stove', '2023-12-06 14:34:47', '2024-02-27 02:40:22'),
('04', 'TV', '2023-12-06 14:47:37', '2023-12-06 14:47:37'),
('05', 'Refridgerator', '2023-12-07 15:00:07', '2024-02-27 02:40:01'),
('06', 'Toilet', '2024-02-27 01:58:47', '2024-02-27 01:58:47'),
('07', 'Bed', '2024-02-27 02:00:17', '2024-02-27 02:00:17'),
('08', 'Fan', '2024-02-27 20:59:04', '2024-02-27 20:59:04');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_unit_facility_detail`
--

CREATE TABLE `homestay_unit_facility_detail` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `unit_type` varchar(2) NOT NULL,
  `unit_number` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `facility_id` varchar(2) NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `homestay_unit_facility_detail`
--

INSERT INTO `homestay_unit_facility_detail` (`homestay_id`, `unit_type`, `unit_number`, `facility_id`, `description`, `created_at`, `updated_at`) VALUES
('H01', '1', '1', '06', 'toilet in room', '2024-02-27 02:39:15', '2024-02-27 02:39:15'),
('H01', '1', '1', '07', '1 single bed, 1 double bed', '2024-02-27 02:37:17', '2024-02-27 02:37:17'),
('H01', '1', '10', '06', 'toilet in room', '2024-02-27 13:39:49', '2024-02-27 13:39:49'),
('H01', '1', '10', '07', '1 single bed, 1 double bed', '2024-02-27 13:39:31', '2024-02-27 13:39:31'),
('H01', '1', '11', '06', 'toilet in room', '2024-02-27 13:42:57', '2024-02-27 13:42:57'),
('H01', '1', '11', '07', '1 single bed, 1 double bed', '2024-02-27 13:42:41', '2024-02-27 13:42:41'),
('H01', '1', '12', '06', 'toilet in room', '2024-02-27 13:43:55', '2024-02-27 13:43:55'),
('H01', '1', '12', '07', '1 single bed, 1 double bed', '2024-02-27 13:44:08', '2024-02-27 13:44:08'),
('H01', '1', '2', '06', 'toilet in room', '2024-02-27 02:50:11', '2024-02-27 02:50:11'),
('H01', '1', '2', '07', '1 single bed, 1 double bed', '2024-02-27 02:50:37', '2024-02-27 02:50:37'),
('H01', '1', '3', '06', 'toilet in room', '2024-02-27 02:52:57', '2024-02-27 02:52:57'),
('H01', '1', '3', '07', '1 single bed, 1 double bed', '2024-02-27 02:52:39', '2024-02-27 02:52:39'),
('H01', '1', '4', '06', 'toilet in room', '2024-02-27 02:55:18', '2024-02-27 02:55:18'),
('H01', '1', '4', '07', '1 single bed, 1 double bed', '2024-02-27 02:55:34', '2024-02-27 02:55:34'),
('H01', '1', '5', '06', 'toilet in room', '2024-02-27 02:56:41', '2024-02-27 02:56:41'),
('H01', '1', '5', '07', '1 single bed, 1 double bed', '2024-02-27 02:56:58', '2024-02-27 02:56:58'),
('H01', '1', '6', '06', 'toilet in room', '2024-02-27 02:59:46', '2024-02-27 02:59:46'),
('H01', '1', '6', '07', '1 single bed, 1 double bed', '2024-02-27 02:59:19', '2024-02-27 02:59:19'),
('H01', '1', '7', '06', 'toilet in room', '2024-02-27 03:01:35', '2024-02-27 03:01:35'),
('H01', '1', '7', '07', '1 single bed, 1 double bed', '2024-02-27 03:01:22', '2024-02-27 03:01:22'),
('H01', '1', '8', '06', 'toilet in room', '2024-02-27 13:36:24', '2024-02-27 13:36:24'),
('H01', '1', '8', '07', '1 single bed, 1 double bed', '2024-02-27 13:36:46', '2024-02-27 13:36:46'),
('H01', '1', '9', '06', 'toilet in room', '2024-02-27 13:40:04', '2024-02-27 13:40:04'),
('H01', '1', '9', '07', '1 single bed, 1 double bed', '2024-02-27 13:40:19', '2024-02-27 13:40:19'),
('H02', '1', '1', '07', 'Double bed', '2024-02-27 20:59:32', '2024-02-27 20:59:32'),
('H02', '1', '1', '08', NULL, '2024-02-27 20:59:52', '2024-02-27 20:59:52'),
('H02', '1', '3', '07', 'Double bed', '2024-02-27 21:01:23', '2024-02-27 21:01:23'),
('H02', '1', '3', '08', NULL, '2024-02-27 21:01:32', '2024-02-27 21:01:32'),
('H02', '1', '4', '07', 'Double bed', '2024-02-27 21:03:49', '2024-02-27 21:03:49'),
('H02', '1', '4', '08', NULL, '2024-02-27 21:03:57', '2024-02-27 21:03:57'),
('H02', '1', '5', '07', 'Double bed', '2024-02-27 21:03:09', '2024-02-27 21:03:09'),
('H02', '1', '5', '08', NULL, '2024-02-27 21:03:16', '2024-02-27 21:03:16'),
('H02', '1', '6', '07', 'Double bed', '2024-02-27 21:11:52', '2024-02-27 21:11:52'),
('H02', '1', '6', '08', NULL, '2024-02-27 21:12:00', '2024-02-27 21:12:00'),
('H02', '1', '7', '07', 'Double bed', '2024-02-27 21:12:44', '2024-02-27 21:12:44'),
('H02', '1', '7', '08', NULL, '2024-02-27 21:12:52', '2024-02-27 21:12:52'),
('H02', '1', '8', '07', 'Double bed', '2024-02-27 21:13:46', '2024-02-27 21:13:46'),
('H02', '1', '8', '08', NULL, '2024-02-27 21:13:56', '2024-02-27 21:13:56');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_unit_gallery`
--

CREATE TABLE `homestay_unit_gallery` (
  `id` varchar(3) NOT NULL,
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `unit_type` varchar(2) NOT NULL,
  `unit_number` varchar(2) NOT NULL,
  `url` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `homestay_unit_gallery`
--

INSERT INTO `homestay_unit_gallery` (`id`, `homestay_id`, `unit_type`, `unit_number`, `url`, `created_at`, `updated_at`) VALUES
('001', 'H01', '1', '1', '1709048137_33da4cd2457d45d6753f.jpg', '2024-02-27 02:36:04', '2024-02-27 02:36:04'),
('002', 'H01', '1', '1', '1709048136_f4828cd6163e17399e0a.jpg', '2024-02-27 02:36:04', '2024-02-27 02:36:04'),
('003', 'H01', '1', '2', '1709048959_a639287ae4825fa670c1.jpg', '2024-02-27 02:49:41', '2024-02-27 02:49:41'),
('004', 'H01', '1', '2', '1709048941_7ab7c9172b40439ad887.jpg', '2024-02-27 02:49:41', '2024-02-27 02:49:41'),
('005', 'H01', '1', '3', '1709049101_4e58552968da3d2aacb4.jpg', '2024-02-27 02:51:43', '2024-02-27 02:51:43'),
('006', 'H01', '1', '3', '1709049092_c731f125bfd623c1bb31.jpg', '2024-02-27 02:51:43', '2024-02-27 02:51:43'),
('007', 'H01', '1', '4', '1709049246_2eb0c8f50bbe8ed7fe07.jpg', '2024-02-27 02:54:11', '2024-02-27 02:54:11'),
('008', 'H01', '1', '4', '1709049236_3d72adadc95e451e0aa5.jpg', '2024-02-27 02:54:11', '2024-02-27 02:54:11'),
('009', 'H01', '1', '5', '1709049379_a0ab403704768fe12008.jpg', '2024-02-27 02:56:21', '2024-02-27 02:56:21'),
('010', 'H01', '1', '6', '1709049526_05e84963f460200fb9ed.jpg', '2024-02-27 02:58:49', '2024-02-27 02:58:49'),
('011', 'H01', '1', '6', '1709049517_7cf01fd8a1b057ec0d67.jpg', '2024-02-27 02:58:49', '2024-02-27 02:58:49'),
('012', 'H01', '1', '7', '1709049658_2dd9b63de577f65f2be7.jpg', '2024-02-27 03:01:02', '2024-02-27 03:01:02'),
('013', 'H01', '1', '7', '1709049650_9763ebc12c88a6d0a6be.jpg', '2024-02-27 03:01:02', '2024-02-27 03:01:02'),
('014', 'H01', '1', '8', '1709087762_8c322c07fbb8715a6c16.jpg', '2024-02-27 13:36:05', '2024-02-27 13:36:05'),
('015', 'H01', '1', '9', '1709087866_d45d26763fc16c4b5221.jpg', '2024-02-27 13:37:49', '2024-02-27 13:37:49'),
('016', 'H01', '1', '9', '1709087857_eb25ebd9258f1a26e023.jpg', '2024-02-27 13:37:49', '2024-02-27 13:37:49'),
('017', 'H01', '1', '10', '1709087947_b581c478dd5447dcc977.jpg', '2024-02-27 13:39:10', '2024-02-27 13:39:10'),
('018', 'H01', '1', '10', '1709087935_58eaa6d4557ca3b2efd7.jpg', '2024-02-27 13:39:10', '2024-02-27 13:39:10'),
('019', 'H01', '1', '11', '1709088128_3cce2f9c10e18c639b46.jpg', '2024-02-27 13:42:10', '2024-02-27 13:42:10'),
('020', 'H01', '1', '11', '1709088121_060e6b763bb9c2103c78.jpg', '2024-02-27 13:42:10', '2024-02-27 13:42:10'),
('021', 'H01', '1', '12', '1709088215_2e2f53467cca2fa7913f.jpg', '2024-02-27 13:43:37', '2024-02-27 13:43:37'),
('022', 'H01', '1', '12', '1709088210_e929bf3e5f0a9de6002f.jpg', '2024-02-27 13:43:37', '2024-02-27 13:43:37'),
('023', 'H01', '1', '13', '1709088285_18320006cf92743d41a5.jpg', '2024-02-27 13:44:48', '2024-02-27 13:44:48'),
('024', 'H01', '1', '14', '1709090887_7bcaf37569300e0ea0d3.jpg', '2024-02-27 14:28:13', '2024-02-27 14:28:13'),
('025', 'H01', '1', '14', '1709090818_eb933525341cffa99209.jpg', '2024-02-27 14:28:13', '2024-02-27 14:28:13'),
('026', 'H01', '1', '14', '1709090807_7f4892280beb29e29565.jpg', '2024-02-27 14:28:13', '2024-02-27 14:28:13'),
('027', 'H01', '1', '14', '1709090806_e32135f2176fd80b698a.jpg', '2024-02-27 14:28:13', '2024-02-27 14:28:13'),
('028', 'H01', '1', '14', '1709090808_ac04f57d00c9b6512a8e.jpg', '2024-02-27 14:28:13', '2024-02-27 14:28:13'),
('029', 'H02', '1', '1', '1709114288_fbcd38b91d0eaa988aaf.jpg', '2024-02-27 20:58:10', '2024-02-27 20:58:10'),
('030', 'H02', '1', '3', '1709114466_53ec48de09dcce5be4c9.jpg', '2024-02-27 21:01:09', '2024-02-27 21:01:09'),
('031', 'H02', '1', '4', '1709114525_68d14ad42431ebf669dd.jpg', '2024-02-27 21:02:08', '2024-02-27 21:02:08'),
('032', 'H02', '1', '5', '1709114569_c7c42f2f1b61d3cf5506.jpg', '2024-02-27 21:02:52', '2024-02-27 21:02:52'),
('033', 'H02', '1', '5', '1709114569_d516b2cba42f8ccd5b81.jpg', '2024-02-27 21:02:52', '2024-02-27 21:02:52'),
('034', 'H02', '1', '2', '1709114525_68d14ad42431ebf669dd.jpg', NULL, NULL),
('035', 'H02', '1', '6', '1709115093_c8f85854a59c47400402.jpg', '2024-02-27 21:11:35', '2024-02-27 21:11:35'),
('036', 'H02', '1', '7', '1709115149_d0b5039619b5aedce3b2.jpg', '2024-02-27 21:12:31', '2024-02-27 21:12:31'),
('037', 'H02', '1', '8', '1709115208_635d071e0621807372b0.jpg', '2024-02-27 21:13:30', '2024-02-27 21:13:30'),
('038', 'H02', '1', '9', '1709115268_fa9e6da631963f15a510.jpg', '2024-02-27 21:14:30', '2024-02-27 21:14:30');

-- --------------------------------------------------------

--
-- Table structure for table `homestay_unit_type`
--

CREATE TABLE `homestay_unit_type` (
  `id` varchar(1) NOT NULL,
  `name` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `homestay_unit_type`
--

INSERT INTO `homestay_unit_type` (`id`, `name`) VALUES
('1', 'Room'),
('2', 'Villa'),
('3', 'Hall');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` bigint UNSIGNED NOT NULL,
  `version` varchar(255) NOT NULL,
  `class` varchar(255) NOT NULL,
  `group` varchar(255) NOT NULL,
  `namespace` varchar(255) NOT NULL,
  `time` int NOT NULL,
  `batch` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `version`, `class`, `group`, `namespace`, `time`, `batch`) VALUES
(1, '2017-11-20-223112', 'Myth\\Auth\\Database\\Migrations\\CreateAuthTables', 'default', 'Myth\\Auth', 1698551483, 1),
(2, '2022-06-19-055207', 'App\\Database\\Migrations\\RumahGadang', 'default', 'App', 1698551483, 1),
(3, '2022-06-19-064224', 'App\\Database\\Migrations\\GalleryRumahGadang', 'default', 'App', 1698551483, 1),
(4, '2022-06-19-064314', 'App\\Database\\Migrations\\FacilityRumahGadang', 'default', 'App', 1698551483, 1),
(5, '2022-06-19-064319', 'App\\Database\\Migrations\\DetailFacilityRumahGadang', 'default', 'App', 1698551483, 1),
(6, '2022-06-19-064330', 'App\\Database\\Migrations\\Recommendation', 'default', 'App', 1698551483, 1),
(7, '2022-06-19-083121', 'App\\Database\\Migrations\\CulinaryPlace', 'default', 'App', 1698551483, 1),
(8, '2022-06-19-083221', 'App\\Database\\Migrations\\GalleryCulinaryPlace', 'default', 'App', 1698551483, 1),
(9, '2022-06-19-085845', 'App\\Database\\Migrations\\WorshipPlace', 'default', 'App', 1698551483, 1),
(10, '2022-06-19-085946', 'App\\Database\\Migrations\\GalleryWorshipPlace', 'default', 'App', 1698551483, 1),
(11, '2022-06-19-095014', 'App\\Database\\Migrations\\SouvenirPlace', 'default', 'App', 1698551483, 1),
(12, '2022-06-19-095107', 'App\\Database\\Migrations\\GallerySouvenirPlace', 'default', 'App', 1698551483, 1),
(13, '2022-06-19-100610', 'App\\Database\\Migrations\\Event', 'default', 'App', 1698551484, 1),
(14, '2022-06-19-100615', 'App\\Database\\Migrations\\CategoryEvent', 'default', 'App', 1698551484, 1),
(15, '2022-06-19-100620', 'App\\Database\\Migrations\\GalleryEvent', 'default', 'App', 1698551484, 1),
(16, '2022-06-19-101652', 'App\\Database\\Migrations\\Account', 'default', 'App', 1698551484, 1),
(17, '2022-06-19-102032', 'App\\Database\\Migrations\\Role', 'default', 'App', 1698551484, 1),
(18, '2022-06-19-102318', 'App\\Database\\Migrations\\VisitHistory', 'default', 'App', 1698551484, 1),
(19, '2022-06-19-102724', 'App\\Database\\Migrations\\Review', 'default', 'App', 1698551484, 1),
(20, '2022-06-19-103254', 'App\\Database\\Migrations\\Village', 'default', 'App', 1698551484, 1),
(21, '2023-10-20-082233', 'App\\Database\\Migrations\\Homestay', 'default', 'App', 1698551484, 1),
(22, '2023-10-21-091801', 'App\\Database\\Migrations\\HomestayFacility', 'default', 'App', 1698551484, 1),
(23, '2023-10-21-092038', 'App\\Database\\Migrations\\HomestayFacilityDetail', 'default', 'App', 1698551484, 1),
(24, '2023-10-21-162317', 'App\\Database\\Migrations\\HomestayGallery', 'default', 'App', 1698551484, 1),
(25, '2023-10-23-115736', 'App\\Database\\Migrations\\AttractionGallery', 'default', 'App', 1698551484, 1),
(26, '2023-10-23-115747', 'App\\Database\\Migrations\\AttractionFacility', 'default', 'App', 1698551484, 1),
(27, '2023-10-23-115757', 'App\\Database\\Migrations\\Attraction', 'default', 'App', 1698551484, 1),
(28, '2023-10-23-115805', 'App\\Database\\Migrations\\AttractionFacilityDetail', 'default', 'App', 1698551484, 1),
(29, '2023-10-23-122242', 'App\\Database\\Migrations\\ServiceProvider', 'default', 'App', 1698551484, 1),
(30, '2023-10-23-122247', 'App\\Database\\Migrations\\ServiceProviderGallery', 'default', 'App', 1698551484, 1),
(31, '2023-10-23-131657', 'App\\Database\\Migrations\\Service', 'default', 'App', 1698551484, 1),
(32, '2023-10-23-150249', 'App\\Database\\Migrations\\AttractionTicketPrice', 'default', 'App', 1698551485, 1),
(33, '2023-10-24-005102', 'App\\Database\\Migrations\\SouvenirPlaceGallery', 'default', 'App', 1698551485, 1),
(34, '2023-10-24-005130', 'App\\Database\\Migrations\\SouvenirProduct', 'default', 'App', 1698551485, 1),
(35, '2023-10-24-005139', 'App\\Database\\Migrations\\SouvenirProductDetail', 'default', 'App', 1698551485, 1),
(36, '2023-10-24-012740', 'App\\Database\\Migrations\\CulinaryPlaceGallery', 'default', 'App', 1698551485, 1),
(37, '2023-10-24-012757', 'App\\Database\\Migrations\\CulinaryProduct', 'default', 'App', 1698551485, 1),
(38, '2023-10-24-012810', 'App\\Database\\Migrations\\CulinaryProductDetail', 'default', 'App', 1698551485, 1),
(39, '2023-10-24-013452', 'App\\Database\\Migrations\\WorshipPlaceGallery', 'default', 'App', 1698551485, 1),
(40, '2023-10-24-013508', 'App\\Database\\Migrations\\WorshipPlaceCategory', 'default', 'App', 1698551485, 1);

-- --------------------------------------------------------

--
-- Table structure for table `package`
--

CREATE TABLE `package` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `package_id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `min_capacity` int DEFAULT NULL,
  `brochure_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `price` int DEFAULT NULL,
  `is_custom` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `package`
--

INSERT INTO `package` (`homestay_id`, `package_id`, `name`, `min_capacity`, `brochure_url`, `description`, `price`, `is_custom`, `created_at`, `updated_at`) VALUES
('H01', 'P001', 'Explore Lembah Harau', 5, '1709092962_e08836f6f13adffb5d1d.jpg', 'Paket ini menawarkan perjalanan ke objek-objek wisata populer di lembah harau', 250000, '0', '2024-02-27 14:45:03', '2024-02-27 14:45:03'),
('H01', 'P002', 'Explore Geopark Lembah Harau', 5, '1709107084_e539c652fa40cac62347.jpg', 'Menjelajahi semua objek yang berkaitan dengan geopark lembah harau', 100000, '0', '2024-02-27 18:23:54', '2024-02-27 18:23:54'),
('H01', 'P003', 'Custom by user1 at 2024-06-14 15:59', 0, NULL, NULL, 0, '1', '2024-06-14 08:59:45', '2024-06-14 08:59:45'),
('H01', 'P004', 'Explore Lembah Harau extend by user1 at 2024-06-14 15:59', 5, NULL, NULL, 250000, '1', '2024-06-14 08:59:59', '2024-06-14 08:59:59'),
('H01', 'P005', 'Custom by user1 at 2024-07-13 22:43', 0, NULL, NULL, 0, '1', '2024-07-13 15:43:54', '2024-07-13 15:43:54'),
('H01', 'P006', 'Custom by user1 at 2024-07-13 23:25', 0, NULL, NULL, 0, '1', '2024-07-13 16:25:23', '2024-07-13 16:25:23'),
('H01', 'P007', 'Custom by user1 at 2024-07-13 23:28', 0, NULL, NULL, 0, '1', '2024-07-13 16:28:12', '2024-07-13 16:28:12');

-- --------------------------------------------------------

--
-- Table structure for table `package_day`
--

CREATE TABLE `package_day` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `package_id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `day` char(1) NOT NULL,
  `description` text,
  `is_base_for_extend` varchar(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `package_day`
--

INSERT INTO `package_day` (`homestay_id`, `package_id`, `day`, `description`, `is_base_for_extend`) VALUES
('H01', 'P001', '1', 'Menikmati keindahan alam lembah harau', '0'),
('H01', 'P001', '2', 'Menikmati keindahan alam dan budaya', '0'),
('H01', 'P002', '1', 'Melihat tabing batu lembah harau', '0'),
('H01', 'P004', '1', 'Menikmati keindahan alam lembah harau', '1'),
('H01', 'P004', '2', 'Menikmati keindahan alam dan budaya', '1');

-- --------------------------------------------------------

--
-- Table structure for table `package_detail`
--

CREATE TABLE `package_detail` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `package_id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `day` char(1) NOT NULL,
  `activity` char(1) NOT NULL,
  `activity_type` char(2) NOT NULL,
  `id_object` varchar(5) NOT NULL,
  `description` text NOT NULL,
  `is_base_for_extend` varchar(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `package_detail`
--

INSERT INTO `package_detail` (`homestay_id`, `package_id`, `day`, `activity`, `activity_type`, `id_object`, `description`, `is_base_for_extend`) VALUES
('H01', 'P001', '1', '1', 'A', 'A5', 'Melihat keindahan air tejun aka barayun', '0'),
('H01', 'P001', '1', '2', 'A', 'A7', 'Melihat keidahaan tebing batu khas lembah harau', '0'),
('H01', 'P001', '1', '3', 'A', 'A9', 'Bermain air dan berenang di waterpark', '0'),
('H01', 'P001', '2', '1', 'A', 'A4', 'Melihat keindahan air terjun', '0'),
('H01', 'P001', '2', '2', 'A', 'A6', 'Belajar  budaya dan melihat bangunan khas budaya minang, eropa, jepang, dan korea', '0'),
('H01', 'P001', '2', '3', 'S', 'S2', 'Membeli oleh-oleh', '0'),
('H01', 'P002', '1', '1', 'A', 'A5', 'Melihat air terjun aka barayun dan bermain air ', '0'),
('H01', 'P002', '1', '2', 'A', 'A7', 'melihat keindahan tebing batu lembah harau ', '0'),
('H01', 'P002', '1', '3', 'A', 'A4', 'Melihat air terjun dan tanaman-tanaman endemik lembah harau', '0'),
('H01', 'P004', '1', '1', 'A', 'A5', 'Melihat keindahan air tejun aka barayun', '1'),
('H01', 'P004', '1', '2', 'A', 'A7', 'Melihat keidahaan tebing batu khas lembah harau', '1'),
('H01', 'P004', '1', '3', 'A', 'A9', 'Bermain air dan berenang di waterpark', '1'),
('H01', 'P004', '1', '4', 'S', 'S3', '', '0'),
('H01', 'P004', '2', '1', 'A', 'A4', 'Melihat keindahan air terjun', '1'),
('H01', 'P004', '2', '2', 'A', 'A6', 'Belajar  budaya dan melihat bangunan khas budaya minang, eropa, jepang, dan korea', '1'),
('H01', 'P004', '2', '3', 'S', 'S2', 'Membeli oleh-oleh', '1');

-- --------------------------------------------------------

--
-- Table structure for table `package_service`
--

CREATE TABLE `package_service` (
  `id` varchar(2) NOT NULL,
  `name` varchar(25) NOT NULL,
  `price` int NOT NULL,
  `category` varchar(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `package_service`
--

INSERT INTO `package_service` (`id`, `name`, `price`, `category`) VALUES
('1', 'Guide', 100000, '0'),
('2', 'Welcome Drink', 10000, '1'),
('3', 'Documentation', 10000, '1'),
('4', 'Snack', 10000, '1'),
('5', 'Transportation Mini MPV', 300000, '0'),
('6', 'Sound System', 200000, '0');

-- --------------------------------------------------------

--
-- Table structure for table `package_service_detail`
--

CREATE TABLE `package_service_detail` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `package_id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `package_service_id` varchar(2) NOT NULL,
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `is_base_for_extend` varchar(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `package_service_detail`
--

INSERT INTO `package_service_detail` (`homestay_id`, `package_id`, `package_service_id`, `status`, `is_base_for_extend`) VALUES
('H01', 'P001', '1', '1', '0'),
('H01', 'P001', '3', '0', '0'),
('H01', 'P001', '4', '1', '0'),
('H01', 'P002', '1', '1', '0'),
('H01', 'P002', '3', '0', '0'),
('H01', 'P004', '1', '1', '1'),
('H01', 'P004', '4', '1', '1');

-- --------------------------------------------------------

--
-- Table structure for table `province`
--

CREATE TABLE `province` (
  `id` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `geom` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `province`
--

INSERT INTO `province` (`id`, `name`, `geom`) VALUES
('P01', 'Aceh', 'P01.geojson'),
('P02', 'Sumatera Utara', 'P02.geojson'),
('P03', 'Sumatera Barat', 'P03.geojson'),
('P04', 'Riau', 'P04.geojson'),
('P05', 'Jambi', 'P05.geojson'),
('P06', 'Sumatera Selatan', 'P06.geojson'),
('P07', 'Bengkulu', 'P07.geojson'),
('P08', 'Lampung', 'P08.geojson'),
('P09', 'Kepulauan Riau', 'P10.geojson'),
('P10', 'Bangka Belitung', 'P09.geojson');

-- --------------------------------------------------------

--
-- Table structure for table `recommendation`
--

CREATE TABLE `recommendation` (
  `id` varchar(1) NOT NULL,
  `name` varchar(30) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `recommendation`
--

INSERT INTO `recommendation` (`id`, `name`, `created_at`, `updated_at`) VALUES
('1', 'Highly Recommended', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('2', 'Recommended', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('3', 'Less Recommended', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('4', 'Not Recommended', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('5', 'Maintenance', '2023-10-28 15:51:29', '2023-10-28 15:51:29');

-- --------------------------------------------------------

--
-- Table structure for table `reservation`
--

CREATE TABLE `reservation` (
  `id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `customer_id` int UNSIGNED NOT NULL,
  `request_date` datetime NOT NULL,
  `token` varchar(70) NOT NULL,
  `check_in` datetime NOT NULL,
  `total_people` int DEFAULT NULL,
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `package_id` varchar(4) DEFAULT NULL,
  `package_order` int NOT NULL,
  `review` text,
  `rating` int DEFAULT NULL,
  `payment_system` varchar(20) NOT NULL,
  `total_price` int DEFAULT NULL,
  `cust_package_price_confirmed_at` timestamp NULL DEFAULT NULL,
  `deposit` int DEFAULT NULL,
  `status` int DEFAULT NULL,
  `reservation_finish_at` timestamp NULL DEFAULT NULL,
  `is_rejected` varchar(1) DEFAULT NULL,
  `confirmed_at` timestamp NULL DEFAULT NULL,
  `feedback` text,
  `deposit_at` timestamp NULL DEFAULT NULL,
  `deposit_proof` text,
  `is_deposit_proof_correct` varchar(1) DEFAULT NULL,
  `deposit_confirmed_at` timestamp NULL DEFAULT NULL,
  `canceled_at` timestamp NULL DEFAULT NULL,
  `cancelation_reason` varchar(1) DEFAULT NULL,
  `is_refund` char(1) DEFAULT NULL,
  `refund_paid_at` timestamp NULL DEFAULT NULL,
  `refund_proof` text,
  `is_refund_proof_correct` varchar(1) DEFAULT NULL,
  `refund_paid_confirmed_at` timestamp NULL DEFAULT NULL,
  `full_paid_at` timestamp NULL DEFAULT NULL,
  `full_paid_proof` text,
  `is_full_paid_proof_correct` varchar(1) DEFAULT NULL,
  `full_paid_confirmed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reservation`
--

INSERT INTO `reservation` (`id`, `customer_id`, `request_date`, `token`, `check_in`, `total_people`, `homestay_id`, `package_id`, `package_order`, `review`, `rating`, `payment_system`, `total_price`, `cust_package_price_confirmed_at`, `deposit`, `status`, `reservation_finish_at`, `is_rejected`, `confirmed_at`, `feedback`, `deposit_at`, `deposit_proof`, `is_deposit_proof_correct`, `deposit_confirmed_at`, `canceled_at`, `cancelation_reason`, `is_refund`, `refund_paid_at`, `refund_proof`, `is_refund_proof_correct`, `refund_paid_confirmed_at`, `full_paid_at`, `full_paid_proof`, `is_full_paid_proof_correct`, `full_paid_confirmed_at`) VALUES
('R001', 28, '2024-09-28 21:18:13', 'c467a0cb-9a25-4302-802b-836013cff281', '2024-10-01 14:00:00', 2, 'H15', NULL, 0, NULL, NULL, 'partial', 300000, NULL, 150000, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-09-29 04:07:00', '1', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('R002', 28, '2024-09-29 11:03:01', 'b117bb61-283e-43e5-b2da-ed0ae061f00a', '2024-10-03 14:00:00', 1, 'H15', NULL, 0, NULL, NULL, 'partial', 150000, NULL, 75000, 500, NULL, '0', '2024-09-29 04:04:29', '', NULL, NULL, NULL, NULL, '2024-09-29 04:15:00', '1', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
('R054', 28, '2024-09-30 18:59:02', 'ae6f565d-928c-4969-b0c6-ccb3a9dcd093', '2024-10-03 14:00:00', 2, 'H02', NULL, 0, NULL, NULL, 'partial', 300000, NULL, 150000, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `reservation_homestay_additional_amenities_detail`
--

CREATE TABLE `reservation_homestay_additional_amenities_detail` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `additional_amenities_id` varchar(3) NOT NULL,
  `reservation_id` varchar(4) NOT NULL,
  `day_order` int NOT NULL,
  `person_order` int NOT NULL,
  `room_order` int NOT NULL,
  `total_order` int NOT NULL,
  `total_price` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reservation_homestay_unit_detail`
--

CREATE TABLE `reservation_homestay_unit_detail` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `date` date NOT NULL,
  `reservation_id` varchar(4) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reservation_homestay_unit_detail`
--

INSERT INTO `reservation_homestay_unit_detail` (`homestay_id`, `date`, `reservation_id`) VALUES
('H02', '2024-10-03', 'R054'),
('H02', '2024-10-04', 'R054');

-- --------------------------------------------------------

--
-- Table structure for table `reservation_homestay_unit_detail_backup`
--

CREATE TABLE `reservation_homestay_unit_detail_backup` (
  `homestay_id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `reservation_id` varchar(4) NOT NULL,
  `date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `reservation_homestay_unit_detail_backup`
--

INSERT INTO `reservation_homestay_unit_detail_backup` (`homestay_id`, `reservation_id`, `date`) VALUES
('H15', 'R001', '2024-10-01'),
('H15', 'R001', '2024-10-02'),
('H15', 'R002', '2024-10-03');

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` varchar(6) NOT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `status`, `created_at`, `updated_at`) VALUES
('ADMN', 'Admin', '2023-10-28 15:51:28', '2023-10-28 15:51:28'),
('OWNR', 'Owner', '2023-10-28 15:51:28', '2023-10-28 15:51:28'),
('USR', 'User', '2023-10-28 15:51:28', '2023-10-28 15:51:28');

-- --------------------------------------------------------

--
-- Table structure for table `service`
--

CREATE TABLE `service` (
  `id` varchar(2) NOT NULL,
  `service_provider_id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `price` int UNSIGNED NOT NULL,
  `unit_price` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `service`
--

INSERT INTO `service` (`id`, `service_provider_id`, `name`, `price`, `unit_price`, `created_at`, `updated_at`) VALUES
('01', 'V1', 'Sewa Sepeda', 15000, 'jam', '2023-12-02 18:48:31', '2023-12-02 18:48:31'),
('02', 'V2', 'Sewa Kuda', 10000, 'orang', '2023-12-02 18:52:28', '2023-12-02 18:52:28'),
('03', 'V3', 'Sewa Tenda 200cm x 200cm', 40000, 'hari', '2023-12-02 18:59:28', '2023-12-02 19:01:28'),
('04', 'V3', 'Sewa Tenda 300cm x 400cm', 60000, 'hari', '2023-12-02 19:00:08', '2023-12-02 19:01:16'),
('05', 'V3', 'Sewa Lahan Camping 5m x 5m', 25000, 'hari', '2023-12-02 19:01:04', '2023-12-02 19:01:04');

-- --------------------------------------------------------

--
-- Table structure for table `service_provider`
--

CREATE TABLE `service_provider` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `address` varchar(100) NOT NULL,
  `employee_name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `description` text,
  `open` time DEFAULT NULL,
  `close` time DEFAULT NULL,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `service_provider`
--

INSERT INTO `service_provider` (`id`, `name`, `address`, `employee_name`, `phone`, `description`, `open`, `close`, `geom`, `lat`, `lng`, `created_at`, `updated_at`) VALUES
('V1', 'Sewa Sepeda KTH Aka Barayun', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, NULL, NULL, '09:00:00', '17:00:00', 0xe610000001030000000100000005000000b5134df8912a594079dd338736a8b9bfb413c58e922a594065c0f9e679aab9bfb41375c1912a5940afaeb7060cadb9bfb513f523912a5940d7ebf60696aab9bfb5134df8912a594079dd338736a8b9bf, '-0.10025986', '100.66515192', '2023-12-02 18:45:51', '2023-12-02 18:45:51'),
('V2', 'Bintang Stable Sewa Kuda', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', NULL, NULL, NULL, '10:00:00', '17:00:00', 0xe610000001030000000100000009000000c42f1dfba42a59404e36d21ba4f3bcbfc32ffd54a72a59408efa611ae4febcbfc32fdd19a82a5940749eb21a6efcbcbfc32fdd54a92a5940dff7081bcbf9bcbfc22f7d00a92a5940b2007c1b47f6bcbfc32f7defaa2a5940880eec9bd9f2bcbfc42f5df2a92a5940c3b9ce1ce8ebbcbfc32f1d36a62a5940b1162e1cd4f0bcbfc42f1dfba42a59404e36d21ba4f3bcbf, '-0.11311949', '100.66650136', '2023-12-02 18:51:39', '2023-12-02 18:51:39'),
('V3', 'Camping Ground Sarasah Bunta', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'Ujang', '082383456008', NULL, '00:00:00', '23:59:00', 0xe610000001030000000100000005000000ef5b8355562b5940171ae3c16601bcbff05b437a532b594079bf7fc0000dbcbfee5b8336572b594047a1c4be6a1bbcbfef5bc3e4592b5940af2b6ac0b40dbcbfef5b8355562b5940171ae3c16601bcbf, '-0.10959487', '100.67716587', '2023-12-02 18:55:32', '2023-12-02 18:55:32');

-- --------------------------------------------------------

--
-- Table structure for table `service_provider_gallery`
--

CREATE TABLE `service_provider_gallery` (
  `id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `service_provider_id` varchar(2) NOT NULL,
  `url` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `service_provider_gallery`
--

INSERT INTO `service_provider_gallery` (`id`, `service_provider_id`, `url`, `created_at`, `updated_at`) VALUES
('001', 'V1', 'V1-1.jpg', '2023-12-02 18:45:51', '2023-12-02 18:45:51'),
('002', 'V2', 'V2-1.jpg', '2023-12-02 18:51:39', '2023-12-02 18:51:39'),
('003', 'V2', 'V2-2.jpg', '2023-12-02 18:51:39', '2023-12-02 18:51:39'),
('004', 'V2', 'V2-3.jpg', '2023-12-02 18:51:39', '2023-12-02 18:51:39'),
('005', 'V2', 'V2-4.jpg', '2023-12-02 18:51:39', '2023-12-02 18:51:39'),
('006', 'V3', 'V3-1.jpg', '2023-12-02 18:55:32', '2023-12-02 18:55:32'),
('007', 'V3', 'V3-2.jpg', '2023-12-02 18:55:32', '2023-12-02 18:55:32');

-- --------------------------------------------------------

--
-- Table structure for table `souvenir_place`
--

CREATE TABLE `souvenir_place` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `address` varchar(100) DEFAULT NULL,
  `employee_name` varchar(25) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `phone` varchar(13) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci DEFAULT NULL,
  `open` time DEFAULT NULL,
  `close` time DEFAULT NULL,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `souvenir_place`
--

INSERT INTO `souvenir_place` (`id`, `name`, `address`, `employee_name`, `phone`, `open`, `close`, `geom`, `lat`, `lng`, `description`, `created_at`, `updated_at`) VALUES
('S1', 'Arben Rotan', 'Tarantang village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'Wida', '082344125645', '10:00:00', '18:00:00', 0x0000000001060000000100000001030000000100000005000000337cc6e3cc435940b5314d44d4b4f7bf6df799e0ce4359404c16915b88b4f7bf56580266d043594011f5ec4011b5f7bfef20a9b9ce435940f98ef13e66b5f7bf337cc6e3cc435940b5314d44d4b4f7bf, '-1.48166631', '101.05942690', 'Selamat datang di Wida Gallery 99, destinasi yang memukau untuk menemukan cinderamata istimewa, yang terletak di dekat Sarasah Bunta! Wida Gallery 99 merupakan surga bagi para pencinta souvenir, menawarkan pengalaman berbelanja yang tak terlupakan di tengah-tengah keindahan lokal yang khas.', '2023-12-01 21:13:53', '2023-12-01 23:15:15'),
('S2', 'Amanah Minimarket', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'Iwan', '082267348821', '10:00:00', '18:00:00', 0xe610000001030000000100000006000000fa7e921d732a5940edfd04e0c8febcbffa7e0215752a59402e0a0a80a1febcbffa7e1223752a594030bc775f1703bdbffb7ed228732a59407f346c5f7103bdbffa7e921d732a5940edfd04e0c8febcbffa7e921d732a5940edfd04e0c8febcbf, '-0.11329707', '100.66333778', 'Selamat datang di Harau Collection & Souvenir, destinasi yang memukau untuk menemukan cinderamata istimewa, yang terletak di Lembah Harau. Harau Collection & Souvenir merupakan surga bagi para pencinta souvenir, menawarkan pengalaman berbelanja yang tak terlupakan di tengah-tengah keindahan lokal yang khas.', '2023-12-01 23:44:52', '2023-12-01 23:45:32'),
('S3', 'NaZaKe MART', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'Andi', '082211213349', '10:00:00', '18:00:00', 0xe610000001030000000100000006000000df514b7e4b2b5940b3e53046e1e0bbbfdd51b3524b2b594083f9ae252ae5bbbfdd5173554c2b5940c44d94250be6bbbfdd51f36b4c2b594095961926a6e1bbbfdf51b3ac4b2b5940dd902b460ee1bbbfdf514b7e4b2b5940b3e53046e1e0bbbf, '-0.10893954', '100.67650588', 'Harau Cell & Fashion bukan hanya sekadar toko, melainkan pusat inspirasi yang memadukan kecantikan budaya dan fesyen terkini. Dengan atmosfer yang ramah dan penuh semangat, setiap pengunjung diundang untuk menjelajahi koleksi souvenir yang dipilih dengan cermat dan penuh cinta.', '2023-12-02 00:16:18', '2023-12-02 00:17:47'),
('S4', 'Mini Market Seribu Rumah Gadang', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 'Wan', '081287723412', '09:00:00', '18:00:00', 0xe61000000103000000010000000500000038c2b2224d2b5940e301fbf550e7bbbf37c2f2684e2b59407c50d0f5b8e8bbbf37c2f20e4e2b5940757455f5c3ecbbbf38c272ea4c2b5940d83990f5d4eabbbf38c2b2224d2b5940e301fbf550e7bbbf, '-0.10903993', '100.67661517', 'Sarasah Bunta Garden bagaikan oase yang memelihara tanaman-tanaman endemik yang tumbuh subur di kawasan ini. Setiap sudut taman dipenuhi dengan keindahan alami dan aroma harum dari berbagai jenis tanaman yang khas. Dari flora yang langka hingga tanaman hias yang menawan, setiap pot dan wadah dipilih dengan hati untuk memamerkan keunikan dan keindahan masing-masing.', '2023-12-02 00:44:34', '2023-12-02 00:44:34');

-- --------------------------------------------------------

--
-- Table structure for table `souvenir_place_gallery`
--

CREATE TABLE `souvenir_place_gallery` (
  `id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `souvenir_place_id` varchar(2) NOT NULL,
  `url` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `souvenir_place_gallery`
--

INSERT INTO `souvenir_place_gallery` (`id`, `souvenir_place_id`, `url`, `created_at`, `updated_at`) VALUES
('001', 'S1', 'S1-1.jpg', '2023-12-01 23:15:16', '2023-12-01 23:15:16'),
('002', 'S1', 'S1-2.jpg', '2023-12-01 23:15:16', '2023-12-01 23:15:16'),
('003', 'S2', 'S2-1.jpg', '2023-12-01 23:45:32', '2023-12-01 23:45:32'),
('004', 'S2', 'S2-2.jpg', '2023-12-01 23:45:32', '2023-12-01 23:45:32'),
('005', 'S2', 'S2-3.jpg', '2023-12-01 23:45:32', '2023-12-01 23:45:32'),
('006', 'S3', 'S3-1.jpg', '2023-12-02 00:17:47', '2023-12-02 00:17:47'),
('007', 'S3', 'S3-2.jpg', '2023-12-02 00:17:47', '2023-12-02 00:17:47'),
('008', 'S4', 'S4-1.jpg', '2023-12-02 00:44:34', '2023-12-02 00:44:34'),
('009', 'S4', 'S4-2.jpg', '2023-12-02 00:44:34', '2023-12-02 00:44:34'),
('010', 'S4', 'S4-3.jpg', '2023-12-02 00:44:34', '2023-12-02 00:44:34');

-- --------------------------------------------------------

--
-- Table structure for table `souvenir_product`
--

CREATE TABLE `souvenir_product` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `souvenir_product`
--

INSERT INTO `souvenir_product` (`id`, `name`, `created_at`, `updated_at`) VALUES
('02', 'Baju Piyama Wisata', '2023-11-07 01:19:46', '2023-12-01 23:25:14'),
('03', 'Gantungan Kunci', '2023-11-07 01:22:31', '2023-12-01 23:25:41'),
('04', 'Miniatur Rumah Gadang', '2023-11-07 19:03:04', '2023-12-01 23:25:57'),
('05', 'Baju Kaos Wisata', '2023-11-07 23:45:41', '2023-12-01 23:26:13'),
('06', 'Tas Rajutan', '2023-12-01 23:26:28', '2023-12-01 23:26:28'),
('07', 'Gelang Tangan', '2023-12-01 23:26:40', '2023-12-01 23:26:40'),
('08', 'Pakis Monyet', '2023-12-01 23:27:00', '2023-12-01 23:27:00'),
('09', 'Topi Pantai', '2023-12-02 00:28:44', '2023-12-02 00:28:44'),
('10', 'Kacamata Sunglasses', '2023-12-02 00:37:44', '2023-12-02 00:37:44');

-- --------------------------------------------------------

--
-- Table structure for table `souvenir_product_detail`
--

CREATE TABLE `souvenir_product_detail` (
  `souvenir_place_id` varchar(2) NOT NULL,
  `souvenir_product_id` varchar(2) NOT NULL,
  `price` int UNSIGNED NOT NULL,
  `image_url` text,
  `description` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `souvenir_product_detail`
--

INSERT INTO `souvenir_product_detail` (`souvenir_place_id`, `souvenir_product_id`, `price`, `image_url`, `description`, `created_at`, `updated_at`) VALUES
('S1', '03', 2000, 'S1P-1.jpg', NULL, '2023-12-01 23:38:30', '2023-12-01 23:38:30'),
('S1', '05', 30000, 'S1P-2.jpg', 'Setiap baju kaos ini adalah potongan fesyen yang menceritakan cerita destinasi yang memikat. Dibuat dengan perhatian terhadap detail, kaos ini menjadi pilihan sempurna untuk mereka yang ingin merayakan dan mengenang setiap perjalanan mereka. Desainnya yang cerdas dan nyaman memastikan bahwa Anda tidak hanya terlihat modis, tetapi juga merasa nyaman sepanjang hari.', '2023-12-01 23:37:01', '2023-12-01 23:37:01'),
('S1', '06', 35000, 'S1P-3.jpg', 'Tas rajutan ini bukan sekadar aksesori, melainkan cerminan seni dan dedikasi pengrajinnya. Terbuat dari serat alami yang lembut dan tahan lama, setiap tas menjadi sebuah karya seni yang menggabungkan keanggunan fungsionalitas dengan daya tarik estetika.', '2023-12-01 23:29:17', '2023-12-01 23:29:17'),
('S1', '07', 4000, 'S1P-4.jpg', 'Gelang ini adalah perwujudan sempurna dari seni kerajinan tangan yang menggabungkan kehalusan dan keindahan. Dibuat dengan hati-hati oleh tangan ahli pengrajin, gelang ini bukan hanya sebuah aksesori, melainkan simbol dari keterampilan tinggi dan dedikasi terhadap seni.', '2023-12-01 23:34:31', '2023-12-01 23:39:09'),
('S2', '02', 35000, 'S2P-1.jpg', 'Setiap baju piyama ini adalah penggabungan harmonis antara kenyamanan dan inspirasi perjalanan. Terbuat dari bahan lembut yang memeluk tubuh dengan lembut, setiap sentuhan kain seperti memeluk kehangatan kasih sayang. Desainnya yang cerdas dan ergonomis memastikan tidur Anda menjadi pengalaman yang mewah, seolah-olah Anda berada dalam perjalanan indah di malam hari.', '2023-12-01 23:47:41', '2023-12-01 23:47:41'),
('S2', '03', 2000, 'S2P-2.jpg', NULL, '2023-12-01 23:49:25', '2023-12-01 23:49:25'),
('S2', '04', 120000, 'S2P-3.jpg', 'Setiap miniatur rumah gadang adalah pameran keahlian tinggi pengrajin yang mengabadikan kecantikan dan keunikannya. Dengan cermat dan teliti, setiap goresan menggambarkan keindahan arsitektur khas, dari atap bergonjong hingga hiasan-hiasan artistik yang menghiasi dindingnya. Setiap detail mengandung pesan sejarah dan nilai-nilai kultural yang diwariskan dari generasi ke generasi.', '2023-12-01 23:50:55', '2023-12-01 23:50:55'),
('S3', '02', 35000, 'S3P-1.jpg', NULL, '2023-12-02 00:26:19', '2023-12-02 00:26:19'),
('S3', '05', 30000, 'S3P-2.jpg', NULL, '2023-12-02 00:26:57', '2023-12-02 00:26:57'),
('S3', '09', 40000, 'S3P-3.jpg', NULL, '2023-12-02 00:30:59', '2023-12-02 00:30:59'),
('S3', '10', 35000, 'S3P-4.jpg', NULL, '2023-12-02 00:38:27', '2023-12-02 00:38:27'),
('S4', '08', 25000, 'S4P-1.jpg', NULL, '2023-12-02 00:46:48', '2023-12-02 00:46:48');

-- --------------------------------------------------------

--
-- Table structure for table `subdistrict`
--

CREATE TABLE `subdistrict` (
  `id` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(25) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `geom` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subdistrict`
--

INSERT INTO `subdistrict` (`id`, `name`, `geom`) VALUES
('S01', 'Koto Parik Gadang Diateh', 'S01.geojson'),
('S02', 'Pauah Duo', 'S02.geojson'),
('S03', 'Sangir', 'S03.geojson'),
('S04', 'Sangir Balai Janggo', 'S04.geojson'),
('S06', 'Sangir Jujuan', 'S06.geojson'),
('S07', 'Sungai Pagu', 'S07.geojson'),
('S08', 'Sangir Batang Hari', 'S08.geojson');

-- --------------------------------------------------------

--
-- Table structure for table `tourist_area`
--

CREATE TABLE `tourist_area` (
  `id` varchar(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `name` varchar(30) NOT NULL,
  `address` text NOT NULL,
  `open` time NOT NULL,
  `close` time NOT NULL,
  `ticket_price` int NOT NULL,
  `contact_person` varchar(13) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `video_url` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) DEFAULT NULL,
  `lng` decimal(11,8) DEFAULT NULL,
  `facebook` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `instagram` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `youtube` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `tiktok` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tourist_area`
--

INSERT INTO `tourist_area` (`id`, `name`, `address`, `open`, `close`, `ticket_price`, `contact_person`, `description`, `video_url`, `geom`, `lat`, `lng`, `facebook`, `instagram`, `youtube`, `tiktok`) VALUES
('1', 'Lembah Harau', 'Lembah Harau Street, Tarantang village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province, Indonesia, 25156', '08:00:00', '05:00:00', 5000, '081261499095', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis ex lectus, malesuada ut feugiat id, scelerisque ac dui. Phasellus egestas posuere vestibulum. Proin ac elementum erat. Nunc gravida sollicitudin gravida. Sed quis diam non nisl imperdiet porttitor. Vivamus molestie arcu non mauris finibus gravida non eu erat. In eget enim a nisi dapibus elementum vitae id leo. Nunc sit amet neque non lacus molestie varius. Cras gravida ornare nisl, sed imperdiet augue efficitur id. Sed ac felis blandit, blandit nisl ac, mollis nisl. Nam nibh dolor, laoreet vel justo sed, aliquet maximus massa. Lorem ipsum dolor sit amet, consectetur adipiscing elit.', NULL, 0x0000000001030000000100000026000000847f57bfea435940fe70490d21aaf7bf2489793bfc4359408d3b052fe1abf7bf304216c30944594090e668dee4adf7bf2491d72b0744594053f8c491a2b1f7bf5a3db8b7f043594060b910c214b4f7bf9caa93bbf24359409ac5ea4af7b7f7bffa89a8ce0f44594080d094d01fc4f7bfad771b9c1b4459400475a63955cdf7bf4d90a898f34359401e2f9fe4ded3f7bf25f37626de435940e350b15842d3f7bf34982855d0435940d6d68f95bfd1f7bf0a424975c4435940a8b306d8d3cdf7bfa2b953bbaf435940a626682596c7f7bfd6a857619d435940525646a684c5f7bf6c67b439924359400878c1ce82c4f7bf922feff48a4359402bd1d035dbc2f7bf60302f6e874359403dcdb7fa3ac0f7bf0c16444b88435940f8614267aabef7bf0069342c8b4359400e465642a6bdf7bf28fe07ae95435940c7c0097d46bbf7bfd69ccaf88c43594012d670c294b6f7bf0ceb3a02a543594085662dc988b2f7bf693cabf0ae435940b689a8d436b5f7bfa887bd2ab943594000f9253b66b3f7bff41036a4c0435940016106b1d3b2f7bfb07b034ac5435940ffa4f87905b2f7bfe06272fbc943594001a3723e35b1f7bf40d40c62cd43594002a2623e4eb0f7bf8806a7adcd435940029aad2e3ab0f7bf84da4d95d443594001fa1d761eaef7bf5486d8d0d5435940027f72facbadf7bf70ac50e6d74359400191f28640adf7bfc4993f76dc43594001708c390facf7bfd8b4e7d9dc43594000a06fd3ebabf7bf0c7bdd99de43594000fe79b24cabf7bf34b9819de3435940fed0881db6aaf7bf241772f8e643594000dc085b51aaf7bf847f57bfea435940fe70490d21aaf7bf, '-1.48127543', '101.06008013', NULL, NULL, NULL, NULL),
('L1', 'Lembah Harau', 'Lembah Harau Street, Tarantang village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province, Indonesia, 25156', '08:00:00', '17:00:00', 5000, '081261499095', 'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Duis ex lectus, malesuada ut feugiat id, scelerisque ac dui. Phasellus egestas posuere vestibulum. Proin ac elementum erat. Nunc gravida sollicitudin gravida. Sed quis diam non nisl imperdiet porttitor. Vivamus molestie arcu non mauris finibus gravida non eu erat. In eget enim a nisi dapibus elementum vitae id leo. Nunc sit amet neque non lacus molestie varius. Cras gravida ornare nisl, sed imperdiet augue efficitur id. Sed ac felis blandit, blandit nisl ac, mollis nisl. Nam nibh dolor, laoreet vel justo sed, aliquet maximus massa. Lorem ipsum dolor sit amet, consectetur adipiscing elit.', NULL, 0x0000000001030000000100000026000000847f57bfea435940fe70490d21aaf7bf2489793bfc4359408d3b052fe1abf7bf304216c30944594090e668dee4adf7bf2491d72b0744594053f8c491a2b1f7bf5a3db8b7f043594060b910c214b4f7bf9caa93bbf24359409ac5ea4af7b7f7bffa89a8ce0f44594080d094d01fc4f7bfad771b9c1b4459400475a63955cdf7bf4d90a898f34359401e2f9fe4ded3f7bf25f37626de435940e350b15842d3f7bf34982855d0435940d6d68f95bfd1f7bf0a424975c4435940a8b306d8d3cdf7bfa2b953bbaf435940a626682596c7f7bfd6a857619d435940525646a684c5f7bf6c67b439924359400878c1ce82c4f7bf922feff48a4359402bd1d035dbc2f7bf60302f6e874359403dcdb7fa3ac0f7bf0c16444b88435940f8614267aabef7bf0069342c8b4359400e465642a6bdf7bf28fe07ae95435940c7c0097d46bbf7bfd69ccaf88c43594012d670c294b6f7bf0ceb3a02a543594085662dc988b2f7bf693cabf0ae435940b689a8d436b5f7bfa887bd2ab943594000f9253b66b3f7bff41036a4c0435940016106b1d3b2f7bfb07b034ac5435940ffa4f87905b2f7bfe06272fbc943594001a3723e35b1f7bf40d40c62cd43594002a2623e4eb0f7bf8806a7adcd435940029aad2e3ab0f7bf84da4d95d443594001fa1d761eaef7bf5486d8d0d5435940027f72facbadf7bf70ac50e6d74359400191f28640adf7bfc4993f76dc43594001708c390facf7bfd8b4e7d9dc43594000a06fd3ebabf7bf0c7bdd99de43594000fe79b24cabf7bf34b9819de3435940fed0881db6aaf7bf241772f8e643594000dc085b51aaf7bf847f57bfea435940fe70490d21aaf7bf, '-1.48127543', '101.06008013', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `tourist_area_gallery`
--

CREATE TABLE `tourist_area_gallery` (
  `id` varchar(2) NOT NULL,
  `tourist_area_id` varchar(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `url` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `tourist_area_gallery`
--

INSERT INTO `tourist_area_gallery` (`id`, `tourist_area_id`, `url`) VALUES
('1', '1', 'L01.jpg'),
('2', '1', 'L02.jpg'),
('3', '1', 'L03.png'),
('4', '1', 'L04.jpg'),
('5', '1', 'L05.JPG');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `email` varchar(50) NOT NULL,
  `username` varchar(30) DEFAULT NULL,
  `first_name` varchar(30) DEFAULT NULL,
  `last_name` varchar(30) DEFAULT NULL,
  `address` varchar(100) DEFAULT NULL,
  `phone` varchar(13) DEFAULT NULL,
  `avatar` varchar(100) DEFAULT 'default.jpg',
  `password_hash` varchar(255) NOT NULL,
  `reset_hash` varchar(255) DEFAULT NULL,
  `reset_at` datetime DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL,
  `activate_hash` varchar(255) DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `status_message` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `force_pass_reset` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `username`, `first_name`, `last_name`, `address`, `phone`, `avatar`, `password_hash`, `reset_hash`, `reset_at`, `reset_expires`, `activate_hash`, `status`, `status_message`, `active`, `force_pass_reset`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'accuser1@email.com', 'accuser1', 'User 1', 'Account', 'Desa Wisata Kampuang Minang Nagari Sumpu', '0895602070033', 'default.jpg', '$2y$10$W2TphwPWSmS9S/XIIWOU7eiCg7SxapyAuGRwXZ/7oPmSngs8vZJuO', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-10-28 22:51:28', '2023-10-28 22:51:28', NULL),
(2, 'accuser2@email.com', 'accuser2', 'User 2', 'Account', 'Desa Wisata Kampuang Minang Nagari Sumpu', '0895602070033', 'default.jpg', '$2y$10$PyeB88Z/oU0ZpS7EqejH5unNVhWqwXGmRk0f5f1TeRgXdZ37s.g6e', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-10-28 22:51:28', '2023-10-28 22:51:28', NULL),
(3, 'accuser3@email.com', 'accuser3', 'User 3', 'Account', 'Desa Wisata Kampuang Minang Nagari Sumpu', '0895602070033', 'default.jpg', '$2y$10$7YbcXjv8uL2bsYbdX1EJPucZr7v.F1lDXOmNiHalcUVo2.BeA0oY6', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-10-28 22:51:29', '2023-10-28 22:51:29', NULL),
(4, 'accuser4@email.com', 'accuser4', 'User 4', 'Account', 'Desa Wisata Kampuang Minang Nagari Sumpu', '0895602070033', 'default.jpg', '$2y$10$2AmltcPtgE0h0FyHBvzjB.96QAvoZ1JPgTc5qmpzt5NOYRo//TNZW', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-10-28 22:51:29', '2023-10-28 22:51:29', NULL),
(7, 'accadmin1@email.com', 'admin', 'Zuherman', 'Account', 'Desa Wisata Kampuang Minang Nagari Sumpu', '0895602070033', 'default.jpg', '$2y$10$z3AkY7LHCVf.nHChGzfbku5lZJ2VspjvoeXSt2bksLC6o23/YlcTu', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-10-28 22:51:29', '2023-10-28 22:51:29', NULL),
(9, 'homestayharausyafiq@gmail.com', 'owner2', 'Andi', NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$z3AkY7LHCVf.nHChGzfbku5lZJ2VspjvoeXSt2bksLC6o23/YlcTu', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-12-08 10:27:24', '2023-12-08 10:27:24', NULL),
(10, 'ari@gmail.com', 'arie', NULL, NULL, NULL, '0895602070033', 'default.jpg', '$2y$10$I76ASpG4aFnFakR212BTm.MkremdoUllq7dJkJRa1aDK2OC.4IPpa', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-12-14 01:20:26', '2023-12-14 01:20:26', NULL),
(11, 'daffa@gmail.com', 'daffa', 'Daffa', 'Muyassar', 'Bukittinggi', '0895602070033', 'default.jpg', '$2y$10$6dlvr8vNqXtFACvXFTAhx.g4DQXUt9ED9zuIkljB3jTHuRgzyqiMO', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2023-12-14 20:28:36', '2023-12-14 20:28:36', NULL),
(13, 'aurahomesta@gmail.com', 'owner1', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$z3AkY7LHCVf.nHChGzfbku5lZJ2VspjvoeXSt2bksLC6o23/YlcTu', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 19:27:21', '2024-02-26 19:27:21', NULL),
(14, 'meliyahomestay@gmail.com', 'owner3', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$LeHmdAe2g.22UfdwkHquLeZl1nK7.AtIu2HuYgtpBLWoW02lfQ6zi', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 22:54:14', '2024-02-26 22:54:14', NULL),
(15, 'abyanhomestay@gmail.com', 'owner4', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$DHia3.HzTpmHJANPOJM4ReyM7EJ8pyWbhOcZqOh8RDcR.AvPV/rb6', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 22:59:42', '2024-02-26 22:59:42', NULL),
(16, 'homestaybilza@gmail.com', 'owner5', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$5sod.IT34FbcaKDwIRgD9.NB.6sjciZcb5clPjW0uXlYAP99No5wK', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:08:20', '2024-02-26 23:08:20', NULL),
(17, 'homestayibu@gmail.com', 'owner6', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$Sm3bMZsbox0B7PCXekXiw.WMMf7KusogYbD1T7oh0NkgHvQuNilwm', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:14:20', '2024-02-26 23:14:20', NULL),
(18, 'dangaupitossa@gmail.com', 'owner7', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$oaMkGwJ6P2dtvfNacFm2tOWkAKBVYED1nj/C3cLyfCq85M0y5HMRC', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:28:12', '2024-02-26 23:28:12', NULL),
(19, 'ostonhomestay@gmail.com', 'owner8', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$Av7FOrEUF5/M33bIJiQwIueHlpae.2WgIKquWCqf9OQZMijp4bjhW', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:37:28', '2024-02-26 23:37:28', NULL),
(20, 'megahomestay@gmail.com', 'owner9', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$hLY4EbUhD29vSBcTu7Q3P.FL9mWl..QzYgaXy/6hsh6nY/nFMCkJS', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:44:25', '2024-02-26 23:44:25', NULL),
(21, 'dangauabahhomestay@gmail.com', 'owner10', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$AJA4Um/doSqcEvhi1FJGaeRIYt9noTCycT6OMdg9rmYpILkUhmqWW', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:47:49', '2024-02-26 23:47:49', NULL),
(22, 'limpatohomesaty@gmail.com', 'owner11', NULL, NULL, 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', '0895602070033', 'default.jpg', '$2y$10$388h3htWTvMWy19Yk4uhY.2wto/Y.Fx5ASRHkuwWJ3k4JG1o.FuNC', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-02-26 23:56:58', '2024-02-26 23:56:58', NULL),
(23, 'ayaris2110@gmail.com', 'owner12', NULL, NULL, NULL, '082287296509', 'default.jpg', '$2y$10$z3AkY7LHCVf.nHChGzfbku5lZJ2VspjvoeXSt2bksLC6o23/YlcTu', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-06-09 22:26:48', '2024-06-09 22:26:48', NULL),
(24, 'aventureman.idris2110@gmail.com', 'owner13', NULL, NULL, NULL, NULL, 'default.jpg', '$2y$10$FhOqgqQNjVopLOVa3YKhSekmuA6h1UlvkrzwzgvGfoZy05kTpRfgy', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-08-04 09:39:48', '2024-08-04 09:39:48', NULL),
(25, 'owner14@gmail.com', 'owner14', NULL, NULL, NULL, NULL, 'default.jpg', '$2y$10$FhOqgqQNjVopLOVa3YKhSekmuA6h1UlvkrzwzgvGfoZy05kTpRfgy', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-08-04 09:39:48', '2024-08-04 09:39:48', NULL),
(26, 'owner15@gmail.com', 'owner15', NULL, NULL, NULL, NULL, 'default.jpg', '$2y$10$FhOqgqQNjVopLOVa3YKhSekmuA6h1UlvkrzwzgvGfoZy05kTpRfgy', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-08-04 09:39:48', '2024-08-04 09:39:48', NULL),
(27, 'no-owner@gmail.com', 'non-owner', NULL, NULL, NULL, NULL, 'default.jpg', '', NULL, NULL, NULL, NULL, NULL, NULL, 0, 0, NULL, NULL, NULL),
(28, 'hallo@gmail.com', 'user1', NULL, NULL, NULL, NULL, 'default.jpg', '$2y$10$mPDQQGE4cIifOJcbTAcRaemOq0CfWJHmtP3ddgyF0pcdEq/qaiODK', NULL, NULL, NULL, NULL, NULL, NULL, 1, 0, '2024-09-28 09:04:55', '2024-09-28 09:04:55', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_bank_account`
--

CREATE TABLE `user_bank_account` (
  `id` varchar(3) NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `bank_name` varchar(50) NOT NULL,
  `bank_code` varchar(3) DEFAULT NULL,
  `account_number` varchar(25) NOT NULL,
  `account_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_bank_account`
--

INSERT INTO `user_bank_account` (`id`, `user_id`, `bank_name`, `bank_code`, `account_number`, `account_name`) VALUES
('001', 9, 'Bank Central Asia (BCA)', '014', '3214467122', 'Andi'),
('002', 11, 'Bank BRI', '323', '231334122', 'Daffa'),
('003', 23, 'Jago', '212', '985759473937', 'muhammad idris'),
('004', 23, '12', '212', '985759473937', 'muhammad idris'),
('005', 23, 'BNI', '212', '985759473937', 'muhammad idris'),
('006', 28, 'BNI', '212', '985759473937', 'muhammad idris'),
('007', 28, 'BNI', '212', '985759473937', 'muhammad idris');

-- --------------------------------------------------------

--
-- Table structure for table `village`
--

CREATE TABLE `village` (
  `id` varchar(3) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `name` varchar(50) NOT NULL,
  `district` varchar(30) DEFAULT NULL,
  `geom` geometry DEFAULT NULL,
  `geom_file` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `village`
--

INSERT INTO `village` (`id`, `name`, `district`, `geom`, `geom_file`, `created_at`, `updated_at`) VALUES
('1', 'Koto Baru', '', 0x0000000001030000000100000050000000fcffffff46435940ffffff1f7fd3f7bf040000c042435940020000c0c3cdf7bf000000c050435940ffffff9fbcc6f7bf08000060754359400200002085c2f7bf000000a079435940feffff5fa7c1f7bf08000080ad4359400200008046b7f7bf00000060bb43594002feff5faeb2f7bf00000060be43594002ffff1fa7b1f7bf08000080cc43594000ffff9f6fadf7bf00000080f943594000ffff9fb4a5f7bf000000a03144594002ffff7fad9ef7bf040000a07d44594000ffff9f8a95f7bffcffff1fdd44594002ffff7f838ef7bf000000004845594000000060c886f7bffcffff3fa545594001ffffff287ef7bf04000040c9455940feffffdfd57af7bf080000c066465940feffff3fdc67f7bf080000e0bd465940feffff3fb257f7bf040000005047594002000000a449f7bf00000000e547594002ffff9f493cf7bffcffffff3e48594000ffff1fa32ff7bf040000e0f2485940fefeff9fb023f7bf000000e087495940fefeff9ff51bf7bf040000e0ef495940feffff5fee14f7bf08000060a94a5940feffff5f330df7bf04000020604b594002000020e006f7bffcffff9fa34b5940feffffbf39faf6bf080000e0e14b5940fffeff9fedf0f6bf000000a00b4c5940010000e0ece0f6bf04000020414c5940fffdffbfe4d6f6bf000000e0434c594002ffff1f62d6f6bf000000c0814c594002ffff7fded2f6bf040000c0ca4c5940feffff1fa7cef6bf080000a0f74c59400100000002d0f6bf040000c0b44c5940fffeff7f27dbf6bf080000a0614c594000feff1fbef7f6bf040000e0184c59400200008057faf6bf08000040234c594002ffff1f5607f7bf000000a01a4c594000000060010af7bf00000000d04b594002ffff5f5321f7bf000000a0914b594000000060b738f7bf00000020344b594001ffffff4d55f7bffcffff5feb4a5940010000407f67f7bffcffffbfdb4a5940000000606d6af7bf04000020984a5940feffff3f1777f7bf080000c05a4a5940feffff9f938bf7bf04000040574a594000ffff1f578bf7bf040000c0e649594000feff1f3482f7bffcffff1f87495940000000401179f7bf000000201149594001ffffbf8d75f7bf000000a0bf48594002ffff5fa270f7bf080000807648594002feffff7173f7bffcffff9f38485940020000200a72f7bf04000060f2475940fefdff3f5671f7bf04000000bd475940fefeff9ff576f7bf04000000b4475940000000a0b976f7bf0800000083475940000000a0fe82f7bf040000a020475940feffffbf058af7bf080000a0ba465940ffffff5f9094f7bffcffff5f6d465940020000201b9ff7bf080000404a465940020000a067abf7bf04000060f2455940ffffffdf8db1f7bffcffff1fa545594000ffff3fd3b6f7bf040000c05e455940000000209cbff7bffcffff7f1845594002ffffff45c9f7bf00000040cb445940feffff5f73d6f7bf080000008544594002ffffdfbfe2f7bf000000204244594002ffffffe5e8f7bf000000204244594001ffffdfa7eaf7bf000000c02244594002ffff9fc9f0f7bf040000a01044594000feff3f30e3f7bf04000060f743594002feff1f29dcf7bf08000020cd43594001000000dddcf7bf04000040bc435940020000a0f1d7f7bf04000020a043594001ffffdf89d6f7bf0400002084435940020000a0f1d7f7bffcffffdf78435940020000a0f1d7f7bf0000004073435940fefdffbf3dd7f7bffcffffdf594359400200004006d3f7bffcffffff46435940ffffff1f7fd3f7bf, 'V14.geojson', '2023-10-28 15:51:29', '2023-10-28 15:51:29'),
('10', 'Sako Selatan Pasia Talang', NULL, NULL, 'V10.geojson', NULL, NULL),
('11', 'Sako Utara Pasia Talang', NULL, NULL, 'V11.geojson', NULL, NULL),
('13', 'Pasir Talang', NULL, NULL, 'V13.geojson', NULL, NULL),
('2', 'Bomas', 'Kabupaten Lima Puluh Kota', NULL, 'V01.geojson', NULL, NULL),
('3', 'Pasar Muaro Labuah', 'Kabupaten Lima Puluh Kota', NULL, 'V03.geojson', NULL, NULL),
('5', 'Pasir Talang Barat', NULL, NULL, 'V05.geojson', NULL, NULL),
('6', 'Pasir Talang Selatan', NULL, NULL, 'V06.geojson', NULL, NULL),
('7', 'Pasir Talang Timur', NULL, NULL, 'V07.geojson', NULL, NULL),
('8', 'Pulakek Koto Baru', NULL, NULL, 'V08.geojson', NULL, NULL),
('9', 'Sako Pasia Talang', NULL, NULL, 'V09.geojson', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `worship_place`
--

CREATE TABLE `worship_place` (
  `id` varchar(2) NOT NULL,
  `name` varchar(50) NOT NULL,
  `worship_place_category` varchar(2) NOT NULL,
  `address` varchar(100) DEFAULT NULL,
  `capacity` int DEFAULT NULL,
  `geom` geometry DEFAULT NULL,
  `lat` decimal(10,8) NOT NULL,
  `lng` decimal(11,8) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `worship_place`
--

INSERT INTO `worship_place` (`id`, `name`, `worship_place_category`, `address`, `capacity`, `geom`, `lat`, `lng`, `description`, `created_at`, `updated_at`) VALUES
('W1', 'Masjid Raya Nurul Huda Lubuk Jaya', '01', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 100, 0x00000000010600000001000000010300000001000000050000001aee7ac3b1435940a8a53c9c66c2f7bfa79978c2b04359406745c80831c3f7bf7ae4dcdcb343594051cbd64371c3f7bf152bdaeab4435940b4894bd7a6c2f7bf1aee7ac3b1435940a8a53c9c66c2f7bf, '-1.48508798', '101.05781024', 'Masjid Raya Al-Muttaqin adalah sebuah tempat ibadah Islam yang menakjubkan dan penuh makna, terletak di tengah Nagari Tarantang. Dibangun dengan arsitektur yang megah dan indah, masjid ini menjadi ikon keagamaan di Nagari Tarantang.', '2023-12-02 17:11:28', '2023-12-02 17:11:28'),
('W2', 'Musholla Darul Falah ', '02', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 50, 0x00000000010600000001000000010300000001000000050000008876b671c6435940e5aeaa0370ccf7bf91ac70afc8435940bb0585cfa7ccf7bf1f586eaec743594095f53e163bcdf7bf3f8b1b6ec5435940093a7cf003cdf7bf8876b671c6435940e5aeaa0370ccf7bf, '-1.48754083', '101.05902235', NULL, '2023-12-02 17:16:46', '2023-12-02 17:17:48'),
('W3', 'Masjid Nurul Hikmah Bariang Rao rao', '01', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 100, 0x0000000001060000000100000001030000000100000005000000b5c21f44fa435940e726286c36c8f7bf34298e44fd435940e430f21d8ac8f7bfca93d990fe4359405a90fddbd1c7f7bf7696d28dfb435940364a1a6176c7f7bfb5c21f44fa435940e726286c36c8f7bf, '-1.48633486', '101.06229672', 'Masjid Raya Al-Muttaqin adalah sebuah tempat ibadah Islam yang menakjubkan dan penuh makna, terletak di tengah Nagari Tarantang. Dibangun dengan arsitektur yang megah dan indah, masjid ini menjadi ikon keagamaan di Nagari Tarantang.', '2023-12-02 17:11:28', '2023-12-02 17:11:28'),
('W4', 'Masjid Koto Baru', '01', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 100, 0x000000000106000000010000000103000000010000000900000066a47b79cf4359405d6afc8f50b2f7bf2a7f188dd3435940f8324980a7b2f7bf87f723ecd243594001959ffc1ab3f7bf7fda7a97d3435940e286b9c522b3f7bfdc64ad15d3435940dfc1929a7db3f7bf909d6050d243594089cb05b679b3f7bf4283f5d8d143594095e99575cbb3f7bf810d9e96cd4359403706890e61b3f7bf66a47b79cf4359405d6afc8f50b2f7bf, '-1.48127455', '101.05964594', 'Masjid Raya Al-Muttaqin adalah sebuah tempat ibadah Islam yang menakjubkan dan penuh makna, terletak di tengah Nagari Tarantang. Dibangun dengan arsitektur yang megah dan indah, masjid ini menjadi ikon keagamaan di Nagari Tarantang.', '2023-12-02 17:11:28', '2023-12-02 17:11:28'),
('W5', 'Surau Menara Lama', '02', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 50, 0x0000000001060000000100000001030000000100000005000000400bd377be435940b3a3da83ecb8f7bf25191d4bc0435940f0a7e9781eb9f7bf1b73e0e6c04359405baf60248db8f7bfe280a0f9be43594055d1c66d5eb8f7bf400bd377be435940b3a3da83ecb8f7bf, '-1.48261650', '101.05857143', NULL, '2023-12-02 17:16:46', '2023-12-02 17:17:48'),
('W6', 'Surau Wakaf Lubuk Jaya', '02', 'Tarantang Village, Harau Subdistrict, Lima Puluh Kota Regency, West Sumatra Province', 50, 0x000000000106000000010000000103000000010000000500000070b4d453a6435940b8b339e49fb9f7bf4f6f0075a84359400f81e81dc8b9f7bf2e3569eba7435940757db44154baf7bf7c249c5aa5435940dfd805082cbaf7bf70b4d453a6435940b8b339e49fb9f7bf, '-1.48286305', '101.05709305', NULL, '2023-12-02 17:16:46', '2023-12-02 17:17:48');

-- --------------------------------------------------------

--
-- Table structure for table `worship_place_category`
--

CREATE TABLE `worship_place_category` (
  `id` varchar(2) NOT NULL,
  `name` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `worship_place_category`
--

INSERT INTO `worship_place_category` (`id`, `name`, `created_at`, `updated_at`) VALUES
('01', 'Masjid', NULL, NULL),
('02', 'Mushalla', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `worship_place_gallery`
--

CREATE TABLE `worship_place_gallery` (
  `id` varchar(3) NOT NULL,
  `worship_place_id` varchar(2) NOT NULL,
  `url` text,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

--
-- Dumping data for table `worship_place_gallery`
--

INSERT INTO `worship_place_gallery` (`id`, `worship_place_id`, `url`, `created_at`, `updated_at`) VALUES
('001', 'W1', 'W1-1.jpg', '2023-12-02 17:11:28', '2023-12-02 17:11:28'),
('002', 'W2', 'W2-1.jpg', '2023-12-02 17:17:48', '2023-12-02 17:17:48');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `account`
--
ALTER TABLE `account`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`),
  ADD KEY `account_role_id_foreign` (`role_id`);

--
-- Indexes for table `attraction`
--
ALTER TABLE `attraction`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attraction_facility`
--
ALTER TABLE `attraction_facility`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attraction_facility_detail`
--
ALTER TABLE `attraction_facility_detail`
  ADD PRIMARY KEY (`attraction_id`,`attraction_facility_id`),
  ADD KEY `attraction_facility_detail_attraction_facility_id_foreign` (`attraction_facility_id`),
  ADD KEY `attraction_facility_detail_attraction_id_foreign` (`attraction_id`);

--
-- Indexes for table `attraction_gallery`
--
ALTER TABLE `attraction_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attraction_gallery_attraction_id_foreign` (`attraction_id`);

--
-- Indexes for table `attraction_ticket_price`
--
ALTER TABLE `attraction_ticket_price`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attraction_ticket_price_attraction_id_foreign` (`attraction_id`);

--
-- Indexes for table `auth_activation_attempts`
--
ALTER TABLE `auth_activation_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_groups`
--
ALTER TABLE `auth_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_groups_permissions`
--
ALTER TABLE `auth_groups_permissions`
  ADD KEY `auth_groups_permissions_permission_id_foreign` (`permission_id`),
  ADD KEY `group_id_permission_id` (`group_id`,`permission_id`);

--
-- Indexes for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD KEY `auth_groups_users_user_id_foreign` (`user_id`),
  ADD KEY `group_id_user_id` (`group_id`,`user_id`);

--
-- Indexes for table `auth_logins`
--
ALTER TABLE `auth_logins`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email` (`email`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `auth_permissions`
--
ALTER TABLE `auth_permissions`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_reset_attempts`
--
ALTER TABLE `auth_reset_attempts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auth_tokens_user_id_foreign` (`user_id`),
  ADD KEY `selector` (`selector`);

--
-- Indexes for table `auth_users_permissions`
--
ALTER TABLE `auth_users_permissions`
  ADD KEY `auth_users_permissions_permission_id_foreign` (`permission_id`),
  ADD KEY `user_id_permission_id` (`user_id`,`permission_id`);

--
-- Indexes for table `city`
--
ALTER TABLE `city`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `country`
--
ALTER TABLE `country`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `culinary_place`
--
ALTER TABLE `culinary_place`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `culinary_place_gallery`
--
ALTER TABLE `culinary_place_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `culinary_place_gallery_culinary_place_id_foreign` (`culinary_place_id`);

--
-- Indexes for table `culinary_product`
--
ALTER TABLE `culinary_product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `culinary_product_detail`
--
ALTER TABLE `culinary_product_detail`
  ADD PRIMARY KEY (`culinary_place_id`,`culinary_product_id`),
  ADD KEY `culinary_product_detail_culinary_product_id_foreign` (`culinary_product_id`),
  ADD KEY `culinary_product_detail_culinary_place_id_foreign` (`culinary_place_id`);

--
-- Indexes for table `event`
--
ALTER TABLE `event`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `event_date`
--
ALTER TABLE `event_date`
  ADD PRIMARY KEY (`event_id`,`date`),
  ADD KEY `event_date_ibfk_1` (`event_id`);

--
-- Indexes for table `event_gallery`
--
ALTER TABLE `event_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `event_gallery_ibfk_1` (`event_id`);

--
-- Indexes for table `homestay`
--
ALTER TABLE `homestay`
  ADD PRIMARY KEY (`id`),
  ADD KEY `homestay_owner_foreign` (`owner`);

--
-- Indexes for table `homestay_additional_amenities`
--
ALTER TABLE `homestay_additional_amenities`
  ADD PRIMARY KEY (`homestay_id`,`additional_amenities_id`),
  ADD KEY `homestay_additional_amenities_ibfk_1` (`homestay_id`);

--
-- Indexes for table `homestay_facility`
--
ALTER TABLE `homestay_facility`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `homestay_facility_detail`
--
ALTER TABLE `homestay_facility_detail`
  ADD PRIMARY KEY (`homestay_id`,`facility_id`),
  ADD KEY `homestay_facility_detail_facility_id_foreign` (`facility_id`),
  ADD KEY `homestay_facility_detail_homestay_id_foreign` (`homestay_id`);

--
-- Indexes for table `homestay_gallery`
--
ALTER TABLE `homestay_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `homestay_gallery_homestay_id_foreign` (`homestay_id`);

--
-- Indexes for table `homestay_unit`
--
ALTER TABLE `homestay_unit`
  ADD PRIMARY KEY (`homestay_id`,`unit_type`,`unit_number`),
  ADD KEY `homestay_unit_unit_type_foreign` (`unit_type`);

--
-- Indexes for table `homestay_unit_facility`
--
ALTER TABLE `homestay_unit_facility`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `homestay_unit_facility_detail`
--
ALTER TABLE `homestay_unit_facility_detail`
  ADD PRIMARY KEY (`homestay_id`,`unit_type`,`unit_number`,`facility_id`),
  ADD KEY `facility_id` (`facility_id`);

--
-- Indexes for table `homestay_unit_gallery`
--
ALTER TABLE `homestay_unit_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `homestay_id` (`homestay_id`,`unit_type`,`unit_number`);

--
-- Indexes for table `homestay_unit_type`
--
ALTER TABLE `homestay_unit_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package`
--
ALTER TABLE `package`
  ADD PRIMARY KEY (`homestay_id`,`package_id`),
  ADD KEY `package_ibfk_1` (`homestay_id`);

--
-- Indexes for table `package_day`
--
ALTER TABLE `package_day`
  ADD PRIMARY KEY (`homestay_id`,`package_id`,`day`),
  ADD KEY `package_day_ibfk_1` (`homestay_id`,`package_id`);

--
-- Indexes for table `package_detail`
--
ALTER TABLE `package_detail`
  ADD PRIMARY KEY (`homestay_id`,`package_id`,`day`,`activity`),
  ADD KEY `package_detail_ibfk_1` (`homestay_id`,`package_id`,`day`);

--
-- Indexes for table `package_service`
--
ALTER TABLE `package_service`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `package_service_detail`
--
ALTER TABLE `package_service_detail`
  ADD PRIMARY KEY (`homestay_id`,`package_id`,`package_service_id`),
  ADD KEY `package_service_detail_ibfk_2` (`package_service_id`),
  ADD KEY `package_service_detail_ibfk_1` (`homestay_id`,`package_id`);

--
-- Indexes for table `province`
--
ALTER TABLE `province`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `recommendation`
--
ALTER TABLE `recommendation`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `reservation`
--
ALTER TABLE `reservation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reservation_ibfk_1` (`customer_id`),
  ADD KEY `reservation_ibfk_2` (`homestay_id`,`package_id`);

--
-- Indexes for table `reservation_homestay_additional_amenities_detail`
--
ALTER TABLE `reservation_homestay_additional_amenities_detail`
  ADD PRIMARY KEY (`homestay_id`,`additional_amenities_id`,`reservation_id`),
  ADD KEY `reservation_homestay_additional_amenities_detail_ibfk_2` (`reservation_id`),
  ADD KEY `reservation_homestay_additional_amenities_detail_ibfk_1` (`homestay_id`,`additional_amenities_id`);

--
-- Indexes for table `reservation_homestay_unit_detail`
--
ALTER TABLE `reservation_homestay_unit_detail`
  ADD PRIMARY KEY (`homestay_id`,`date`) USING BTREE,
  ADD KEY `reservation_homestay_unit_detail_ibfk_2` (`reservation_id`);

--
-- Indexes for table `reservation_homestay_unit_detail_backup`
--
ALTER TABLE `reservation_homestay_unit_detail_backup`
  ADD PRIMARY KEY (`homestay_id`,`date`,`reservation_id`),
  ADD KEY `reservation_homestay_unit_detail_backup_ibfk_2` (`reservation_id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `service`
--
ALTER TABLE `service`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_service_provider_id_foreign` (`service_provider_id`);

--
-- Indexes for table `service_provider`
--
ALTER TABLE `service_provider`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_provider_gallery`
--
ALTER TABLE `service_provider_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_provider_gallery_service_provider_id_foreign` (`service_provider_id`);

--
-- Indexes for table `souvenir_place`
--
ALTER TABLE `souvenir_place`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `souvenir_place_gallery`
--
ALTER TABLE `souvenir_place_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `souvenir_place_gallery_souvenir_place_id_foreign` (`souvenir_place_id`);

--
-- Indexes for table `souvenir_product`
--
ALTER TABLE `souvenir_product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `souvenir_product_detail`
--
ALTER TABLE `souvenir_product_detail`
  ADD PRIMARY KEY (`souvenir_place_id`,`souvenir_product_id`),
  ADD KEY `souvenir_product_detail_souvenir_product_id_foreign` (`souvenir_product_id`),
  ADD KEY `souvenir_product_detail_souvenir_place_id_foreign` (`souvenir_place_id`);

--
-- Indexes for table `subdistrict`
--
ALTER TABLE `subdistrict`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tourist_area`
--
ALTER TABLE `tourist_area`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tourist_area_gallery`
--
ALTER TABLE `tourist_area_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tourist_area_id` (`tourist_area_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `user_bank_account`
--
ALTER TABLE `user_bank_account`
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `village`
--
ALTER TABLE `village`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `worship_place`
--
ALTER TABLE `worship_place`
  ADD PRIMARY KEY (`id`),
  ADD KEY `worship_place_worship_place_category_foreign` (`worship_place_category`);

--
-- Indexes for table `worship_place_category`
--
ALTER TABLE `worship_place_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `worship_place_gallery`
--
ALTER TABLE `worship_place_gallery`
  ADD PRIMARY KEY (`id`),
  ADD KEY `worship_place_gallery_worship_place_id_foreign` (`worship_place_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_activation_attempts`
--
ALTER TABLE `auth_activation_attempts`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_groups`
--
ALTER TABLE `auth_groups`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `auth_logins`
--
ALTER TABLE `auth_logins`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=435;

--
-- AUTO_INCREMENT for table `auth_permissions`
--
ALTER TABLE `auth_permissions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_reset_attempts`
--
ALTER TABLE `auth_reset_attempts`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `account`
--
ALTER TABLE `account`
  ADD CONSTRAINT `account_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `attraction_facility_detail`
--
ALTER TABLE `attraction_facility_detail`
  ADD CONSTRAINT `attraction_facility_detail_attraction_facility_id_foreign` FOREIGN KEY (`attraction_facility_id`) REFERENCES `attraction_facility` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `attraction_facility_detail_attraction_id_foreign` FOREIGN KEY (`attraction_id`) REFERENCES `attraction` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attraction_gallery`
--
ALTER TABLE `attraction_gallery`
  ADD CONSTRAINT `attraction_gallery_attraction_id_foreign` FOREIGN KEY (`attraction_id`) REFERENCES `attraction` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `attraction_ticket_price`
--
ALTER TABLE `attraction_ticket_price`
  ADD CONSTRAINT `attraction_ticket_price_attraction_id_foreign` FOREIGN KEY (`attraction_id`) REFERENCES `attraction` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `auth_groups_permissions`
--
ALTER TABLE `auth_groups_permissions`
  ADD CONSTRAINT `auth_groups_permissions_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_groups_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_groups_users`
--
ALTER TABLE `auth_groups_users`
  ADD CONSTRAINT `auth_groups_users_group_id_foreign` FOREIGN KEY (`group_id`) REFERENCES `auth_groups` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_groups_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD CONSTRAINT `auth_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `auth_users_permissions`
--
ALTER TABLE `auth_users_permissions`
  ADD CONSTRAINT `auth_users_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `auth_permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `auth_users_permissions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `culinary_place_gallery`
--
ALTER TABLE `culinary_place_gallery`
  ADD CONSTRAINT `culinary_place_gallery_culinary_place_id_foreign` FOREIGN KEY (`culinary_place_id`) REFERENCES `culinary_place` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `culinary_product_detail`
--
ALTER TABLE `culinary_product_detail`
  ADD CONSTRAINT `culinary_product_detail_culinary_place_id_foreign` FOREIGN KEY (`culinary_place_id`) REFERENCES `culinary_place` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `culinary_product_detail_culinary_product_id_foreign` FOREIGN KEY (`culinary_product_id`) REFERENCES `culinary_product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `event_date`
--
ALTER TABLE `event_date`
  ADD CONSTRAINT `event_date_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `event_gallery`
--
ALTER TABLE `event_gallery`
  ADD CONSTRAINT `event_gallery_ibfk_1` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `homestay`
--
ALTER TABLE `homestay`
  ADD CONSTRAINT `homestay_owner_foreign` FOREIGN KEY (`owner`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `homestay_additional_amenities`
--
ALTER TABLE `homestay_additional_amenities`
  ADD CONSTRAINT `homestay_additional_amenities_ibfk_1` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `homestay_facility_detail`
--
ALTER TABLE `homestay_facility_detail`
  ADD CONSTRAINT `homestay_facility_detail_facility_id_foreign` FOREIGN KEY (`facility_id`) REFERENCES `homestay_facility` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `homestay_facility_detail_homestay_id_foreign` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `homestay_gallery`
--
ALTER TABLE `homestay_gallery`
  ADD CONSTRAINT `homestay_gallery_homestay_id_foreign` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `homestay_unit`
--
ALTER TABLE `homestay_unit`
  ADD CONSTRAINT `homestay_unit_homestay_id_foreign` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `homestay_unit_facility_detail`
--
ALTER TABLE `homestay_unit_facility_detail`
  ADD CONSTRAINT `homestay_unit_facility_detail_ibfk_1` FOREIGN KEY (`homestay_id`,`unit_type`,`unit_number`) REFERENCES `homestay_unit` (`homestay_id`, `unit_type`, `unit_number`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `homestay_unit_facility_detail_ibfk_2` FOREIGN KEY (`facility_id`) REFERENCES `homestay_unit_facility` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `homestay_unit_gallery`
--
ALTER TABLE `homestay_unit_gallery`
  ADD CONSTRAINT `homestay_unit_gallery_ibfk_1` FOREIGN KEY (`homestay_id`,`unit_type`,`unit_number`) REFERENCES `homestay_unit` (`homestay_id`, `unit_type`, `unit_number`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package`
--
ALTER TABLE `package`
  ADD CONSTRAINT `package_ibfk_1` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package_day`
--
ALTER TABLE `package_day`
  ADD CONSTRAINT `package_day_ibfk_1` FOREIGN KEY (`homestay_id`,`package_id`) REFERENCES `package` (`homestay_id`, `package_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package_detail`
--
ALTER TABLE `package_detail`
  ADD CONSTRAINT `package_detail_ibfk_1` FOREIGN KEY (`homestay_id`,`package_id`,`day`) REFERENCES `package_day` (`homestay_id`, `package_id`, `day`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `package_service_detail`
--
ALTER TABLE `package_service_detail`
  ADD CONSTRAINT `package_service_detail_ibfk_1` FOREIGN KEY (`homestay_id`,`package_id`) REFERENCES `package` (`homestay_id`, `package_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `package_service_detail_ibfk_2` FOREIGN KEY (`package_service_id`) REFERENCES `package_service` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `reservation`
--
ALTER TABLE `reservation`
  ADD CONSTRAINT `reservation_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservation_ibfk_2` FOREIGN KEY (`homestay_id`,`package_id`) REFERENCES `package` (`homestay_id`, `package_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `reservation_homestay_additional_amenities_detail`
--
ALTER TABLE `reservation_homestay_additional_amenities_detail`
  ADD CONSTRAINT `reservation_homestay_additional_amenities_detail_ibfk_1` FOREIGN KEY (`homestay_id`,`additional_amenities_id`) REFERENCES `homestay_additional_amenities` (`homestay_id`, `additional_amenities_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservation_homestay_additional_amenities_detail_ibfk_2` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `reservation_homestay_unit_detail`
--
ALTER TABLE `reservation_homestay_unit_detail`
  ADD CONSTRAINT `reservation_homestay_unit_detail_ibfk_1` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservation_homestay_unit_detail_ibfk_2` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `reservation_homestay_unit_detail_backup`
--
ALTER TABLE `reservation_homestay_unit_detail_backup`
  ADD CONSTRAINT `reservation_homestay_unit_detail_backup_ibfk_1` FOREIGN KEY (`homestay_id`) REFERENCES `homestay` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `reservation_homestay_unit_detail_backup_ibfk_2` FOREIGN KEY (`reservation_id`) REFERENCES `reservation` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `service`
--
ALTER TABLE `service`
  ADD CONSTRAINT `service_service_provider_id_foreign` FOREIGN KEY (`service_provider_id`) REFERENCES `service_provider` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `service_provider_gallery`
--
ALTER TABLE `service_provider_gallery`
  ADD CONSTRAINT `service_provider_gallery_service_provider_id_foreign` FOREIGN KEY (`service_provider_id`) REFERENCES `service_provider` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `souvenir_place_gallery`
--
ALTER TABLE `souvenir_place_gallery`
  ADD CONSTRAINT `souvenir_place_gallery_souvenir_place_id_foreign` FOREIGN KEY (`souvenir_place_id`) REFERENCES `souvenir_place` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `souvenir_product_detail`
--
ALTER TABLE `souvenir_product_detail`
  ADD CONSTRAINT `souvenir_product_detail_souvenir_place_id_foreign` FOREIGN KEY (`souvenir_place_id`) REFERENCES `souvenir_place` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `souvenir_product_detail_souvenir_product_id_foreign` FOREIGN KEY (`souvenir_product_id`) REFERENCES `souvenir_product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tourist_area_gallery`
--
ALTER TABLE `tourist_area_gallery`
  ADD CONSTRAINT `tourist_area_gallery_ibfk_1` FOREIGN KEY (`tourist_area_id`) REFERENCES `tourist_area` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `user_bank_account`
--
ALTER TABLE `user_bank_account`
  ADD CONSTRAINT `user_bank_account_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `worship_place`
--
ALTER TABLE `worship_place`
  ADD CONSTRAINT `worship_place_worship_place_category_foreign` FOREIGN KEY (`worship_place_category`) REFERENCES `worship_place_category` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `worship_place_gallery`
--
ALTER TABLE `worship_place_gallery`
  ADD CONSTRAINT `worship_place_gallery_worship_place_id_foreign` FOREIGN KEY (`worship_place_id`) REFERENCES `worship_place` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
