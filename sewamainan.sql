-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 03, 2026 at 02:39 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sewamainan`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(64) NOT NULL,
  `description` text DEFAULT NULL,
  `properties` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`properties`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `description`, `properties`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 2, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 00:41:35', '2026-02-03 00:41:35'),
(2, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 03:45:13', '2026-02-03 03:45:13'),
(3, 2, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 03:45:28', '2026-02-03 03:45:28'),
(4, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 03:47:04', '2026-02-03 03:47:04'),
(5, 1, 'sewa', 'Checkout dan membuat order', '{\"order_id\":1,\"total_price\":250000}', NULL, NULL, '2026-02-03 03:47:24', '2026-02-03 03:47:24'),
(6, 1, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":1,\"amount\":\"250000\"}', NULL, NULL, '2026-02-03 03:48:07', '2026-02-03 03:48:07'),
(7, 2, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 03:50:01', '2026-02-03 03:50:01'),
(8, 2, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":1,\"order_id\":1}', NULL, NULL, '2026-02-03 03:52:13', '2026-02-03 03:52:13'),
(9, 2, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":1,\"order_id\":1}', NULL, NULL, '2026-02-03 03:52:16', '2026-02-03 03:52:16'),
(10, 2, 'payment_rejected', 'Penolakan pembayaran', '{\"payment_id\":1,\"order_id\":1}', NULL, NULL, '2026-02-03 03:58:57', '2026-02-03 03:58:57'),
(11, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 03:59:49', '2026-02-03 03:59:49'),
(12, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:00:47', '2026-02-03 04:00:47'),
(13, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:12:19', '2026-02-03 04:12:19'),
(14, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:14:59', '2026-02-03 04:14:59'),
(15, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:16:49', '2026-02-03 04:16:49'),
(16, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:25:15', '2026-02-03 04:25:15'),
(17, 1, 'sewa', 'Sewa mainan', '{\"toy_id\":1,\"toy_nama\":\"mainan balon\"}', NULL, NULL, '2026-02-03 04:25:25', '2026-02-03 04:25:25'),
(18, 1, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:29:16', '2026-02-03 04:29:16'),
(19, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:29:23', '2026-02-03 04:29:23'),
(20, 1, 'sewa', 'Sewa mainan', '{\"toy_id\":3,\"toy_nama\":\"sdas\"}', NULL, NULL, '2026-02-03 04:30:30', '2026-02-03 04:30:30'),
(21, 1, 'sewa', 'Checkout dan membuat order', '{\"order_id\":4,\"total_price\":250000}', NULL, NULL, '2026-02-03 04:37:01', '2026-02-03 04:37:01'),
(22, 1, 'sewa', 'Checkout dan membuat order', '{\"order_id\":5,\"total_price\":75000}', NULL, NULL, '2026-02-03 04:39:35', '2026-02-03 04:39:35'),
(23, 1, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":5,\"amount\":\"75000.00\"}', NULL, NULL, '2026-02-03 04:40:59', '2026-02-03 04:40:59'),
(24, 1, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":5,\"amount\":\"75000.00\"}', NULL, NULL, '2026-02-03 04:44:34', '2026-02-03 04:44:34'),
(25, 1, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:44:57', '2026-02-03 04:44:57'),
(26, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:45:06', '2026-02-03 04:45:06'),
(27, 3, 'update_order_status', 'Mengubah status order menjadi Dibayar', '{\"order_id\":5,\"new_status\":\"Dibayar\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:48:57', '2026-02-03 04:48:57'),
(28, 3, 'update_order_status', 'Mengubah status order menjadi Diproses', '{\"order_id\":5,\"new_status\":\"Diproses\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:49:01', '2026-02-03 04:49:01'),
(29, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:50:21', '2026-02-03 04:50:21'),
(30, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:50:28', '2026-02-03 04:50:28'),
(31, 1, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:51:43', '2026-02-03 04:51:43'),
(32, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:51:48', '2026-02-03 04:51:48'),
(33, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":3,\"order_id\":5}', NULL, NULL, '2026-02-03 04:52:12', '2026-02-03 04:52:12'),
(34, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":3,\"order_id\":5}', NULL, NULL, '2026-02-03 04:52:17', '2026-02-03 04:52:17'),
(35, 3, 'payment_rejected', 'Penolakan pembayaran', '{\"payment_id\":1,\"order_id\":1}', NULL, NULL, '2026-02-03 04:52:20', '2026-02-03 04:52:20'),
(36, 3, 'payment_rejected', 'Penolakan pembayaran', '{\"payment_id\":2,\"order_id\":5}', NULL, NULL, '2026-02-03 04:52:22', '2026-02-03 04:52:22'),
(37, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":2,\"order_id\":5}', NULL, NULL, '2026-02-03 04:52:23', '2026-02-03 04:52:23'),
(38, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":3,\"order_id\":5}', NULL, NULL, '2026-02-03 04:52:25', '2026-02-03 04:52:25'),
(39, 3, 'update_order_status', 'Mengubah status order menjadi Selesai', '{\"order_id\":5,\"new_status\":\"Selesai\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:53:22', '2026-02-03 04:53:22'),
(40, 3, 'return_processed', 'Memproses pengembalian mainan', '{\"transaction_id\":5,\"user_id\":1,\"toy_id\":1}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:53:38', '2026-02-03 04:53:38'),
(41, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:53:47', '2026-02-03 04:53:47'),
(42, 5, 'register', 'Registrasi berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:54:01', '2026-02-03 04:54:01'),
(43, 5, 'sewa', 'Checkout dan membuat order', '{\"order_id\":6,\"total_price\":750000}', NULL, NULL, '2026-02-03 04:54:23', '2026-02-03 04:54:23'),
(44, 5, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":6,\"amount\":\"750000.00\"}', NULL, NULL, '2026-02-03 04:54:35', '2026-02-03 04:54:35'),
(45, 5, 'sewa', 'Sewa mainan (Direct)', '{\"toy_id\":2,\"toy_nama\":\"Badak Kayang\",\"order_id\":7}', NULL, NULL, '2026-02-03 04:55:05', '2026-02-03 04:55:05'),
(46, 5, 'sewa', 'Checkout dan membuat order', '{\"order_id\":8,\"total_price\":325000}', NULL, NULL, '2026-02-03 04:57:01', '2026-02-03 04:57:01'),
(47, 5, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":7,\"amount\":\"500000.00\"}', NULL, NULL, '2026-02-03 04:57:16', '2026-02-03 04:57:16'),
(48, 5, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":8,\"amount\":\"325000.00\"}', NULL, NULL, '2026-02-03 04:57:23', '2026-02-03 04:57:23'),
(49, 5, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:57:38', '2026-02-03 04:57:38'),
(50, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 04:57:43', '2026-02-03 04:57:43'),
(51, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":6,\"order_id\":8}', NULL, NULL, '2026-02-03 04:58:03', '2026-02-03 04:58:03'),
(52, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":5,\"order_id\":7}', NULL, NULL, '2026-02-03 04:58:05', '2026-02-03 04:58:05'),
(53, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":4,\"order_id\":6}', NULL, NULL, '2026-02-03 04:58:08', '2026-02-03 04:58:08'),
(54, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":6,\"order_id\":8}', NULL, NULL, '2026-02-03 04:59:33', '2026-02-03 04:59:33'),
(55, 3, 'payment_rejected', 'Penolakan pembayaran', '{\"payment_id\":6,\"order_id\":8}', NULL, NULL, '2026-02-03 04:59:35', '2026-02-03 04:59:35'),
(56, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":6,\"order_id\":8}', NULL, NULL, '2026-02-03 04:59:36', '2026-02-03 04:59:36'),
(57, 3, 'payment_rejected', 'Penolakan pembayaran', '{\"payment_id\":6,\"order_id\":8}', NULL, NULL, '2026-02-03 04:59:37', '2026-02-03 04:59:37'),
(58, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":6,\"order_id\":8}', NULL, NULL, '2026-02-03 04:59:43', '2026-02-03 04:59:43'),
(59, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:01:44', '2026-02-03 05:01:44'),
(60, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:01:49', '2026-02-03 05:01:49'),
(61, 1, 'sewa', 'Sewa mainan (Direct)', '{\"toy_id\":2,\"toy_nama\":\"Badak Kayang\",\"order_id\":9}', NULL, NULL, '2026-02-03 05:02:19', '2026-02-03 05:02:19'),
(62, 1, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":9,\"amount\":\"500000.00\"}', NULL, NULL, '2026-02-03 05:02:26', '2026-02-03 05:02:26'),
(63, 1, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:02:28', '2026-02-03 05:02:28'),
(64, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:02:33', '2026-02-03 05:02:33'),
(65, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":7,\"order_id\":9}', NULL, NULL, '2026-02-03 05:02:43', '2026-02-03 05:02:43'),
(66, 3, 'update_order_status', 'Mengubah status order menjadi Diproses', '{\"order_id\":9,\"new_status\":\"Diproses\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:02:53', '2026-02-03 05:02:53'),
(67, 3, 'return_processed', 'Memproses pengembalian mainan', '{\"transaction_id\":13,\"user_id\":1,\"toy_id\":2}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:03:39', '2026-02-03 05:03:39'),
(68, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:23:46', '2026-02-03 05:23:46'),
(69, 2, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:23:50', '2026-02-03 05:23:50'),
(70, 2, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:36:49', '2026-02-03 05:36:49'),
(71, 1, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:36:56', '2026-02-03 05:36:56'),
(72, 1, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:38:11', '2026-02-03 05:38:11'),
(73, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36 Edg/144.0.0.0', '2026-02-03 05:40:01', '2026-02-03 05:40:01'),
(74, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:46:59', '2026-02-03 05:46:59'),
(75, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:55:08', '2026-02-03 05:55:08'),
(76, 6, 'register', 'Registrasi berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:55:42', '2026-02-03 05:55:42'),
(77, 6, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:57:21', '2026-02-03 05:57:21'),
(78, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:57:31', '2026-02-03 05:57:31'),
(79, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:59:16', '2026-02-03 05:59:16'),
(80, 6, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 05:59:25', '2026-02-03 05:59:25'),
(81, 6, 'sewa', 'Checkout dan membuat order', '{\"order_id\":10,\"total_price\":755000}', NULL, NULL, '2026-02-03 05:59:45', '2026-02-03 05:59:45'),
(82, 6, 'pembayaran', 'Mengirim pembayaran', '{\"order_id\":10,\"amount\":\"755000.00\"}', NULL, NULL, '2026-02-03 06:00:20', '2026-02-03 06:00:20'),
(83, 6, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:00:46', '2026-02-03 06:00:46'),
(84, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:00:57', '2026-02-03 06:00:57'),
(85, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":8,\"order_id\":10}', NULL, NULL, '2026-02-03 06:01:26', '2026-02-03 06:01:26'),
(86, 3, 'payment_rejected', 'Penolakan pembayaran', '{\"payment_id\":8,\"order_id\":10}', NULL, NULL, '2026-02-03 06:01:28', '2026-02-03 06:01:28'),
(87, 3, 'payment_verified', 'Verifikasi pembayaran', '{\"payment_id\":8,\"order_id\":10}', NULL, NULL, '2026-02-03 06:01:33', '2026-02-03 06:01:33'),
(88, 3, 'update_order_status', 'Mengubah status order menjadi Diproses', '{\"order_id\":10,\"new_status\":\"Diproses\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:01:46', '2026-02-03 06:01:46'),
(89, 3, 'return_processed', 'Memproses pengembalian mainan', '{\"transaction_id\":19,\"user_id\":6,\"toy_id\":4}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:02:43', '2026-02-03 06:02:43'),
(90, 3, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:05:02', '2026-02-03 06:05:02'),
(91, 6, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:05:14', '2026-02-03 06:05:14'),
(92, 6, 'logout', 'Logout berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:06:09', '2026-02-03 06:06:09'),
(93, 3, 'login', 'Login berhasil', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', '2026-02-03 06:06:30', '2026-02-03 06:06:30');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-02-02 01:03:53', '2026-02-02 01:03:53'),
(2, 5, '2026-02-03 04:54:10', '2026-02-03 04:54:10'),
(3, 6, '2026-02-03 05:56:17', '2026-02-03 05:56:17');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `toy_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rental_package_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
(1, 'Edukasi', 'edukasi', 'Kategori Edukasi', '2026-02-02 00:20:12', '2026-02-02 00:20:12'),
(2, 'Kendaraan', 'kendaraan', 'Kategori Kendaraan', '2026-02-02 00:20:12', '2026-02-02 00:20:12'),
(3, 'Boneka', 'boneka', 'Kategori Boneka', '2026-02-02 00:20:12', '2026-02-02 00:20:12'),
(4, 'Outdoor', 'outdoor', 'Kategori Outdoor', '2026-02-02 00:20:12', '2026-02-02 00:20:12'),
(5, 'Puzzle', 'puzzle', 'Kategori Puzzle', '2026-02-02 00:20:12', '2026-02-02 00:20:12'),
(6, 'Mainan', 'mainan', 'permainan kanak kanak', '2026-02-03 04:11:38', '2026-02-03 04:11:38');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(1, 'default', '{\"uuid\":\"02aacaa7-7bdf-4f28-93dd-09d9562cf4c6\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:1;s:6:\\\"status\\\";s:7:\\\"Selesai\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"ab201d96-a09d-416b-b6a1-ca970816057a\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770116600,\"delay\":null}', 0, NULL, 1770116600, 1770116600),
(2, 'default', '{\"uuid\":\"9ba56914-ccb7-4ebf-9563-2fe01d6ec300\",\"displayName\":\"App\\\\Notifications\\\\ReturnProcessedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:45:\\\"App\\\\Notifications\\\\ReturnProcessedNotification\\\":5:{s:13:\\\"transactionId\\\";i:1;s:5:\\\"toyId\\\";i:1;s:7:\\\"toyName\\\";s:12:\\\"mainan balon\\\";s:13:\\\"penaltyAmount\\\";d:0;s:2:\\\"id\\\";s:36:\\\"f498d517-f5f8-4743-b7dd-a22c9d2bef51\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770116600,\"delay\":null}', 0, NULL, 1770116600, 1770116600),
(3, 'default', '{\"uuid\":\"8a5031fc-3e21-48b4-b66f-cfab219f9c23\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:5;s:6:\\\"status\\\";s:7:\\\"Dikirim\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"0ea3dc2a-a394-4bac-9c2b-40c41df06b53\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770119417,\"delay\":null}', 0, NULL, 1770119417, 1770119417),
(4, 'default', '{\"uuid\":\"d9bf53ec-2d0b-44d2-884a-55f150a0158e\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:5;s:6:\\\"status\\\";s:12:\\\"Aktif Disewa\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"bb704b09-6d24-4657-ba82-cae092363ec6\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770119566,\"delay\":null}', 0, NULL, 1770119566, 1770119566),
(5, 'default', '{\"uuid\":\"d62db2e9-31e8-4571-b2d0-09103116e1b9\",\"displayName\":\"App\\\\Notifications\\\\ReturnProcessedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:45:\\\"App\\\\Notifications\\\\ReturnProcessedNotification\\\":5:{s:13:\\\"transactionId\\\";i:5;s:5:\\\"toyId\\\";i:1;s:7:\\\"toyName\\\";s:12:\\\"mainan balon\\\";s:13:\\\"penaltyAmount\\\";d:0;s:2:\\\"id\\\";s:36:\\\"c65cd1f8-d875-416d-9490-413edc32f4c1\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770119618,\"delay\":null}', 0, NULL, 1770119618, 1770119618),
(6, 'default', '{\"uuid\":\"97b7341e-0545-4584-9fec-d76ee250a9c4\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:5;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:8;s:6:\\\"status\\\";s:7:\\\"Dikirim\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"21276a24-6105-40ff-8568-ce200a71f524\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770120083,\"delay\":null}', 0, NULL, 1770120083, 1770120083),
(7, 'default', '{\"uuid\":\"43ff38e9-7b5c-4ae6-bc54-2efac4ddb035\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:9;s:6:\\\"status\\\";s:7:\\\"Dikirim\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"ec19f3b6-8d5d-436f-b350-a90f6e6b2e8f\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770120203,\"delay\":null}', 0, NULL, 1770120203, 1770120203),
(8, 'default', '{\"uuid\":\"4234cb17-0411-452e-893b-b1883132d905\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:9;s:6:\\\"status\\\";s:7:\\\"Selesai\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"d19ac276-1159-4b1d-a151-30f5f6fa10f6\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770120219,\"delay\":null}', 0, NULL, 1770120219, 1770120219),
(9, 'default', '{\"uuid\":\"762c689e-7d9b-4849-9374-de2043ad6730\",\"displayName\":\"App\\\\Notifications\\\\ReturnProcessedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:1;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:45:\\\"App\\\\Notifications\\\\ReturnProcessedNotification\\\":5:{s:13:\\\"transactionId\\\";i:13;s:5:\\\"toyId\\\";i:2;s:7:\\\"toyName\\\";s:12:\\\"Badak Kayang\\\";s:13:\\\"penaltyAmount\\\";d:0;s:2:\\\"id\\\";s:36:\\\"6272e614-5aa9-4c92-bbad-3f32ea5ffec2\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770120219,\"delay\":null}', 0, NULL, 1770120219, 1770120219),
(10, 'default', '{\"uuid\":\"a941bdd4-593c-4da5-8948-1d4d53b46a2e\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:10;s:6:\\\"status\\\";s:7:\\\"Dikirim\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"cf3a9b8e-9793-4652-9f69-18c21533f3ec\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770123721,\"delay\":null}', 0, NULL, 1770123721, 1770123721),
(11, 'default', '{\"uuid\":\"59068b75-88cc-435d-a2b2-a4ef7fbdb8f6\",\"displayName\":\"App\\\\Notifications\\\\OrderStatusNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:41:\\\"App\\\\Notifications\\\\OrderStatusNotification\\\":4:{s:7:\\\"orderId\\\";i:10;s:6:\\\"status\\\";s:12:\\\"Aktif Disewa\\\";s:7:\\\"message\\\";N;s:2:\\\"id\\\";s:36:\\\"b385d34a-3ac4-4e5e-9328-398229c6a2fa\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770123742,\"delay\":null}', 0, NULL, 1770123742, 1770123742),
(12, 'default', '{\"uuid\":\"79ab2f6b-12da-49ad-ae60-34ab08f54c98\",\"displayName\":\"App\\\\Notifications\\\\ReturnProcessedNotification\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\",\"command\":\"O:48:\\\"Illuminate\\\\Notifications\\\\SendQueuedNotifications\\\":3:{s:11:\\\"notifiables\\\";O:45:\\\"Illuminate\\\\Contracts\\\\Database\\\\ModelIdentifier\\\":5:{s:5:\\\"class\\\";s:15:\\\"App\\\\Models\\\\User\\\";s:2:\\\"id\\\";a:1:{i:0;i:6;}s:9:\\\"relations\\\";a:0:{}s:10:\\\"connection\\\";s:5:\\\"mysql\\\";s:15:\\\"collectionClass\\\";N;}s:12:\\\"notification\\\";O:45:\\\"App\\\\Notifications\\\\ReturnProcessedNotification\\\":5:{s:13:\\\"transactionId\\\";i:19;s:5:\\\"toyId\\\";i:4;s:7:\\\"toyName\\\";s:14:\\\"Balon Seluncur\\\";s:13:\\\"penaltyAmount\\\";d:0;s:2:\\\"id\\\";s:36:\\\"23ed5436-f12d-47d7-b42c-54e718536fc7\\\";}s:8:\\\"channels\\\";a:1:{i:0;s:8:\\\"database\\\";}}\"},\"createdAt\":1770123763,\"delay\":null}', 0, NULL, 1770123763, 1770123763);

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_permissions`
--

CREATE TABLE `menu_permissions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `menu_name` varchar(255) NOT NULL,
  `can_access` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_permissions`
--

INSERT INTO `menu_permissions` (`id`, `role`, `menu_name`, `can_access`, `created_at`, `updated_at`) VALUES
(1, 'super_admin', 'dashboard', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(2, 'super_admin', 'notifications', 1, '2026-02-03 05:28:39', '2026-02-03 06:04:56'),
(3, 'super_admin', 'users', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(4, 'super_admin', 'categories', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(5, 'super_admin', 'toys', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(6, 'super_admin', 'packages', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(7, 'super_admin', 'payments', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(8, 'super_admin', 'orders', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(9, 'super_admin', 'shipping', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(10, 'super_admin', 'transactions', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(11, 'super_admin', 'reports', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(12, 'super_admin', 'logs', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(13, 'admin', 'dashboard', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(14, 'admin', 'notifications', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(15, 'admin', 'users', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(16, 'admin', 'categories', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(17, 'admin', 'toys', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(18, 'admin', 'packages', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(19, 'admin', 'payments', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(20, 'admin', 'orders', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(21, 'admin', 'shipping', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(22, 'admin', 'transactions', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(23, 'admin', 'reports', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(24, 'admin', 'logs', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(25, 'user', 'dashboard', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(26, 'user', 'notifications', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(27, 'user', 'users', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(28, 'user', 'categories', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(29, 'user', 'toys', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(30, 'user', 'packages', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(31, 'user', 'payments', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(32, 'user', 'orders', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(33, 'user', 'shipping', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(34, 'user', 'transactions', 1, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(35, 'user', 'reports', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39'),
(36, 'user', 'logs', 0, '2026-02-03 05:28:39', '2026-02-03 05:28:39');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_02_02_070811_create_toys_table', 2),
(5, '2026_02_02_071046_create_transactions_table', 3),
(6, '2026_02_02_071445_create_categories_table', 4),
(7, '2026_02_02_071519_add_category_id_to_toys_table', 4),
(8, '2026_02_02_072044_create_rental_packages_table', 5),
(9, '2026_02_02_072051_create_package_toy_table', 5),
(10, '2026_02_02_072847_create_carts_table', 6),
(11, '2026_02_02_072854_create_cart_items_table', 6),
(12, '2026_02_02_072901_create_orders_table', 6),
(13, '2026_02_02_072908_create_order_items_table', 6),
(14, '2026_02_03_021102_add_dates_and_status_to_orders_table', 7),
(15, '2026_02_03_024001_create_payments_table', 8),
(16, '2026_02_03_025314_create_shippings_table', 9),
(17, '2026_02_03_030933_add_order_and_return_fields_to_transactions_table', 10),
(18, '2026_02_03_053538_add_order_due_condition_penalty_to_transactions_table', 11),
(19, '2026_02_03_090100_create_activity_logs_table', 11),
(20, '2026_02_03_091000_create_notifications_table', 11),
(21, '2026_02_03_105336_add_image_to_toys_table', 12),
(22, '2026_02_03_120000_update_status_enum_in_transactions_table', 13),
(23, '2026_02_03_121500_add_menunggu_verifikasi_to_transactions', 14),
(24, '2026_02_03_122815_create_menu_permissions_table', 15);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(255) NOT NULL,
  `notifiable_type` varchar(255) NOT NULL,
  `notifiable_id` bigint(20) UNSIGNED NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `type`, `notifiable_type`, `notifiable_id`, `data`, `read_at`, `created_at`, `updated_at`) VALUES
('06090984-d643-40fa-b494-97a5ddc6868f', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #8 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":6}', NULL, '2026-02-03 04:57:23', '2026-02-03 04:57:23'),
('11deef3a-5fa1-4ff9-87cd-58328604f40b', 'App\\Notifications\\PaymentSubmittedNotification', 'App\\Models\\User', 1, '{\"title\":\"Pembayaran Dikirim\",\"message\":\"Pembayaran untuk Order #9 berhasil dikirim. Menunggu verifikasi admin.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/user\\/orders\",\"order_id\":9}', NULL, '2026-02-03 05:02:26', '2026-02-03 05:02:26'),
('178527dc-594e-48b5-8472-0100da466577', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #10 telah dibuat oleh lala\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":10}', NULL, '2026-02-03 05:59:47', '2026-02-03 05:59:47'),
('1c885609-7b80-47d1-b1ef-b90aca32fb56', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #7 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":5}', NULL, '2026-02-03 04:57:16', '2026-02-03 04:57:16'),
('1f57efa1-9c81-4d82-8999-6fd0231a533b', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #9 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":7}', NULL, '2026-02-03 05:02:26', '2026-02-03 05:02:26'),
('1f8f8c16-11a5-46ac-9db2-cbad86e9d3d1', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #9 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":7}', NULL, '2026-02-03 05:02:26', '2026-02-03 05:02:26'),
('2144588b-b9cb-48b1-9508-7d7b2befb4ff', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #5 telah dibuat oleh Regular User\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":5}', NULL, '2026-02-03 04:39:35', '2026-02-03 04:39:35'),
('26029438-46bd-4e72-8f42-9022e7d14d58', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #5 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":3}', NULL, '2026-02-03 04:44:34', '2026-02-03 04:44:34'),
('2ce339bc-ce08-406e-96cd-9a50e9f51dcc', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #10 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":8}', NULL, '2026-02-03 06:00:20', '2026-02-03 06:00:20'),
('327620a9-7a7f-481a-8b01-598bfacd7016', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #7 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":5}', NULL, '2026-02-03 04:57:16', '2026-02-03 04:57:16'),
('3e28c42e-0923-46bf-b1ed-d1c5d283cd56', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #8 telah dibuat oleh tes\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":8}', NULL, '2026-02-03 04:57:01', '2026-02-03 04:57:01'),
('41c33ceb-ab45-476f-8cd9-420a62aa33f7', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #10 telah dibuat oleh lala\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":10}', NULL, '2026-02-03 05:59:47', '2026-02-03 05:59:47'),
('42d3885a-bb69-418c-8aef-fa2f5539d113', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #6 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":4}', NULL, '2026-02-03 04:54:35', '2026-02-03 04:54:35'),
('4dac75d1-9f2f-4163-8c81-c8ba580de6a6', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #4 telah dibuat oleh Regular User\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":4}', NULL, '2026-02-03 04:37:01', '2026-02-03 04:37:01'),
('4df6086f-4779-4e94-92dc-ace2b5ff0cb8', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #9 telah dibuat oleh Regular User\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":9}', NULL, '2026-02-03 05:02:19', '2026-02-03 05:02:19'),
('52286780-3c42-4217-8482-82534fb95b1f', 'App\\Notifications\\PaymentSubmittedNotification', 'App\\Models\\User', 1, '{\"title\":\"Pembayaran Dikirim\",\"message\":\"Pembayaran untuk Order #5 berhasil dikirim. Menunggu verifikasi admin.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/user\\/orders\",\"order_id\":5}', NULL, '2026-02-03 04:44:34', '2026-02-03 04:44:34'),
('5b57edf2-d8c8-4883-910f-48d7bb4942d9', 'App\\Notifications\\PaymentSubmittedNotification', 'App\\Models\\User', 6, '{\"title\":\"Pembayaran Dikirim\",\"message\":\"Pembayaran untuk Order #10 berhasil dikirim. Menunggu verifikasi admin.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/user\\/orders\",\"order_id\":10}', NULL, '2026-02-03 06:00:20', '2026-02-03 06:00:20'),
('6297c4d1-6d0c-4801-9237-dbf23edf6e3d', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #8 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":6}', NULL, '2026-02-03 04:57:23', '2026-02-03 04:57:23'),
('695f8c1f-d744-4f6d-adc7-9b0fae28d8b5', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #9 telah dibuat oleh Regular User\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":9}', NULL, '2026-02-03 05:02:19', '2026-02-03 05:02:19'),
('83502125-1a40-48a9-a366-a44070f0bff0', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #6 telah dibuat oleh tes\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":6}', NULL, '2026-02-03 04:54:23', '2026-02-03 04:54:23'),
('925f5d21-da15-4aba-8c8d-8ac01b1b7873', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #4 telah dibuat oleh Regular User\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":4}', NULL, '2026-02-03 04:37:01', '2026-02-03 04:37:01'),
('9b80c36d-4381-4e22-a6f4-5e80c3b81e60', 'App\\Notifications\\PaymentSubmittedNotification', 'App\\Models\\User', 5, '{\"title\":\"Pembayaran Dikirim\",\"message\":\"Pembayaran untuk Order #8 berhasil dikirim. Menunggu verifikasi admin.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/user\\/orders\",\"order_id\":8}', NULL, '2026-02-03 04:57:23', '2026-02-03 04:57:23'),
('a7a30f5e-18bc-4ff5-9bed-f600bc15ea89', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #5 telah dibuat oleh Regular User\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":5}', NULL, '2026-02-03 04:39:35', '2026-02-03 04:39:35'),
('bcb1fede-72cc-48ee-b8aa-2b32355ea1f0', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #8 telah dibuat oleh tes\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":8}', NULL, '2026-02-03 04:57:01', '2026-02-03 04:57:01'),
('bcc651f7-3096-45a4-8dd6-be3e1e65d2be', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #5 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":2}', NULL, '2026-02-03 04:40:59', '2026-02-03 04:40:59'),
('ce81f00d-143c-40fb-bcc6-79d759dc8797', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #6 telah dibuat oleh tes\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":6}', NULL, '2026-02-03 04:54:23', '2026-02-03 04:54:23'),
('d05e9fc2-1574-4650-aaa4-79f1144705e9', 'App\\Notifications\\PaymentSubmittedNotification', 'App\\Models\\User', 5, '{\"title\":\"Pembayaran Dikirim\",\"message\":\"Pembayaran untuk Order #6 berhasil dikirim. Menunggu verifikasi admin.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/user\\/orders\",\"order_id\":6}', NULL, '2026-02-03 04:54:35', '2026-02-03 04:54:35'),
('d67968ee-a188-4e38-b801-581bff167f82', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #5 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":3}', NULL, '2026-02-03 04:44:34', '2026-02-03 04:44:34'),
('d7e49125-8cdc-4054-8288-46ca2fc4002a', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #6 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":4}', NULL, '2026-02-03 04:54:35', '2026-02-03 04:54:35'),
('d7e848f5-5298-4ea3-8ff9-3a5b5b7f9cfc', 'App\\Notifications\\PaymentSubmittedNotification', 'App\\Models\\User', 5, '{\"title\":\"Pembayaran Dikirim\",\"message\":\"Pembayaran untuk Order #7 berhasil dikirim. Menunggu verifikasi admin.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/user\\/orders\",\"order_id\":7}', NULL, '2026-02-03 04:57:16', '2026-02-03 04:57:16'),
('ee7e8841-b0e0-49d6-848e-2535cb86589e', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 3, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #10 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":8}', NULL, '2026-02-03 06:00:20', '2026-02-03 06:00:20'),
('f758c40a-ab19-46a5-a4f7-b8266c0e5bc1', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 2, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #7 telah dibuat oleh tes\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":7}', NULL, '2026-02-03 04:55:05', '2026-02-03 04:55:05'),
('f7b08a0a-a4f2-478b-b3bf-fc3abf09d2ff', 'App\\Notifications\\NewOrderNotification', 'App\\Models\\User', 3, '{\"title\":\"Order Baru Masuk\",\"message\":\"Order #7 telah dibuat oleh tes\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/orders\",\"order_id\":7}', NULL, '2026-02-03 04:55:05', '2026-02-03 04:55:05'),
('feb65fde-fb04-4a67-b61b-1641687bfc41', 'App\\Notifications\\PaymentProofNotification', 'App\\Models\\User', 2, '{\"title\":\"Pembayaran Baru\",\"message\":\"Pembayaran untuk Order #5 perlu verifikasi.\",\"url\":\"http:\\/\\/127.0.0.1:8000\\/admin\\/payments\",\"payment_id\":2}', NULL, '2026-02-03 04:40:59', '2026-02-03 04:40:59');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `start_date`, `end_date`, `total_price`, `status`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-02-03', '2026-02-06', 250000.00, 'Dibatalkan', '2026-02-03 03:47:24', '2026-02-03 04:52:20'),
(2, 1, '2026-02-03', '2026-02-06', 500000.00, 'Pending', '2026-02-03 04:35:24', '2026-02-03 04:35:24'),
(3, 1, '2026-02-03', '2026-02-03', 0.00, 'Pending', '2026-02-03 04:35:49', '2026-02-03 04:35:49'),
(4, 1, '2026-02-03', '2026-02-06', 250000.00, 'Pending', '2026-02-03 04:37:01', '2026-02-03 04:37:01'),
(5, 1, '2026-02-03', '2026-02-10', 75000.00, 'Selesai', '2026-02-03 04:39:35', '2026-02-03 04:53:22'),
(6, 5, '2026-02-03', '2026-02-06', 750000.00, 'Dibayar', '2026-02-03 04:54:23', '2026-02-03 04:58:08'),
(7, 5, '2026-02-03', '2026-02-06', 500000.00, 'Dibayar', '2026-02-03 04:55:05', '2026-02-03 04:58:05'),
(8, 5, '2026-02-03', '2026-02-10', 325000.00, 'Dikirim', '2026-02-03 04:57:01', '2026-02-03 05:01:23'),
(9, 1, '2026-02-03', '2026-02-06', 500000.00, 'Selesai', '2026-02-03 05:02:19', '2026-02-03 05:03:39'),
(10, 6, '2026-02-03', '2026-02-10', 755000.00, 'Aktif Disewa', '2026-02-03 05:59:45', '2026-02-03 06:02:22');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `toy_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rental_package_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `toy_id`, `rental_package_id`, `quantity`, `price`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, 1, 250000.00, '2026-02-03 03:47:24', '2026-02-03 03:47:24'),
(2, 2, 2, NULL, 1, 500000.00, '2026-02-03 04:35:24', '2026-02-03 04:35:24'),
(3, 3, 1, NULL, 1, 250000.00, '2026-02-03 04:35:49', '2026-02-03 04:35:49'),
(4, 4, 1, NULL, 1, 250000.00, '2026-02-03 04:37:01', '2026-02-03 04:37:01'),
(5, 5, NULL, 1, 1, 75000.00, '2026-02-03 04:39:35', '2026-02-03 04:39:35'),
(6, 6, 1, NULL, 1, 250000.00, '2026-02-03 04:54:23', '2026-02-03 04:54:23'),
(7, 6, 2, NULL, 1, 500000.00, '2026-02-03 04:54:23', '2026-02-03 04:54:23'),
(8, 7, 2, NULL, 1, 500000.00, '2026-02-03 04:55:05', '2026-02-03 04:55:05'),
(9, 8, NULL, 1, 1, 75000.00, '2026-02-03 04:57:01', '2026-02-03 04:57:01'),
(10, 8, 1, NULL, 1, 250000.00, '2026-02-03 04:57:01', '2026-02-03 04:57:01'),
(11, 9, 2, NULL, 1, 500000.00, '2026-02-03 05:02:19', '2026-02-03 05:02:19'),
(12, 10, 2, NULL, 1, 500000.00, '2026-02-03 05:59:45', '2026-02-03 05:59:45'),
(13, 10, NULL, 1, 1, 75000.00, '2026-02-03 05:59:45', '2026-02-03 05:59:45'),
(14, 10, 4, NULL, 1, 100000.00, '2026-02-03 05:59:45', '2026-02-03 05:59:45'),
(15, 10, NULL, 2, 1, 80000.00, '2026-02-03 05:59:45', '2026-02-03 05:59:45');

