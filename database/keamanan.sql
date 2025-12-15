-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 15 Des 2025 pada 16.30
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `keamanan`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `model` varchar(255) NOT NULL,
  `model_id` bigint(20) UNSIGNED NOT NULL,
  `old_values` text DEFAULT NULL,
  `new_values` text DEFAULT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `action`, `model`, `model_id`, `old_values`, `new_values`, `ip_address`, `user_agent`, `created_at`, `updated_at`) VALUES
(1, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-10T15:39:25.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T15:37:55.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-10 16:01:17\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:17\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:01:17', '2025-12-10 09:01:17'),
(2, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-10T16:01:17.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T16:01:17.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-10 16:01:29\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:29\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:01:29', '2025-12-10 09:01:29'),
(3, 50, 'updated', 'User', 50, '{\"id\":50,\"username\":\"kasir\",\"role_id\":3,\"failed_attempts\":1,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:31:45.000000Z\",\"updated_at\":\"2025-12-10T15:38:27.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T15:38:23.000000Z\"}', '{\"failed_attempts\":0,\"locked_until\":null,\"created_at\":\"2025-12-10 14:31:45\",\"updated_at\":\"2025-12-10 16:01:34\",\"last_activity\":null,\"last_seen\":\"2025-12-10 15:38:23\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:01:34', '2025-12-10 09:01:34'),
(4, 50, 'updated', 'User', 50, '{\"id\":50,\"username\":\"kasir\",\"role_id\":3,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:31:45.000000Z\",\"updated_at\":\"2025-12-10T16:01:34.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T15:38:23.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 14:31:45\",\"updated_at\":\"2025-12-10 16:01:35\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:35\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:01:35', '2025-12-10 09:01:35'),
(5, 51, 'updated', 'User', 51, '{\"id\":51,\"username\":\"meja1\",\"role_id\":2,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:32:00.000000Z\",\"updated_at\":\"2025-12-10T15:38:35.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T14:36:20.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 14:32:00\",\"updated_at\":\"2025-12-10 16:01:42\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:42\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:01:42', '2025-12-10 09:01:42'),
(6, 43, 'created', 'User', 52, NULL, '{\"username\":\"hilman\",\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"role_id\":\"2\",\"updated_at\":\"2025-12-10 16:18:50\",\"created_at\":\"2025-12-10 16:18:50\",\"id\":52}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:18:50', '2025-12-10 09:18:50'),
(7, 43, 'deleted', 'User', 52, '{\"id\":52,\"username\":\"hilman\",\"nama\":null,\"role_id\":2,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10 16:18:50\",\"updated_at\":\"2025-12-10 16:18:50\",\"last_activity\":null,\"last_seen\":null}', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', '2025-12-10 09:19:05', '2025-12-10 09:19:05'),
(8, 43, 'created', 'User', 53, NULL, '{\"username\":\"admin\",\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"role_id\":\"1\",\"updated_at\":\"2025-12-12 04:02:39\",\"created_at\":\"2025-12-12 04:02:39\",\"id\":53}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 21:02:39', '2025-12-11 21:02:39'),
(9, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"nama\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-10T16:01:29.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T16:01:29.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-12 04:02:42\",\"last_activity\":null,\"last_seen\":\"2025-12-12 04:02:42\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 21:02:42', '2025-12-11 21:02:42'),
(10, 53, 'updated', 'User', 53, '{\"id\":53,\"username\":\"admin\",\"nama\":null,\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-12T04:02:39.000000Z\",\"updated_at\":\"2025-12-12T04:02:39.000000Z\",\"last_activity\":null,\"last_seen\":null}', '{\"nama\":null,\"locked_until\":null,\"created_at\":\"2025-12-12 04:02:39\",\"updated_at\":\"2025-12-12 04:02:51\",\"last_activity\":null,\"last_seen\":\"2025-12-12 04:02:51\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 21:02:51', '2025-12-11 21:02:51'),
(11, NULL, 'updated', 'User', 53, '{\"id\":53,\"username\":\"admin\",\"nama\":null,\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-12T04:02:39.000000Z\",\"updated_at\":\"2025-12-12T04:02:51.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-12T04:02:51.000000Z\"}', '{\"nama\":null,\"failed_attempts\":1,\"locked_until\":null,\"created_at\":\"2025-12-12 04:02:39\",\"updated_at\":\"2025-12-12 04:03:54\",\"last_activity\":null,\"last_seen\":\"2025-12-12 04:02:51\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 21:03:54', '2025-12-11 21:03:54'),
(12, NULL, 'updated', 'User', 53, '{\"id\":53,\"username\":\"admin\",\"nama\":null,\"role_id\":1,\"failed_attempts\":1,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-12T04:02:39.000000Z\",\"updated_at\":\"2025-12-12T04:03:54.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-12T04:02:51.000000Z\"}', '{\"nama\":null,\"failed_attempts\":2,\"locked_until\":null,\"created_at\":\"2025-12-12 04:02:39\",\"updated_at\":\"2025-12-12 04:03:56\",\"last_activity\":null,\"last_seen\":\"2025-12-12 04:02:51\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 21:03:56', '2025-12-11 21:03:56'),
(13, NULL, 'updated', 'User', 53, '{\"id\":53,\"username\":\"admin\",\"nama\":null,\"role_id\":1,\"failed_attempts\":2,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-12T04:02:39.000000Z\",\"updated_at\":\"2025-12-12T04:03:56.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-12T04:02:51.000000Z\"}', '{\"nama\":null,\"failed_attempts\":0,\"locked_until\":\"2025-12-12 04:08:58\",\"created_at\":\"2025-12-12 04:02:39\",\"updated_at\":\"2025-12-12 04:03:58\",\"last_activity\":null,\"last_seen\":\"2025-12-12 04:02:51\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 21:03:58', '2025-12-11 21:03:58'),
(14, NULL, 'updated', 'User', 51, '{\"id\":51,\"username\":\"meja1\",\"nama\":\"meja1\",\"role_id\":2,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:32:00.000000Z\",\"updated_at\":\"2025-12-10T16:01:42.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T16:01:42.000000Z\"}', '{\"failed_attempts\":1,\"locked_until\":null,\"created_at\":\"2025-12-10 14:32:00\",\"updated_at\":\"2025-12-12 06:59:00\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:42\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 23:59:00', '2025-12-11 23:59:00'),
(15, NULL, 'updated', 'User', 51, '{\"id\":51,\"username\":\"meja1\",\"nama\":\"meja1\",\"role_id\":2,\"failed_attempts\":1,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:32:00.000000Z\",\"updated_at\":\"2025-12-12T06:59:00.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T16:01:42.000000Z\"}', '{\"failed_attempts\":2,\"locked_until\":null,\"created_at\":\"2025-12-10 14:32:00\",\"updated_at\":\"2025-12-12 06:59:05\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:42\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 23:59:05', '2025-12-11 23:59:05'),
(16, NULL, 'updated', 'User', 51, '{\"id\":51,\"username\":\"meja1\",\"nama\":\"meja1\",\"role_id\":2,\"failed_attempts\":2,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:32:00.000000Z\",\"updated_at\":\"2025-12-12T06:59:05.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T16:01:42.000000Z\"}', '{\"failed_attempts\":0,\"locked_until\":\"2025-12-12 07:04:10\",\"created_at\":\"2025-12-10 14:32:00\",\"updated_at\":\"2025-12-12 06:59:10\",\"last_activity\":null,\"last_seen\":\"2025-12-10 16:01:42\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-11 23:59:10', '2025-12-11 23:59:10'),
(17, 43, 'created', 'User', 54, NULL, '{\"username\":\"meja2\",\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"role_id\":\"2\",\"updated_at\":\"2025-12-12 07:08:37\",\"created_at\":\"2025-12-12 07:08:37\",\"id\":54}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-12 00:08:37', '2025-12-12 00:08:37'),
(18, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"nama\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-12T04:02:42.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-12T04:02:42.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-12 07:08:39\",\"last_activity\":null,\"last_seen\":\"2025-12-12 07:08:39\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-12 00:08:39', '2025-12-12 00:08:39'),
(19, 50, 'updated', 'User', 50, '{\"id\":50,\"username\":\"kasir\",\"nama\":\"kasir\",\"role_id\":3,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-10T14:31:45.000000Z\",\"updated_at\":\"2025-12-10T16:01:35.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-10T16:01:35.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 14:31:45\",\"updated_at\":\"2025-12-12 07:10:23\",\"last_activity\":null,\"last_seen\":\"2025-12-12 07:10:23\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-12 00:10:23', '2025-12-12 00:10:23'),
(20, 54, 'updated', 'User', 54, '{\"id\":54,\"username\":\"meja2\",\"nama\":null,\"role_id\":2,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"123\",\"created_at\":\"2025-12-12T07:08:37.000000Z\",\"updated_at\":\"2025-12-12T07:08:37.000000Z\",\"last_activity\":null,\"last_seen\":null}', '{\"nama\":null,\"locked_until\":null,\"created_at\":\"2025-12-12 07:08:37\",\"updated_at\":\"2025-12-12 07:21:25\",\"last_activity\":null,\"last_seen\":\"2025-12-12 07:21:25\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-12 00:21:25', '2025-12-12 00:21:25'),
(21, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"nama\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-12T07:08:39.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-12T07:08:39.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-15 14:47:05\",\"last_activity\":null,\"last_seen\":\"2025-12-15 14:47:05\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-15 07:47:05', '2025-12-15 07:47:05'),
(22, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"nama\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-15T14:47:05.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-15T14:47:05.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-15 14:47:22\",\"last_activity\":null,\"last_seen\":\"2025-12-15 14:47:22\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-15 07:47:22', '2025-12-15 07:47:22'),
(23, 43, 'updated', 'User', 43, '{\"id\":43,\"username\":\"cilsad\",\"nama\":\"cilsad\",\"role_id\":1,\"failed_attempts\":0,\"locked_until\":null,\"password\":\"***REDACTED***\",\"validasiPassword\":\"admin\",\"created_at\":\"2025-12-10T12:15:21.000000Z\",\"updated_at\":\"2025-12-15T14:47:22.000000Z\",\"last_activity\":null,\"last_seen\":\"2025-12-15T14:47:22.000000Z\"}', '{\"locked_until\":null,\"created_at\":\"2025-12-10 12:15:21\",\"updated_at\":\"2025-12-15 14:48:15\",\"last_activity\":null,\"last_seen\":\"2025-12-15 14:48:15\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', '2025-12-15 07:48:15', '2025-12-15 07:48:15');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kategori`
--

CREATE TABLE `kategori` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(25) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kategori`
--

INSERT INTO `kategori` (`id`, `nama`, `created_at`, `updated_at`) VALUES
(23, 'minuman', '2024-11-24 23:06:12', '2024-11-24 23:06:12'),
(24, 'sarapan', '2024-11-24 23:06:18', '2024-11-24 23:06:18'),
(25, 'minuman', '2024-12-01 20:11:40', '2024-12-01 20:11:40'),
(26, 'dessert', '2024-12-02 23:18:32', '2024-12-02 23:18:32'),
(27, 'kopi', '2024-12-25 00:12:22', '2024-12-25 00:12:22');

-- --------------------------------------------------------

--
-- Struktur dari tabel `laporan`
--

CREATE TABLE `laporan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `namapemesan` varchar(255) NOT NULL,
  `daftarpesanan` text NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tanggal_laporan` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `laporan`
--

INSERT INTO `laporan` (`id`, `namapemesan`, `daftarpesanan`, `total`, `created_at`, `updated_at`, `tanggal_laporan`) VALUES
(1, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:17:19', '2024-10-23 01:17:19', NULL),
(2, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:17:45', '2024-10-23 01:17:45', NULL),
(3, 'sonya', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:18:08', '2024-10-23 01:18:08', NULL),
(4, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:20:07', '2024-10-23 01:20:07', NULL),
(5, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:22:13', '2024-10-23 01:22:13', NULL),
(6, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:27:53', '2024-10-23 01:27:53', NULL),
(7, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:27:58', '2024-10-23 01:27:58', NULL),
(8, 'xixi', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:28:05', '2024-10-23 01:28:05', NULL),
(9, 'xixi', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:29:03', '2024-10-23 01:29:03', NULL),
(10, 'xixi', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:29:07', '2024-10-23 01:29:07', NULL),
(11, 'xixi', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:29:22', '2024-10-23 01:29:22', NULL),
(12, 'sonya', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:29:57', '2024-10-23 01:29:57', NULL),
(13, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:31:38', '2024-10-23 01:31:38', NULL),
(14, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:31:44', '2024-10-23 01:31:44', NULL),
(15, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:32:00', '2024-10-23 01:32:00', NULL),
(16, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:32:15', '2024-10-23 01:32:15', NULL),
(17, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:33:25', '2024-10-23 01:33:25', NULL),
(18, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:33:33', '2024-10-23 01:33:33', NULL),
(19, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:35:13', '2024-10-23 01:35:13', NULL),
(20, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:35:15', '2024-10-23 01:35:15', NULL),
(21, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:35:16', '2024-10-23 01:35:16', NULL),
(22, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:35:16', '2024-10-23 01:35:16', NULL),
(23, 'surya', 'MIE MELEDAK 1 - Rp. 20000\r\nMIE MELETUS - Rp. 10000', 30000.00, '2024-10-23 01:37:24', '2024-10-23 01:37:24', NULL),
(24, 'x', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 01:39:35', '2024-10-23 01:39:35', NULL),
(25, 'z', 'sandwich - Rp. 5000', 5000.00, '2024-10-23 01:41:53', '2024-10-23 01:41:53', NULL),
(26, 'iky', 'gorengan - Rp. 200', 200.00, '2024-10-23 01:42:11', '2024-10-23 01:42:11', NULL),
(27, 'iky', 'gorengan - Rp. 200', 200.00, '2024-10-23 01:42:12', '2024-10-23 01:42:12', NULL),
(28, 'e', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:20:20', '2024-10-23 19:20:20', NULL),
(29, 'e', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:20:21', '2024-10-23 19:20:21', NULL),
(30, 'asaa', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:20:46', '2024-10-23 19:20:46', NULL),
(31, 'asaa', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:20:46', '2024-10-23 19:20:46', NULL),
(32, 'asaa', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:20:47', '2024-10-23 19:20:47', NULL),
(33, 'e', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:20:55', '2024-10-23 19:20:55', NULL),
(34, 'a', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:21:00', '2024-10-23 19:21:00', NULL),
(35, 'x', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:21:04', '2024-10-23 19:21:04', NULL),
(36, 'x', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:21:08', '2024-10-23 19:21:08', NULL),
(37, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:33:39', '2024-10-23 19:33:39', NULL),
(38, 'jangan dihapus ya', 'tombolnya lagi ngebug hehee', 0.00, '2024-10-23 19:33:46', '2024-10-23 19:33:46', NULL),
(39, 'jangan dihapus ya', 'tombolnya lagi ngebug hehee', 0.00, '2024-10-23 19:33:47', '2024-10-23 19:33:47', NULL),
(40, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:34:10', '2024-10-23 19:34:10', NULL),
(41, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:34:30', '2024-10-23 19:34:30', NULL),
(42, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:34:33', '2024-10-23 19:34:33', NULL),
(43, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:34:51', '2024-10-23 19:34:51', NULL),
(44, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:34:59', '2024-10-23 19:34:59', NULL),
(45, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:35:33', '2024-10-23 19:35:33', NULL),
(46, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:36:02', '2024-10-23 19:36:02', NULL),
(47, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:36:09', '2024-10-23 19:36:09', NULL),
(48, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:36:40', '2024-10-23 19:36:40', NULL),
(49, 'semoga bisa', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:37:06', '2024-10-23 19:37:06', NULL),
(50, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:37:17', '2024-10-23 19:37:17', NULL),
(51, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:39:02', '2024-10-23 19:39:02', NULL),
(52, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:39:10', '2024-10-23 19:39:10', NULL),
(53, 'semoga bisa', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:39:20', '2024-10-23 19:39:20', NULL),
(54, 'semoga bisa', 'MIE MELETUS - Rp. 10000', 10000.00, '2024-10-23 19:40:01', '2024-10-23 19:40:01', NULL),
(55, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:41:40', '2024-10-23 19:41:40', NULL),
(56, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:41:48', '2024-10-23 19:41:48', NULL),
(57, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:42:16', '2024-10-23 19:42:16', NULL),
(58, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:43:53', '2024-10-23 19:43:53', NULL),
(59, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:44:05', '2024-10-23 19:44:05', NULL),
(60, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:45:30', '2024-10-23 19:45:30', NULL),
(61, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:45:56', '2024-10-23 19:45:56', NULL),
(62, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:46:54', '2024-10-23 19:46:54', NULL),
(63, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:47:07', '2024-10-23 19:47:07', NULL),
(64, 'bisa?', 'MIE MELEDAK 1 - Rp. 20000', 20000.00, '2024-10-23 19:47:42', '2024-10-23 19:47:42', NULL),
(65, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 19:48:16', '2024-10-23 19:48:16', NULL),
(66, 'jangan di hapus ya', 'button nya lagi ngebug heheee', 0.00, '2024-10-23 20:07:04', '2024-10-23 20:07:04', NULL),
(67, 'asal', 'dsa - Rp. 23', 23.00, '2024-10-23 20:07:36', '2024-10-23 20:07:36', NULL),
(68, 'ocu', 'dsa - Rp. 23', 23.00, '2024-10-23 20:09:17', '2024-10-23 20:09:17', NULL),
(69, 'ocu', 'dsa - Rp. 23', 23.00, '2024-10-25 01:14:09', '2024-10-25 01:14:09', NULL),
(70, 'ocu', 'dsa - Rp. 23', 23.00, '2024-10-27 00:32:49', '2024-10-27 00:32:49', NULL),
(71, 'ocu', 'dsa - Rp. 23', 23.00, '2024-10-27 07:12:38', '2024-10-27 07:12:38', NULL),
(72, 'akskak', 'dougnut - Rp. 18.000', 18000.00, '2024-10-27 22:48:12', '2024-10-27 22:48:12', NULL),
(73, 'akskak', 'dougnut - Rp. 18.000', 18000.00, '2024-10-27 22:50:41', '2024-10-27 22:50:41', NULL),
(74, 'saknak', 'dougnut - Rp. 18.000\r\ndougnut - Rp. 18.000', 36000.00, '2024-10-27 22:50:50', '2024-10-27 22:50:50', NULL),
(75, 'cobawd', 'dougnut - Rp. 18.000', 18000.00, '2024-10-27 22:54:03', '2024-10-27 22:54:03', NULL),
(76, 'RIDO', 'british - Rp. 12\r\nMoctail - Rp. 23.000', 23012.00, '2024-10-28 00:40:43', '2024-10-28 00:40:43', NULL),
(77, 'atok', 'Crossaint - Rp. 12.000\r\nVietnam Drip - Rp. 18.000', 30000.00, '2024-10-28 00:49:25', '2024-10-28 00:49:25', NULL),
(78, 'han', 'Crossaint - Rp. 12.000\r\nCrossaint - Rp. 12.000', 24000.00, '2024-10-30 20:38:09', '2024-10-30 20:38:09', NULL),
(79, 'titit', 'Crossaint - Rp. 12.000', 12000.00, '2024-10-31 23:13:26', '2024-10-31 23:13:26', NULL),
(80, 'titit', 'ayam - Rp. 2.900', 2900.00, '2024-10-31 23:40:17', '2024-10-31 23:40:17', NULL),
(81, 'xxx', 'Crossaint - Rp. 12.000', 12000.00, '2024-11-11 03:43:18', '2024-11-11 03:43:18', NULL),
(82, 'aa', 'ayam - Rp. 2.900', 2900.00, '2024-11-11 03:44:37', '2024-11-11 03:44:37', NULL),
(83, 'eek', 'ayam - Rp. 2.900\r\nCrossaint - Rp. 12.000', 14900.00, '2024-11-11 03:47:31', '2024-11-11 03:47:31', NULL),
(84, 'dwio', 'donat - Rp. 15.000', 15000.00, '2024-11-17 19:53:37', '2024-11-17 19:53:37', NULL),
(85, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-11-24 23:00:27', '2024-11-24 23:00:27', NULL),
(86, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-11-29 20:57:08', '2024-11-29 20:57:08', NULL),
(87, 'jjj', 'ayam - Rp. 212', 212.00, '2024-12-01 21:19:44', '2024-12-01 21:19:44', NULL),
(88, 'vc', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 21:31:18', '2024-12-01 21:31:18', NULL),
(89, 'jelita', 'milkshake coklat - Rp. 1.200\r\nmilkshake coklat - Rp. 1.200', 2400.00, '2024-12-01 22:17:20', '2024-12-01 22:17:20', NULL),
(90, 'sadam', 'esteh - Rp. 1.200\r\nesteh - Rp. 1.200\r\nayam kukus - Rp. 1.500', 3900.00, '2024-12-02 23:17:21', '2024-12-02 23:17:21', NULL),
(91, 'yy', 'ayam - Rp. 2.900\r\nCrossaint - Rp. 12.000', 14900.00, '2024-12-25 02:14:06', '2024-12-25 02:14:06', NULL),
(92, 'dwi', 'Crossaint - Rp. 12.000', 12000.00, '2024-12-25 02:14:09', '2024-12-25 02:14:09', NULL),
(93, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-12-26 00:44:33', '2024-12-26 00:44:33', NULL),
(94, 'Panjul', 'crossaint - Rp. 15.000\r\ncrossaint - Rp. 15.000', 30000.00, '2024-12-27 02:18:12', '2024-12-27 02:18:12', NULL),
(95, 'hanif', 'ayam - Rp. 2.900', 2900.00, '2025-01-02 19:32:09', '2025-01-02 19:32:09', NULL),
(96, 'buk fitra', 'crossaint - Rp. 15.000\r\nmilkshake coklat - Rp. 1.200', 16200.00, '2025-01-02 19:37:33', '2025-01-02 19:37:33', NULL),
(97, 'Ocu', 'milkshake coklat - Rp. 1.200\r\nmilkshake coklat - Rp. 1.200', 2400.00, '2025-01-02 20:18:44', '2025-01-02 20:18:44', NULL),
(98, 'Riski', 'milkshake coklat - Rp. 1.200\r\nnugget ayam - Rp. 15.000', 16200.00, '2025-01-07 03:30:49', '2025-01-07 03:30:49', NULL);

-- --------------------------------------------------------

--
-- Struktur dari tabel `login_logs`
--

CREATE TABLE `login_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `ip_address` varchar(255) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `status` enum('success','failed') NOT NULL DEFAULT 'success',
  `reason` text DEFAULT NULL,
  `login_at` timestamp NULL DEFAULT NULL,
  `logout_at` timestamp NULL DEFAULT NULL,
  `duration_seconds` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `login_logs`
--

INSERT INTO `login_logs` (`id`, `user_id`, `username`, `ip_address`, `user_agent`, `status`, `reason`, `login_at`, `logout_at`, `duration_seconds`, `created_at`, `updated_at`) VALUES
(1, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'success', NULL, '2025-12-10 09:01:21', '2025-12-10 09:01:29', 9, '2025-12-10 09:01:21', '2025-12-10 09:01:29'),
(2, 50, 'kasir', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'success', NULL, '2025-12-10 09:01:34', '2025-12-10 09:01:35', 2, '2025-12-10 09:01:34', '2025-12-10 09:01:35'),
(3, 51, 'meja1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'success', NULL, '2025-12-10 09:01:40', '2025-12-10 09:01:42', 2, '2025-12-10 09:01:40', '2025-12-10 09:01:42'),
(4, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 'success', NULL, '2025-12-10 09:01:46', NULL, NULL, '2025-12-10 09:01:46', '2025-12-10 09:01:46'),
(5, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-11 21:02:06', '2025-12-11 21:02:42', 37, '2025-12-11 21:02:06', '2025-12-11 21:02:42'),
(6, 53, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-11 21:02:48', '2025-12-11 21:02:51', 3, '2025-12-11 21:02:48', '2025-12-11 21:02:51'),
(7, 53, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'failed', 'Password salah', '2025-12-11 21:03:54', NULL, NULL, '2025-12-11 21:03:54', '2025-12-11 21:03:54'),
(8, 53, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'failed', 'Password salah', '2025-12-11 21:03:56', NULL, NULL, '2025-12-11 21:03:56', '2025-12-11 21:03:56'),
(9, 53, 'admin', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'failed', 'Password salah', '2025-12-11 21:03:58', NULL, NULL, '2025-12-11 21:03:58', '2025-12-11 21:03:58'),
(10, 51, 'meja1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'failed', 'Password salah', '2025-12-11 23:59:00', NULL, NULL, '2025-12-11 23:59:00', '2025-12-11 23:59:00'),
(11, 51, 'meja1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'failed', 'Password salah', '2025-12-11 23:59:05', NULL, NULL, '2025-12-11 23:59:05', '2025-12-11 23:59:05'),
(12, 51, 'meja1', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'failed', 'Password salah', '2025-12-11 23:59:10', NULL, NULL, '2025-12-11 23:59:10', '2025-12-11 23:59:10'),
(13, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-12 00:04:26', '2025-12-12 00:08:39', 253, '2025-12-12 00:04:26', '2025-12-12 00:08:39'),
(14, 50, 'kasir', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-12 00:08:45', '2025-12-12 00:10:23', 99, '2025-12-12 00:08:45', '2025-12-12 00:10:23'),
(15, 54, 'meja2', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-12 00:10:30', '2025-12-12 00:21:25', 656, '2025-12-12 00:10:30', '2025-12-12 00:21:25'),
(16, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-15 07:46:10', '2025-12-15 07:47:05', 55, '2025-12-15 07:46:10', '2025-12-15 07:47:05'),
(17, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-15 07:47:21', '2025-12-15 07:47:22', 1, '2025-12-15 07:47:21', '2025-12-15 07:47:22'),
(18, 43, 'cilsad', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'success', NULL, '2025-12-15 07:47:28', '2025-12-15 07:48:15', 48, '2025-12-15 07:47:28', '2025-12-15 07:48:15');

-- --------------------------------------------------------

--
-- Struktur dari tabel `menu`
--

CREATE TABLE `menu` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `harga` decimal(8,2) NOT NULL,
  `foto` varchar(255) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `kategori_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `menu`
--

INSERT INTO `menu` (`id`, `nama`, `harga`, `foto`, `image`, `kategori_id`, `created_at`, `updated_at`) VALUES
(65, 'milkshake coklat', 1200.00, 'milkshake coklat-1733116593.png', NULL, 25, '2024-12-01 22:16:33', '2024-12-01 22:16:33'),
(67, 'americano', 15000.00, 'americano-1735028217.jpeg', NULL, 25, '2024-12-24 01:16:57', '2024-12-24 01:16:57'),
(68, 'crossaint', 15000.00, 'crossaint-1735028260.jpeg', NULL, 24, '2024-12-24 01:17:40', '2024-12-24 01:17:40'),
(69, 'nugget', 10000.00, 'nugget-1735028278.jpeg', NULL, 24, '2024-12-24 01:17:58', '2024-12-24 01:17:58'),
(70, 'nugget ayam', 15000.00, 'nugget ayam-1735110716.jpeg', NULL, 24, '2024-12-25 00:11:56', '2024-12-25 00:11:56'),
(71, 'mcd', 30000.00, 'mcd-1735199047.png', NULL, 23, '2024-12-26 00:44:07', '2024-12-26 00:44:07');

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(4, '0001_01_01_000000_create_users_table', 1),
(5, '0001_01_01_000001_create_cache_table', 1),
(6, '0001_01_01_000002_create_jobs_table', 1),
(7, '2024_10_02_073923_create_roles_table', 2),
(8, '2024_10_02_074603_add_foreign_key_to_roles_table', 3),
(9, '2024_10_03_103327_drop_roles_table', 4),
(11, '2024_10_03_143346_create_roles_table', 5),
(12, '2024_10_03_144027_add_column_to_users_table', 5),
(13, '2024_10_03_170621_create_kategori_table', 6),
(14, '2024_10_15_081455_create_menu_table', 7),
(15, '2024_10_18_081439_update_role_id_in_users_table', 8),
(16, '2024_10_21_093748_create_pesanan_table', 9),
(17, '2024_10_23_075114_create_laporan_table', 10),
(18, '2024_10_23_081239_add_namapemesan_to_laporan_table', 11),
(20, '2024_10_24_081004_add_image_column_to_menu_table', 12),
(21, '2024_10_28_052339_add_status_to_pesanan_table', 13),
(22, '2024_10_28_060008_add_tanggal_laporan_to_laporan_table', 14),
(23, '2024_11_22_085210_remove_remember_token_from_users_table', 15),
(24, '2024_12_24_121709_update_validasi_password_length_in_users_table', 16),
(25, '2024_12_24_125715_add_validasi_password_to_users_table', 17),
(26, '2024_12_24_135129_rename_users_to_user', 18),
(27, '2024_12_25_081843_add_last_activity_to_users_table', 19),
(28, '2024_12_25_083439_add_last_seen_to_user_table', 20),
(29, '2025_12_10_125500_add_last_activity_and_last_seen_to_user_table', 21),
(30, '2025_12_10_130500_add_lockout_columns_to_user_table', 22),
(31, '2025_12_10_000000_create_activity_logs_table', 23),
(32, '2025_12_10_000001_create_login_logs_table', 24),
(33, '2025_12_10_000002_add_nama_to_user_table', 25);

-- --------------------------------------------------------

--
-- Struktur dari tabel `pesanan`
--

CREATE TABLE `pesanan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `namaPemesan` varchar(255) NOT NULL,
  `daftarPesanan` text NOT NULL,
  `totalHarga` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pesanan`
--

INSERT INTO `pesanan` (`id`, `namaPemesan`, `daftarPesanan`, `totalHarga`, `created_at`, `updated_at`, `status`) VALUES
(62, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-11-11 03:11:05', '2024-11-11 03:11:05', 'pending'),
(63, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-11-11 03:11:14', '2024-11-29 20:57:08', 'confirmed'),
(65, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-11-11 03:11:20', '2024-11-11 03:11:20', 'pending'),
(66, 'ridaa', 'ayam - Rp. 2.900', 2900.00, '2024-11-11 03:11:23', '2024-11-11 03:11:23', 'pending'),
(67, 'nama', 'teh es - Rp. 2\r\nteh es - Rp. 2', 4.00, '2024-11-12 02:54:12', '2024-11-12 02:54:12', 'pending'),
(68, 'ayah', 'donat - Rp. 15.000\r\ndonat - Rp. 15.000', 30000.00, '2024-11-17 02:31:42', '2024-11-17 02:31:42', 'pending'),
(71, 'aa', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 20:48:36', '2024-12-01 20:48:36', 'pending'),
(72, 'cobaaaa', 'ayam - Rp. 212 \r\n            \r\nayam kukus - Rp. 1.500 \r\n            \r\nesteh - Rp. 1.200', 2912.00, '2024-12-01 20:57:07', '2024-12-01 20:57:07', 'pending'),
(73, 'cobaaaa', 'ayam - Rp. 212 \r\n            \r\nayam kukus - Rp. 1.500 \r\n            \r\nesteh - Rp. 1.200', 2912.00, '2024-12-01 20:57:08', '2024-12-01 20:57:08', 'pending'),
(74, 'rizky', 'ayam kukus - Rp. 1.500 \r\n            \r\nayam - Rp. 212', 1.71, '2024-12-01 20:58:21', '2024-12-01 20:58:21', 'pending'),
(75, 'kiki', 'ayam kukus - Rp. 1.500 \r\n            \r\nayam - Rp. 212', 1.71, '2024-12-01 20:58:43', '2024-12-01 20:58:43', 'pending'),
(76, 'jj', 'esteh - Rp. 1.200', 1.20, '2024-12-01 21:00:18', '2024-12-01 21:00:18', 'pending'),
(77, 'dwi', 'ayam kukus - Rp. 1.500 \r\nayam - Rp. 212', 1712.00, '2024-12-01 21:03:18', '2024-12-01 21:03:18', 'pending'),
(78, 'rahma', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 21:06:57', '2024-12-01 21:06:57', 'pending'),
(79, 'jjj', 'ayam - Rp. 212', 212.00, '2024-12-01 21:17:26', '2024-12-01 21:19:44', 'confirmed'),
(80, 'jelita', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 21:20:11', '2024-12-01 21:20:11', 'pending'),
(81, 'jelijeli', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 21:29:35', '2024-12-01 21:29:35', 'pending'),
(82, 'vc', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 21:30:50', '2024-12-01 21:31:18', 'confirmed'),
(83, 'aa', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-01 21:31:51', '2024-12-01 21:31:51', 'pending'),
(84, 'jejejee', 'ayam - Rp. 212', 212.00, '2024-12-01 21:32:56', '2024-12-01 21:32:56', 'pending'),
(85, 'jijijijik', 'ayam - Rp. 212 \r\nayam kukus - Rp. 1.500', 1712.00, '2024-12-01 21:51:34', '2024-12-01 21:51:34', 'pending'),
(86, 'fajru', 'ayam - Rp. 212\r\nesteh - Rp. 1.200', 1412.00, '2024-12-01 21:53:48', '2024-12-01 21:53:48', 'pending'),
(88, 'saddam', 'esteh - Rp. 1.200\r\nayam kukus - Rp. 1.500', 2700.00, '2024-12-02 23:11:58', '2024-12-02 23:11:58', 'pending'),
(89, 'saddam', 'esteh - Rp. 1.200\r\nayam kukus - Rp. 1.500', 2700.00, '2024-12-02 23:12:06', '2024-12-02 23:12:06', 'pending'),
(90, 'saddam', 'milkshake coklat - Rp. 1.200', 1200.00, '2024-12-02 23:12:46', '2024-12-02 23:12:46', 'pending'),
(92, 'sdm', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-02 23:14:51', '2024-12-02 23:14:51', 'pending'),
(93, 'aaa', 'ayam - Rp. 212\r\nayam kukus - Rp. 1.500', 1712.00, '2024-12-09 22:20:42', '2024-12-09 22:20:42', 'pending'),
(94, 'aaa', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-09 22:33:31', '2024-12-09 22:33:31', 'pending'),
(95, 'rida', 'ayam kukus - Rp. 1.500', 1500.00, '2024-12-09 22:33:45', '2024-12-09 22:33:45', 'pending'),
(96, 'aaaa', 'americano - Rp. 15.000', 15000.00, '2024-12-24 01:39:58', '2024-12-24 01:39:58', 'pending'),
(97, 'rehan', 'americano - Rp. 15.000', 15000.00, '2024-12-25 00:13:38', '2024-12-25 00:13:38', 'pending'),
(98, 'rizky', 'nugget - Rp. 10.000', 10000.00, '2024-12-25 02:12:18', '2024-12-25 02:12:18', 'pending'),
(99, 'anyong', 'crossaint - Rp. 15.000\r\namericano - Rp. 15.000', 30000.00, '2024-12-25 02:13:52', '2024-12-25 02:13:52', 'pending'),
(100, 'Ira', 'milkshake coklat - Rp. 1.200\r\namericano - Rp. 15.000\r\ncrossaint - Rp. 15.000\r\nnugget - Rp. 10.000\r\nnugget ayam - Rp. 15.000', 56200.00, '2024-12-25 02:15:10', '2024-12-25 02:15:10', 'pending'),
(101, 'ridaa', 'nugget - Rp. 10.000\r\ncrossaint - Rp. 15.000', 25000.00, '2024-12-25 02:16:57', '2024-12-25 02:16:57', 'pending'),
(102, 'Anya', 'crossaint - Rp. 15.000\r\nnugget - Rp. 10.000', 25000.00, '2024-12-25 02:17:10', '2024-12-25 02:17:10', 'pending'),
(103, 'aka', 'milkshake coklat - Rp. 1.200', 1200.00, '2024-12-26 00:44:27', '2024-12-26 00:44:27', 'pending'),
(104, 'Ocu', 'milkshake coklat - Rp. 1.200\r\nmilkshake coklat - Rp. 1.200', 2400.00, '2024-12-27 02:14:40', '2025-01-02 20:18:44', 'confirmed'),
(105, 'Panjul', 'crossaint - Rp. 15.000\r\ncrossaint - Rp. 15.000', 30000.00, '2024-12-27 02:18:01', '2024-12-27 02:18:12', 'confirmed'),
(107, 'Riski', 'milkshake coklat - Rp. 1.200\r\nnugget ayam - Rp. 15.000', 16200.00, '2025-01-07 03:30:21', '2025-01-07 03:30:49', 'confirmed'),
(108, 'Dinda', 'crossaint - Rp. 15.000', 15000.00, '2025-01-07 03:33:35', '2025-01-07 03:33:35', 'pending');

-- --------------------------------------------------------

--
-- Struktur dari tabel `roles`
--

CREATE TABLE `roles` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(50) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `roles`
--

INSERT INTO `roles` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'owner', NULL, NULL),
(2, 'pelanggan', NULL, NULL),
(3, 'kasir', '2025-12-10 07:00:50', '2025-12-10 07:00:50');

-- --------------------------------------------------------

--
-- Struktur dari tabel `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('Njz7BzZhM7a2uUB1myiLlSSpjmSZpHiIKjbtk6wG', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT0QyU25qTzdTT0RKWTBWMHhQcFNsamtyQVJ2bElTdFZHNHVkUEFLNSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJuZXciO2E6MDp7fXM6Mzoib2xkIjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9sb2dpbiI7fX0=', 1765810107);

-- --------------------------------------------------------

--
-- Struktur dari tabel `user`
--

CREATE TABLE `user` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `nama` varchar(255) DEFAULT NULL,
  `role_id` bigint(20) UNSIGNED DEFAULT NULL,
  `failed_attempts` int(11) NOT NULL DEFAULT 0,
  `locked_until` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `validasiPassword` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `last_activity` timestamp NULL DEFAULT NULL,
  `last_seen` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `user`
--

INSERT INTO `user` (`id`, `username`, `nama`, `role_id`, `failed_attempts`, `locked_until`, `password`, `validasiPassword`, `created_at`, `updated_at`, `last_activity`, `last_seen`) VALUES
(43, 'cilsad', 'cilsad', 1, 0, NULL, '$2y$12$f0lyW15At3gsF3aB.tbtgOCDMQWvPDfmtUzJKfiP3lw1rJDLzRKlO', 'admin', '2025-12-10 05:15:21', '2025-12-15 07:48:15', NULL, '2025-12-15 07:48:15'),
(50, 'kasir', 'kasir', 3, 0, NULL, '$2y$12$adM6uLXWHA9Oz.hQz9ksYOqlaCsUI.MKzz9a.xc8okTKP8XHr24lG', '123', '2025-12-10 07:31:45', '2025-12-12 00:10:23', NULL, '2025-12-12 00:10:23'),
(51, 'meja1', 'meja1', 2, 0, '2025-12-12 00:04:10', '$2y$12$itLvD9VuezURhqMI5uGbf.d6/3RLXoe1xNxUStxcuXunoQnMJxkbK', '123', '2025-12-10 07:32:00', '2025-12-11 23:59:10', NULL, '2025-12-10 09:01:42'),
(53, 'admin', NULL, 1, 0, '2025-12-11 21:08:58', '$2y$12$68DgtCXnBqdHEFg2oc5mBuRDP/fjzBlr6oKLBRTMJvqdYPxLpM4ve', 'admin', '2025-12-11 21:02:39', '2025-12-11 21:03:58', NULL, '2025-12-11 21:02:51'),
(54, 'meja2', NULL, 2, 0, NULL, '$2y$12$lFat5nj6.2dM/WIjt0.Bu.dUuUT/JBxBOeNiOu6MucoEdRz0NaFhu', '123', '2025-12-12 00:08:37', '2025-12-12 00:21:25', NULL, '2025-12-12 00:21:25');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`),
  ADD KEY `activity_logs_model_model_id_index` (`model`,`model_id`),
  ADD KEY `activity_logs_created_at_index` (`created_at`);

--
-- Indeks untuk tabel `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `laporan`
--
ALTER TABLE `laporan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `login_logs`
--
ALTER TABLE `login_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `login_logs_login_at_index` (`login_at`),
  ADD KEY `login_logs_user_id_index` (`user_id`),
  ADD KEY `login_logs_status_index` (`status`);

--
-- Indeks untuk tabel `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_kategori_id_foreign` (`kategori_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indeks untuk tabel `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`username`),
  ADD KEY `users_role_id_foreign` (`role_id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT untuk tabel `kategori`
--
ALTER TABLE `kategori`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `laporan`
--
ALTER TABLE `laporan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT untuk tabel `login_logs`
--
ALTER TABLE `login_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `menu`
--
ALTER TABLE `menu`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT untuk tabel `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=109;

--
-- AUTO_INCREMENT untuk tabel `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `user`
--
ALTER TABLE `user`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL;

--
-- Ketidakleluasaan untuk tabel `login_logs`
--
ALTER TABLE `login_logs`
  ADD CONSTRAINT `login_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `menu_kategori_id_foreign` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `user`
--
ALTER TABLE `user`
  ADD CONSTRAINT `users_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