-- --------------------------------------------------------

--
-- Table structure for table `package_toy`
--

CREATE TABLE `package_toy` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rental_package_id` bigint(20) UNSIGNED NOT NULL,
  `toy_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `package_toy`
--

INSERT INTO `package_toy` (`id`, `rental_package_id`, `toy_id`, `quantity`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2026-02-03 04:17:16', '2026-02-03 04:17:16'),
(2, 1, 2, 1, '2026-02-03 04:17:16', '2026-02-03 04:17:16'),
(3, 2, 1, 1, '2026-02-03 05:59:11', '2026-02-03 05:59:11'),
(4, 2, 4, 1, '2026-02-03 05:59:11', '2026-02-03 05:59:11');

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `method` varchar(255) NOT NULL DEFAULT 'bank_transfer',
  `amount` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `reference` varchar(255) DEFAULT NULL,
  `proof_path` varchar(255) DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`id`, `order_id`, `user_id`, `method`, `amount`, `status`, `reference`, `proof_path`, `paid_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 'bank_transfer', 250000.00, 'Rejected', NULL, NULL, '2026-02-03 03:58:37', '2026-02-03 03:48:07', '2026-02-03 03:58:57'),
(2, 5, 1, 'bank_transfer', 75000.00, 'Verified', '324324234', 'payments/yekbFoKF7Upj1ndv2EexNeebj65Ew9LqbOdWtSkf.jpg', '2026-02-03 04:52:23', '2026-02-03 04:40:58', '2026-02-03 04:52:23'),
(3, 5, 1, 'bank_transfer', 75000.00, 'Verified', 'v43242', 'payments/oe6XOVKx9EAa4Z3i4C4A7fMbimPl3KZQlvXhFAG0.jpg', '2026-02-03 04:52:25', '2026-02-03 04:44:34', '2026-02-03 04:52:25'),
(4, 6, 5, 'bank_transfer', 750000.00, 'Verified', NULL, 'payments/GY2EfhoXjI1AQoV6zKIsIyZoHOOQJjZ517X2p6Qg.jpg', '2026-02-03 04:58:08', '2026-02-03 04:54:35', '2026-02-03 04:58:08'),
(5, 7, 5, 'bank_transfer', 500000.00, 'Verified', NULL, 'payments/TwrfQSJj9YvKMVGws9FcpbLC6f8iON0EZmjK1aHH.jpg', '2026-02-03 04:58:05', '2026-02-03 04:57:15', '2026-02-03 04:58:05'),
(6, 8, 5, 'bank_transfer', 325000.00, 'Verified', NULL, 'payments/zK6SMIUO8L6jYeZ1KKMLgnmv66C2m36epUTLjF1Z.jpg', '2026-02-03 04:59:43', '2026-02-03 04:57:23', '2026-02-03 04:59:43'),
(7, 9, 1, 'bank_transfer', 500000.00, 'Verified', '23123', 'payments/JpepLN8dzsQVdVJ9OJu24RhUzH4F38X6KcNiQHqE.jpg', '2026-02-03 05:02:43', '2026-02-03 05:02:26', '2026-02-03 05:02:43'),
(8, 10, 6, 'bank_transfer', 755000.00, 'Verified', '4324242', 'payments/MBsMcD1Q398tTEbxD6Hw4ct6r2ZufX50JM1hwC1f.jpg', '2026-02-03 06:01:33', '2026-02-03 06:00:20', '2026-02-03 06:01:33');

-- --------------------------------------------------------

--
-- Table structure for table `rental_packages`
--

CREATE TABLE `rental_packages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_days` int(11) NOT NULL DEFAULT 7,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rental_packages`
--

INSERT INTO `rental_packages` (`id`, `name`, `description`, `price`, `duration_days`, `created_at`, `updated_at`) VALUES
(1, 'Paket Mainan Promo', 'sdadaw', 75000.00, 7, '2026-02-03 04:17:16', '2026-02-03 04:17:16'),
(2, 'Promo Spesial Paket Balon', 'perbalonan', 80000.00, 5, '2026-02-03 05:59:11', '2026-02-03 05:59:11');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `shippings`
--

CREATE TABLE `shippings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `address` text NOT NULL,
  `schedule_at` datetime NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Diproses',
  `tracking_number` varchar(255) DEFAULT NULL,
  `delivered_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `shippings`
--

INSERT INTO `shippings` (`id`, `order_id`, `user_id`, `address`, `schedule_at`, `status`, `tracking_number`, `delivered_at`, `created_at`, `updated_at`) VALUES
(1, 4, 1, 'Belum diatur', '2026-02-04 00:00:00', 'Pending', NULL, NULL, '2026-02-03 04:37:01', '2026-02-03 04:37:01'),
(2, 5, 1, 'Belum diatur', '2026-02-04 00:00:00', 'Diterima', '432423', '2026-02-03 04:52:46', '2026-02-03 04:39:35', '2026-02-03 04:52:46'),
(3, 6, 5, 'Belum diatur', '2026-02-04 00:00:00', 'Pending', NULL, NULL, '2026-02-03 04:54:23', '2026-02-03 04:54:23'),
(4, 7, 5, 'Belum diatur', '2026-02-04 00:00:00', 'Pending', NULL, NULL, '2026-02-03 04:55:05', '2026-02-03 04:55:05'),
(5, 8, 5, 'Belum diatur', '2026-02-04 00:00:00', 'Dikirim', NULL, NULL, '2026-02-03 04:57:01', '2026-02-03 05:01:23'),
(6, 9, 1, 'Belum diatur', '2026-02-04 00:00:00', 'Dikirim', NULL, NULL, '2026-02-03 05:02:19', '2026-02-03 05:03:23'),
(7, 10, 6, 'Belum diatur', '2026-02-04 00:00:00', 'Diterima', '462352432', '2026-02-03 06:02:22', '2026-02-03 05:59:45', '2026-02-03 06:02:22');

-- --------------------------------------------------------

--
-- Table structure for table `toys`
--

CREATE TABLE `toys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `harga_sewa` decimal(10,2) NOT NULL,
  `stok` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `category_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `toys`
--

INSERT INTO `toys` (`id`, `nama`, `deskripsi`, `image`, `harga_sewa`, `stok`, `created_at`, `updated_at`, `category_id`) VALUES
(1, 'mainan balon', 'sdasd', 'toys/60R1iWhM4wclHlHcI04vja74JYQL7fNJaIpEEt7M.jpg', 250000.00, 98, '2026-02-03 00:52:22', '2026-02-03 05:59:45', 3),
(2, 'Badak Kayang', 'badak kayang melayang', 'toys/10y57rTY6kZddqeooMSIAIBzOkWVkY73h0syVh1N.jpg', 500000.00, 74, '2026-02-03 03:46:43', '2026-02-03 05:59:45', 4),
(3, 'sdas', 'sdas', 'toys/kDqxhUHa4AcilPHlaJkBuPKhCg5gqHd9JKA81A2o.jpg', 25000.00, 13, '2026-02-03 04:14:23', '2026-02-03 04:30:30', 6),
(4, 'Balon Seluncur', 'untuk seluncruan anak', 'toys/8sxI9roFMqKmAHyXx5K8bLlbzBsyjrYWkWQNBm1T.jpg', 100000.00, 99, '2026-02-03 05:58:30', '2026-02-03 06:02:43', 4);

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `toy_id` bigint(20) UNSIGNED NOT NULL,
  `tanggal_sewa` date NOT NULL,
  `tanggal_kembali` date DEFAULT NULL,
  `returned_at` datetime DEFAULT NULL,
  `condition` enum('normal','rusak') DEFAULT NULL,
  `fine` decimal(10,2) NOT NULL DEFAULT 0.00,
  `status` enum('sewa','kembali','menunggu_pembayaran','menunggu_verifikasi','dibatalkan') NOT NULL DEFAULT 'sewa',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `due_date` date DEFAULT NULL,
  `penalty_amount` decimal(10,2) NOT NULL DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `user_id`, `order_id`, `toy_id`, `tanggal_sewa`, `tanggal_kembali`, `returned_at`, `condition`, `fine`, `status`, `created_at`, `updated_at`, `due_date`, `penalty_amount`) VALUES
(1, 1, 1, 1, '2026-02-03', '2026-02-03', NULL, 'normal', 0.00, 'dibatalkan', '2026-02-03 03:47:24', '2026-02-03 04:52:20', '2026-02-06', 0.00),
(2, 1, NULL, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:25:24', '2026-02-03 04:25:24', NULL, 0.00),
(3, 1, NULL, 3, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:30:30', '2026-02-03 04:30:30', NULL, 0.00),
(4, 1, 4, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'menunggu_pembayaran', '2026-02-03 04:37:01', '2026-02-03 04:37:01', '2026-02-06', 0.00),
(5, 1, 5, 1, '2026-02-03', '2026-02-03', NULL, 'normal', 0.00, 'kembali', '2026-02-03 04:39:35', '2026-02-03 04:53:38', '2026-02-10', 0.00),
(6, 1, 5, 2, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:39:35', '2026-02-03 04:52:25', '2026-02-10', 0.00),
(7, 5, 6, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:54:23', '2026-02-03 04:58:08', '2026-02-06', 0.00),
(8, 5, 6, 2, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:54:23', '2026-02-03 04:58:08', '2026-02-06', 0.00),
(9, 5, 7, 2, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:55:05', '2026-02-03 04:58:05', '2026-02-06', 0.00),
(10, 5, 8, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:57:01', '2026-02-03 04:59:43', '2026-02-10', 0.00),
(11, 5, 8, 2, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:57:01', '2026-02-03 04:59:43', '2026-02-10', 0.00),
(12, 5, 8, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 04:57:01', '2026-02-03 04:59:43', '2026-02-06', 0.00),
(13, 1, 9, 2, '2026-02-03', '2026-04-03', NULL, 'normal', 0.00, 'kembali', '2026-02-03 05:02:19', '2026-02-03 05:03:39', '2026-02-06', 0.00),
(14, 6, 10, 2, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 05:59:45', '2026-02-03 06:01:33', '2026-02-06', 0.00),
(15, 6, 10, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 05:59:45', '2026-02-03 06:01:33', '2026-02-10', 0.00),
(16, 6, 10, 2, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 05:59:45', '2026-02-03 06:01:33', '2026-02-10', 0.00),
(17, 6, 10, 4, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 05:59:45', '2026-02-03 06:01:33', '2026-02-06', 0.00),
(18, 6, 10, 1, '2026-02-03', NULL, NULL, NULL, 0.00, 'sewa', '2026-02-03 05:59:45', '2026-02-03 06:01:33', '2026-02-08', 0.00),
(19, 6, 10, 4, '2026-02-03', '2026-02-03', NULL, 'normal', 0.00, 'kembali', '2026-02-03 05:59:45', '2026-02-03 06:02:43', '2026-02-08', 0.00);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('user','admin','super_admin') NOT NULL DEFAULT 'user',
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `role`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Regular User', 'user@gmail.com', '2026-02-02 00:05:40', '$2y$12$iP71nMpOavLVpyC4KECU4enQx.Fd3IsiqayaNKrwUNe6/mJJjiMoq', 'user', 'omQz9ouKyxjXwBeWGYbNgDGOy9hb2WAlceMAsc1Nzj4zoVw9ye6I4zyXiq71', '2026-02-02 00:05:40', '2026-02-02 00:05:40'),
(2, 'Admin User', 'admin@gmail.com', '2026-02-02 00:05:40', '$2y$12$iP71nMpOavLVpyC4KECU4enQx.Fd3IsiqayaNKrwUNe6/mJJjiMoq', 'admin', 'gMvWUh00uDupzRuCk756GwmS6KlzL5q34fKcjPLowcRP7MPidlIZ2KKmTxvo', '2026-02-02 00:05:40', '2026-02-02 00:05:40'),
(3, 'Super Admin User', 'superadmin@gmail.com', '2026-02-02 00:05:40', '$2y$12$iP71nMpOavLVpyC4KECU4enQx.Fd3IsiqayaNKrwUNe6/mJJjiMoq', 'super_admin', 'yGNKo4v8CZGMh4riUEkn6QamN303pElMBpqrESqIFodi1Rc6bDlQDYuuWbgW', '2026-02-02 00:05:40', '2026-02-02 00:05:40'),
(5, 'tes', 'tes@gmail.com', NULL, '$2y$12$1j4hzpIEsWsPx0gJuL39FukhFVRGg89OxE6w.81S7rJRlE1wy3OAC', 'user', NULL, '2026-02-03 04:54:01', '2026-02-03 04:54:01'),
(6, 'lala', 'lala@gmail.com', NULL, '$2y$12$WG/AtDSalH/tF8YgwJYdxeNmZYYNKjQNKS2lzAlB8xs0SpUhYcVOK', 'user', NULL, '2026-02-03 05:55:42', '2026-02-03 05:55:42');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_user_id_foreign` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `cart_items_cart_id_foreign` (`cart_id`),
  ADD KEY `cart_items_toy_id_foreign` (`toy_id`),
  ADD KEY `cart_items_rental_package_id_foreign` (`rental_package_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_permissions`
--
ALTER TABLE `menu_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_permissions_role_menu_name_unique` (`role`,`menu_name`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_user_id_foreign` (`user_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_toy_id_foreign` (`toy_id`),
  ADD KEY `order_items_rental_package_id_foreign` (`rental_package_id`);

--
-- Indexes for table `package_toy`
--
ALTER TABLE `package_toy`
  ADD PRIMARY KEY (`id`),
  ADD KEY `package_toy_rental_package_id_foreign` (`rental_package_id`),
  ADD KEY `package_toy_toy_id_foreign` (`toy_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `payments_order_id_foreign` (`order_id`),
  ADD KEY `payments_user_id_foreign` (`user_id`);

--
-- Indexes for table `rental_packages`
--
ALTER TABLE `rental_packages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `shippings`
--
ALTER TABLE `shippings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `shippings_order_id_foreign` (`order_id`),
  ADD KEY `shippings_user_id_foreign` (`user_id`);

--
-- Indexes for table `toys`
--
ALTER TABLE `toys`
  ADD PRIMARY KEY (`id`),
  ADD KEY `toys_category_id_foreign` (`category_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `transactions_user_id_foreign` (`user_id`),
  ADD KEY `transactions_toy_id_foreign` (`toy_id`),
  ADD KEY `transactions_order_id_foreign` (`order_id`);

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
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=94;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `menu_permissions`
--
ALTER TABLE `menu_permissions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `package_toy`
--
ALTER TABLE `package_toy`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `rental_packages`
--
ALTER TABLE `rental_packages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `shippings`
--
ALTER TABLE `shippings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `toys`
--
ALTER TABLE `toys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `carts`
--
ALTER TABLE `carts`
  ADD CONSTRAINT `carts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD CONSTRAINT `cart_items_cart_id_foreign` FOREIGN KEY (`cart_id`) REFERENCES `carts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_rental_package_id_foreign` FOREIGN KEY (`rental_package_id`) REFERENCES `rental_packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cart_items_toy_id_foreign` FOREIGN KEY (`toy_id`) REFERENCES `toys` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_items_rental_package_id_foreign` FOREIGN KEY (`rental_package_id`) REFERENCES `rental_packages` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `order_items_toy_id_foreign` FOREIGN KEY (`toy_id`) REFERENCES `toys` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `package_toy`
--
ALTER TABLE `package_toy`
  ADD CONSTRAINT `package_toy_rental_package_id_foreign` FOREIGN KEY (`rental_package_id`) REFERENCES `rental_packages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `package_toy_toy_id_foreign` FOREIGN KEY (`toy_id`) REFERENCES `toys` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `payments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `shippings`
--
ALTER TABLE `shippings`
  ADD CONSTRAINT `shippings_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `shippings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `toys`
--
ALTER TABLE `toys`
  ADD CONSTRAINT `toys_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_toy_id_foreign` FOREIGN KEY (`toy_id`) REFERENCES `toys` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
