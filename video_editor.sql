-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 27, 2025 at 05:40 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `video_editor`
--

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
(1, 'video-rendering', '{\"uuid\":\"9a225ad1-83d6-4d9e-90e9-3cbf32c289ed\",\"displayName\":\"App\\\\Jobs\\\\RenderVideoJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":2,\"failOnTimeout\":false,\"backoff\":\"60,300,600\",\"timeout\":7200,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RenderVideoJob\",\"command\":\"O:23:\\\"App\\\\Jobs\\\\RenderVideoJob\\\":5:{s:10:\\\"\\u0000*\\u0000videoId\\\";i:4;s:9:\\\"\\u0000*\\u0000editId\\\";i:55;s:11:\\\"\\u0000*\\u0000exportId\\\";i:1;s:5:\\\"queue\\\";s:15:\\\"video-rendering\\\";s:5:\\\"delay\\\";O:25:\\\"Illuminate\\\\Support\\\\Carbon\\\":3:{s:4:\\\"date\\\";s:26:\\\"2025-12-27 09:55:01.888156\\\";s:13:\\\"timezone_type\\\";i:3;s:8:\\\"timezone\\\";s:3:\\\"UTC\\\";}}\"},\"createdAt\":1766829300,\"delay\":1}', 0, NULL, 1766829301, 1766829300),
(2, 'video-rendering', '{\"uuid\":\"43ba389f-aa1e-43bb-8a5d-65bef453f307\",\"displayName\":\"App\\\\Jobs\\\\RenderVideoJob\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":3,\"maxExceptions\":2,\"failOnTimeout\":false,\"backoff\":\"60,300,600\",\"timeout\":7200,\"retryUntil\":null,\"data\":{\"commandName\":\"App\\\\Jobs\\\\RenderVideoJob\",\"command\":\"O:23:\\\"App\\\\Jobs\\\\RenderVideoJob\\\":5:{s:10:\\\"\\u0000*\\u0000videoId\\\";i:4;s:9:\\\"\\u0000*\\u0000editId\\\";i:55;s:11:\\\"\\u0000*\\u0000exportId\\\";i:2;s:5:\\\"queue\\\";s:15:\\\"video-rendering\\\";s:5:\\\"delay\\\";O:25:\\\"Illuminate\\\\Support\\\\Carbon\\\":3:{s:4:\\\"date\\\";s:26:\\\"2025-12-27 09:59:02.047020\\\";s:13:\\\"timezone_type\\\";i:3;s:8:\\\"timezone\\\";s:3:\\\"UTC\\\";}}\"},\"createdAt\":1766829540,\"delay\":2}', 0, NULL, 1766829542, 1766829540);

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
(4, '2025_12_27_053804_create_videos_table', 2),
(5, '2025_12_27_053851_create_video_edits_table', 2),
(6, '2025_12_27_053930_create_video_exports_table', 2);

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

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('is2ABwlyHNpWRQcZyxcg1u14YIMuAjrCU7wyUen1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiQzk4VENCNk1zcUZtSVBiTzd0YVFENVNzS2ZOYzMxMXk3MmdYVDVheiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9leHBvcnRzLzMvc3RhdHVzIjtzOjU6InJvdXRlIjtzOjE0OiJleHBvcnRzLnN0YXR1cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1766852350),
('R65FJgOV2WVJXqEPUb9PGxIGva1oUALZ24JmORod', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiNFU5cFU3YkZWVUpib3ZoM21jb3ZrWG1ESU9hQ0dXUXk5WUhvem5KayI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6Mzg6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9leHBvcnRzLzQvc3RhdHVzIjtzOjU6InJvdXRlIjtzOjE0OiJleHBvcnRzLnN0YXR1cyI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1766853254);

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
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `videos`
--

CREATE TABLE `videos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `original_path` varchar(255) NOT NULL,
  `storage_path` varchar(255) NOT NULL,
  `duration` double NOT NULL DEFAULT 0,
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `aspect_ratio` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'uploaded',
  `mime_type` varchar(255) DEFAULT NULL,
  `size` bigint(20) DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `videos`
--

INSERT INTO `videos` (`id`, `original_name`, `original_path`, `storage_path`, `duration`, `width`, `height`, `aspect_ratio`, `status`, `mime_type`, `size`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 'otr-video1.mp4', 'videos/originals/1e180426-b1cd-42e8-9bdc-08c6f62bcfea_1766822499.mp4', 'videos/originals/1e180426-b1cd-42e8-9bdc-08c6f62bcfea_1766822499.mp4', 0, 1280, 720, '16:9', 'uploaded', 'video/mp4', 4452404, NULL, '2025-12-27 02:31:41', '2025-12-27 02:31:41'),
(2, 'otr-video1.mp4', 'videos/originals/10367b13-bb96-427b-9fe5-5b331337356a_1766823145.mp4', 'videos/originals/10367b13-bb96-427b-9fe5-5b331337356a_1766823145.mp4', 0, 1280, 720, '16:9', 'uploaded', 'video/mp4', 4452404, NULL, '2025-12-27 02:42:25', '2025-12-27 02:42:25'),
(3, 'otr-video1(1).mp4', 'videos/originals/63350e55-0ad3-40e6-8b21-4a2bd4fac163_1766823568.mp4', 'videos/originals/63350e55-0ad3-40e6-8b21-4a2bd4fac163_1766823568.mp4', 0, 1280, 720, '16:9', 'uploaded', 'video/mp4', 4097810, NULL, '2025-12-27 02:49:28', '2025-12-27 02:49:28'),
(4, 'otr-video1(1).mp4', 'videos/originals/a0c7d3ca-4374-4f83-ba03-62d3edd44b74_1766829151.mp4', 'videos/originals/a0c7d3ca-4374-4f83-ba03-62d3edd44b74_1766829151.mp4', 12.56, 1920, 1080, '16:9', 'uploaded', 'video/mp4', 4097810, NULL, '2025-12-27 04:22:33', '2025-12-27 04:22:33'),
(5, 'otr-video1(1).mp4', 'videos/originals/552a184c-c333-47a7-a241-b4cc2a4a0808_1766852120.mp4', 'videos/originals/552a184c-c333-47a7-a241-b4cc2a4a0808_1766852120.mp4', 12.56, 1920, 1080, '16:9', 'uploaded', 'video/mp4', 4097810, NULL, '2025-12-27 10:45:22', '2025-12-27 10:45:22'),
(6, 'otr-video1(1).mp4', 'videos/originals/93ea7a63-24f4-4cbb-883f-106056aa0cb1_1766853036.mp4', 'videos/originals/93ea7a63-24f4-4cbb-883f-106056aa0cb1_1766853036.mp4', 12.56, 1920, 1080, '16:9', 'uploaded', 'video/mp4', 4097810, NULL, '2025-12-27 11:00:37', '2025-12-27 11:00:37');

-- --------------------------------------------------------

--
-- Table structure for table `video_edits`
--

CREATE TABLE `video_edits` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `edit_data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`edit_data`)),
  `output_aspect_ratio` varchar(255) NOT NULL DEFAULT '16:9',
  `output_width` int(11) DEFAULT NULL,
  `output_height` int(11) DEFAULT NULL,
  `applied` tinyint(1) NOT NULL DEFAULT 0,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `video_edits`
--

INSERT INTO `video_edits` (`id`, `video_id`, `edit_data`, `output_aspect_ratio`, `output_width`, `output_height`, `applied`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 4, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:35', '2025-12-27 04:22:35'),
(2, 4, '{\"trim\":{\"start\":0.011650290726166133,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:57', '2025-12-27 04:22:57'),
(3, 4, '{\"trim\":{\"start\":0.023300132516834098,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:57', '2025-12-27 04:22:57'),
(4, 4, '{\"trim\":{\"start\":0.05825017713405178,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:58', '2025-12-27 04:22:58'),
(5, 4, '{\"trim\":{\"start\":0.06990041111754693,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:58', '2025-12-27 04:22:58'),
(6, 4, '{\"trim\":{\"start\":0.1048504190724574,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:59', '2025-12-27 04:22:59'),
(7, 4, '{\"trim\":{\"start\":0.17475032903418336,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:59', '2025-12-27 04:22:59'),
(8, 4, '{\"trim\":{\"start\":0.4776508094440625,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:22:59', '2025-12-27 04:22:59'),
(9, 4, '{\"trim\":{\"start\":0.8504522910099395,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:00', '2025-12-27 04:23:00'),
(10, 4, '{\"trim\":{\"start\":1.234902019001493,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:00', '2025-12-27 04:23:00'),
(11, 4, '{\"trim\":{\"start\":1.5145033079411607,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:01', '2025-12-27 04:23:01'),
(12, 4, '{\"trim\":{\"start\":1.6659537987240107,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:02', '2025-12-27 04:23:02'),
(13, 4, '{\"trim\":{\"start\":1.75915310252392,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:02', '2025-12-27 04:23:02'),
(14, 4, '{\"trim\":{\"start\":1.8290544913503968,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:02', '2025-12-27 04:23:02'),
(15, 4, '{\"trim\":{\"start\":1.8640033192284056,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:03', '2025-12-27 04:23:03'),
(16, 4, '{\"trim\":{\"start\":1.8873044339765175,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:04', '2025-12-27 04:23:04'),
(17, 4, '{\"trim\":{\"start\":1.8756531655414215,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:04', '2025-12-27 04:23:04'),
(18, 4, '{\"trim\":{\"start\":1.817403756211081,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:05', '2025-12-27 04:23:05'),
(19, 4, '{\"trim\":{\"start\":1.7941040635850485,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:05', '2025-12-27 04:23:05'),
(20, 4, '{\"trim\":{\"start\":1.7824538617415124,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:06', '2025-12-27 04:23:06'),
(21, 4, '{\"trim\":{\"start\":1.770803837663236,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:06', '2025-12-27 04:23:06'),
(22, 4, '{\"trim\":{\"start\":1.7475030784456436,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:07', '2025-12-27 04:23:07'),
(23, 4, '{\"trim\":{\"start\":1.7242039191153915,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:07', '2025-12-27 04:23:07'),
(24, 4, '{\"trim\":{\"start\":1.6776032895065067,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:08', '2025-12-27 04:23:08'),
(25, 4, '{\"trim\":{\"start\":1.6543037746457343,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:08', '2025-12-27 04:23:08'),
(26, 4, '{\"trim\":{\"start\":1.6310028376628822,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:09', '2025-12-27 04:23:09'),
(27, 4, '{\"trim\":{\"start\":1.5960538320196136,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:09', '2025-12-27 04:23:09'),
(28, 4, '{\"trim\":{\"start\":1.5727527172715012,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:09', '2025-12-27 04:23:09'),
(29, 4, '{\"trim\":{\"start\":1.5611034042542653,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:10', '2025-12-27 04:23:10'),
(30, 4, '{\"trim\":{\"start\":1.549453380175989,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:10', '2025-12-27 04:23:10'),
(31, 4, '{\"trim\":{\"start\":1.537803356097713,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:11', '2025-12-27 04:23:11'),
(32, 4, '{\"trim\":{\"start\":1.5145025968801205,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:11', '2025-12-27 04:23:11'),
(33, 4, '{\"trim\":{\"start\":1.5028532838628843,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:12', '2025-12-27 04:23:12'),
(34, 4, '{\"trim\":{\"start\":1.467902678332276,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:12', '2025-12-27 04:23:12'),
(35, 4, '{\"trim\":{\"start\":1.4329534949237475,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:13', '2025-12-27 04:23:13'),
(36, 4, '{\"trim\":{\"start\":1.386352687549603,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:13', '2025-12-27 04:23:13'),
(37, 4, '{\"trim\":{\"start\":1.3397525912364983,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:13', '2025-12-27 04:23:13'),
(38, 4, '{\"trim\":{\"start\":1.328102922688742,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:14', '2025-12-27 04:23:14'),
(39, 4, '{\"trim\":{\"start\":1.316452898610466,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:14', '2025-12-27 04:23:14'),
(40, 4, '{\"trim\":{\"start\":1.3048028745321898,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:15', '2025-12-27 04:23:15'),
(41, 4, '{\"trim\":{\"start\":1.2815021153145973,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:15', '2025-12-27 04:23:15'),
(42, 4, '{\"trim\":{\"start\":1.2582029559843453,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:16', '2025-12-27 04:23:16'),
(43, 4, '{\"trim\":{\"start\":1.246552754140809,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:16', '2025-12-27 04:23:16'),
(44, 4, '{\"trim\":{\"start\":1.2232519949232168,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:17', '2025-12-27 04:23:17'),
(45, 4, '{\"trim\":{\"start\":1.2116026819059806,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:17', '2025-12-27 04:23:17'),
(46, 4, '{\"trim\":{\"start\":1.1999526578277042,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:18', '2025-12-27 04:23:18'),
(47, 4, '{\"trim\":{\"start\":1.1999524800624446,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:18', '2025-12-27 04:23:18'),
(48, 4, '{\"trim\":{\"start\":3.071551,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:22', '2025-12-27 04:23:22'),
(49, 4, '{\"trim\":{\"start\":3.071551,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Your Text Here\",\"x\":50,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:23:33', '2025-12-27 04:23:33'),
(50, 4, '{\"trim\":{\"start\":3.071551,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":50,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f11e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:24:04', '2025-12-27 04:24:04'),
(51, 4, '{\"trim\":{\"start\":3.071551,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":58,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f11e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:24:09', '2025-12-27 04:24:09'),
(52, 4, '{\"trim\":{\"start\":3.071551,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":602,\"y\":1.19999,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f11e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:24:13', '2025-12-27 04:24:13'),
(53, 4, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":602,\"y\":1.19999,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f11e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 04:24:22', '2025-12-27 04:24:22'),
(54, 4, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":602,\"y\":1.19999,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f11e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 04:24:39', '2025-12-27 04:24:39'),
(55, 4, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766829213117,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":602,\"y\":1.19999,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f11e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"1:1\"}', '1:1', 1080, 1080, 0, NULL, '2025-12-27 04:24:41', '2025-12-27 04:24:41'),
(56, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:45:23', '2025-12-27 10:45:23'),
(57, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Your Text Here\",\"x\":50,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:45:34', '2025-12-27 10:45:34'),
(58, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:04', '2025-12-27 10:46:04'),
(59, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:12', '2025-12-27 10:46:12'),
(60, 5, '{\"trim\":{\"start\":0.02329969262603235,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:22', '2025-12-27 10:46:22'),
(61, 5, '{\"trim\":{\"start\":0.1165003050626796,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:22', '2025-12-27 10:46:22'),
(62, 5, '{\"trim\":{\"start\":0.2679504649177217,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:22', '2025-12-27 10:46:22'),
(63, 5, '{\"trim\":{\"start\":0.8621016040271756,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:23', '2025-12-27 10:46:23'),
(64, 5, '{\"trim\":{\"start\":1.2349030855930527,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:23', '2025-12-27 10:46:23'),
(65, 5, '{\"trim\":{\"start\":1.467903033862796,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:24', '2025-12-27 10:46:24'),
(66, 5, '{\"trim\":{\"start\":1.5378030005671928,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:24', '2025-12-27 10:46:24'),
(67, 5, '{\"trim\":{\"start\":1.561102870958485,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:25', '2025-12-27 10:46:25'),
(68, 5, '{\"trim\":{\"start\":1.5727530728020216,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:25', '2025-12-27 10:46:25'),
(69, 5, '{\"trim\":{\"start\":1.6892534913500428,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:26', '2025-12-27 10:46:26'),
(70, 5, '{\"trim\":{\"start\":1.8873044339765175,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:26', '2025-12-27 10:46:26'),
(71, 5, '{\"trim\":{\"start\":2.073704108167896,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:27', '2025-12-27 10:46:27'),
(72, 5, '{\"trim\":{\"start\":2.1669048340898858,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:27', '2025-12-27 10:46:27'),
(73, 5, '{\"trim\":{\"start\":2.190204171185398,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:28', '2025-12-27 10:46:28'),
(74, 5, '{\"trim\":{\"start\":2.201854373028934,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:28', '2025-12-27 10:46:28'),
(75, 5, '{\"trim\":{\"start\":2.260104671185575,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:29', '2025-12-27 10:46:29'),
(76, 5, '{\"trim\":{\"start\":2.295055098950923,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:29', '2025-12-27 10:46:29'),
(77, 5, '{\"trim\":{\"start\":2.3067045897334193,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:30', '2025-12-27 10:46:30'),
(78, 5, '{\"trim\":{\"start\":2.318354613811696,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:30', '2025-12-27 10:46:30'),
(79, 5, '{\"trim\":{\"start\":2.3300046378899717,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:31', '2025-12-27 10:46:31'),
(80, 5, '{\"trim\":{\"start\":2.3649552434205803,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:31', '2025-12-27 10:46:31'),
(81, 5, '{\"trim\":{\"start\":2.3999053156554084,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:31', '2025-12-27 10:46:31'),
(82, 5, '{\"trim\":{\"start\":2.4348544990639374,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:32', '2025-12-27 10:46:32'),
(83, 5, '{\"trim\":{\"start\":2.4581556138120493,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:32', '2025-12-27 10:46:32'),
(84, 5, '{\"trim\":{\"start\":2.4931046194553184,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:33', '2025-12-27 10:46:33'),
(85, 5, '{\"trim\":{\"start\":2.5164057342034303,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:34', '2025-12-27 10:46:34'),
(86, 5, '{\"trim\":{\"start\":2.5630045861597153,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:34', '2025-12-27 10:46:34'),
(87, 5, '{\"trim\":{\"start\":2.6096055712991197,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:35', '2025-12-27 10:46:35'),
(88, 5, '{\"trim\":{\"start\":2.7028059416905887,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:35', '2025-12-27 10:46:35'),
(89, 5, '{\"trim\":{\"start\":2.7727055528644655,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:36', '2025-12-27 10:46:36'),
(90, 5, '{\"trim\":{\"start\":2.865906278786455,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:36', '2025-12-27 10:46:36'),
(91, 5, '{\"trim\":{\"start\":2.924156043647316,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:37', '2025-12-27 10:46:37'),
(92, 5, '{\"trim\":{\"start\":2.9940560103517133,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:37', '2025-12-27 10:46:37'),
(93, 5, '{\"trim\":{\"start\":3.0872558474474023,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:38', '2025-12-27 10:46:38'),
(94, 5, '{\"trim\":{\"start\":3.1338566548215465,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:38', '2025-12-27 10:46:38'),
(95, 5, '{\"trim\":{\"start\":3.1804567511346513,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:39', '2025-12-27 10:46:39'),
(96, 5, '{\"trim\":{\"start\":3.2154070011347398,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:39', '2025-12-27 10:46:39'),
(97, 5, '{\"trim\":{\"start\":3.2969564586216333,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:40', '2025-12-27 10:46:40'),
(98, 5, '{\"trim\":{\"start\":3.3668567808565495,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:41', '2025-12-27 10:46:41'),
(99, 5, '{\"trim\":{\"start\":3.448407660465523,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:41', '2025-12-27 10:46:41'),
(100, 5, '{\"trim\":{\"start\":3.506657247561124,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:42', '2025-12-27 10:46:42'),
(101, 5, '{\"trim\":{\"start\":3.5532566328131887,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:42', '2025-12-27 10:46:42'),
(102, 5, '{\"trim\":{\"start\":3.623158199404925,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:43', '2025-12-27 10:46:43'),
(103, 5, '{\"trim\":{\"start\":3.658107027282934,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:43', '2025-12-27 10:46:43'),
(104, 5, '{\"trim\":{\"start\":3.681408142031046,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:44', '2025-12-27 10:46:44'),
(105, 5, '{\"trim\":{\"start\":3.7280069939873313,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:44', '2025-12-27 10:46:44'),
(106, 5, '{\"trim\":{\"start\":3.7629581328137194,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:45', '2025-12-27 10:46:45'),
(107, 5, '{\"trim\":{\"start\":3.7979082050485475,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:46', '2025-12-27 10:46:46'),
(108, 5, '{\"trim\":{\"start\":3.8445072347700924,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:46', '2025-12-27 10:46:46'),
(109, 5, '{\"trim\":{\"start\":3.879458373596481,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:47', '2025-12-27 10:46:47'),
(110, 5, '{\"trim\":{\"start\":3.8911078643789763,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:47', '2025-12-27 10:46:47'),
(111, 5, '{\"trim\":{\"start\":3.914408623596569,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:48', '2025-12-27 10:46:48'),
(112, 5, '{\"trim\":{\"start\":3.9610074755528544,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:48', '2025-12-27 10:46:48'),
(113, 5, '{\"trim\":{\"start\":3.995958614379242,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:49', '2025-12-27 10:46:49'),
(114, 5, '{\"trim\":{\"start\":4.065858225553119,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:49', '2025-12-27 10:46:49'),
(115, 5, '{\"trim\":{\"start\":4.1241085237097606,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:50', '2025-12-27 10:46:50'),
(116, 5, '{\"trim\":{\"start\":4.170708797788125,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:50', '2025-12-27 10:46:50'),
(117, 5, '{\"trim\":{\"start\":4.217308894101229,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:51', '2025-12-27 10:46:51'),
(118, 5, '{\"trim\":{\"start\":4.228958562648986,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:51', '2025-12-27 10:46:51'),
(119, 5, '{\"trim\":{\"start\":4.228958740414245,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:51', '2025-12-27 10:46:51'),
(120, 5, '{\"trim\":{\"start\":4.217308894101229,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:52', '2025-12-27 10:46:52'),
(121, 5, '{\"trim\":{\"start\":4.205658870022954,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:53', '2025-12-27 10:46:53'),
(122, 5, '{\"trim\":{\"start\":4.1940079571183775,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:53', '2025-12-27 10:46:53'),
(123, 5, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:54', '2025-12-27 10:46:54'),
(124, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"16:9\",\"format\":\"mp4\",\"quality\":\"medium\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 10:46:54', '2025-12-27 10:47:29'),
(125, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 10:48:53', '2025-12-27 10:48:53'),
(126, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 10:48:58', '2025-12-27 10:48:58'),
(127, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5},{\"id\":1766852347312,\"type\":\"text\",\"text\":\"Your Text Here\",\"x\":50,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 10:49:07', '2025-12-27 10:49:07'),
(128, 5, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[{\"id\":1766852133976,\"type\":\"text\",\"text\":\"Prashant Asne\",\"x\":592.4,\"y\":0.400002,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 10:49:10', '2025-12-27 10:49:10'),
(129, 6, '{\"trim\":{\"start\":0,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:00:39', '2025-12-27 11:00:39'),
(130, 6, '{\"trim\":{\"start\":0.03494998335219848,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:00', '2025-12-27 11:01:00'),
(131, 6, '{\"trim\":{\"start\":0.12815053150892772,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:01', '2025-12-27 11:01:01'),
(132, 6, '{\"trim\":{\"start\":0.11650020864280258,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:02', '2025-12-27 11:01:02'),
(133, 6, '{\"trim\":{\"start\":0.10485033772707443,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:03', '2025-12-27 11:01:03'),
(134, 6, '{\"trim\":{\"start\":0.20970043340897088,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:04', '2025-12-27 11:01:04'),
(135, 6, '{\"trim\":{\"start\":0.15145024873767204,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:05', '2025-12-27 11:01:05'),
(136, 6, '{\"trim\":{\"start\":0.4077509316222956,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:05', '2025-12-27 11:01:05'),
(137, 6, '{\"trim\":{\"start\":0.5359009298354434,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:06', '2025-12-27 11:01:06'),
(138, 6, '{\"trim\":{\"start\":0.5825013816790678,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:07', '2025-12-27 11:01:07'),
(139, 6, '{\"trim\":{\"start\":0.6058017853661403,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:08', '2025-12-27 11:01:08'),
(140, 6, '{\"trim\":{\"start\":0.6291009446963927,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:09', '2025-12-27 11:01:09'),
(141, 6, '{\"trim\":{\"start\":0.6407511465399288,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:10', '2025-12-27 11:01:10'),
(142, 6, '{\"trim\":{\"start\":0.6524011706182049,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:12', '2025-12-27 11:01:12'),
(143, 6, '{\"trim\":{\"start\":0.6757019298357971,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:13', '2025-12-27 11:01:13'),
(144, 6, '{\"trim\":{\"start\":0.6873512428530334,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:14', '2025-12-27 11:01:14'),
(145, 6, '{\"trim\":{\"start\":0.7106511132443257,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:15', '2025-12-27 11:01:15'),
(146, 6, '{\"trim\":{\"start\":0.7572517428532102,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:16', '2025-12-27 11:01:16'),
(147, 6, '{\"trim\":{\"start\":0.7689014114009665,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:17', '2025-12-27 11:01:17'),
(148, 6, '{\"trim\":{\"start\":0.8038520169315748,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:17', '2025-12-27 11:01:17'),
(149, 6, '{\"trim\":{\"start\":0.8271513540270873,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:18', '2025-12-27 11:01:18'),
(150, 6, '{\"trim\":{\"start\":0.8737519836359718,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:19', '2025-12-27 11:01:19'),
(151, 6, '{\"trim\":{\"start\":0.9203520799490765,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:20', '2025-12-27 11:01:20'),
(152, 6, '{\"trim\":{\"start\":0.9553023299491651,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:21', '2025-12-27 11:01:21'),
(153, 6, '{\"trim\":{\"start\":0.9786016670446773,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:22', '2025-12-27 11:01:22'),
(154, 6, '{\"trim\":{\"start\":1.0135524503405458,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:23', '2025-12-27 11:01:23'),
(155, 6, '{\"trim\":{\"start\":1.0485016337490742,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:24', '2025-12-27 11:01:24'),
(156, 6, '{\"trim\":{\"start\":1.0601520133578706,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:25', '2025-12-27 11:01:25'),
(157, 6, '{\"trim\":{\"start\":1.106752465201495,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:26', '2025-12-27 11:01:26'),
(158, 6, '{\"trim\":{\"start\":1.176652254140632,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:27', '2025-12-27 11:01:27'),
(159, 6, '{\"trim\":{\"start\":1.2931526726886535,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:28', '2025-12-27 11:01:28'),
(160, 6, '{\"trim\":{\"start\":1.3630535282193506,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:28', '2025-12-27 11:01:28'),
(161, 6, '{\"trim\":{\"start\":1.4096522024103753,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:29', '2025-12-27 11:01:29'),
(162, 6, '{\"trim\":{\"start\":1.5378038893934929,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:30', '2025-12-27 11:01:30'),
(163, 6, '{\"trim\":{\"start\":1.5494530246454692,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:31', '2025-12-27 11:01:31'),
(164, 6, '{\"trim\":{\"start\":1.6077033228021103,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:32', '2025-12-27 11:01:32'),
(165, 6, '{\"trim\":{\"start\":1.6892531358195233,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:32', '2025-12-27 11:01:32'),
(166, 6, '{\"trim\":{\"start\":1.8174035784458207,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:34', '2025-12-27 11:01:34'),
(167, 6, '{\"trim\":{\"start\":1.9455547321331585,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:35', '2025-12-27 11:01:35'),
(168, 6, '{\"trim\":{\"start\":2.015453987776515,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:36', '2025-12-27 11:01:36'),
(169, 6, '{\"trim\":{\"start\":2.0853541322461724,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:36', '2025-12-27 11:01:36'),
(170, 6, '{\"trim\":{\"start\":2.1436044304028132,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:38', '2025-12-27 11:01:38'),
(171, 6, '{\"trim\":{\"start\":2.2135043971072097,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:39', '2025-12-27 11:01:39'),
(172, 6, '{\"trim\":{\"start\":2.2368051563248024,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:40', '2025-12-27 11:01:40'),
(173, 6, '{\"trim\":{\"start\":2.3067045897334193,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:41', '2025-12-27 11:01:41'),
(174, 6, '{\"trim\":{\"start\":2.36495488789006,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:42', '2025-12-27 11:01:42'),
(175, 6, '{\"trim\":{\"start\":2.423205008281441,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:43', '2025-12-27 11:01:43'),
(176, 6, '{\"trim\":{\"start\":2.481455128672822,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:44', '2025-12-27 11:01:44'),
(177, 6, '{\"trim\":{\"start\":2.5164046676118703,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:45', '2025-12-27 11:01:45'),
(178, 6, '{\"trim\":{\"start\":2.5513556286729986,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:46', '2025-12-27 11:01:46'),
(179, 6, '{\"trim\":{\"start\":2.563005119455495,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:47', '2025-12-27 11:01:47'),
(180, 6, '{\"trim\":{\"start\":2.574655143533771,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:48', '2025-12-27 11:01:48'),
(181, 6, '{\"trim\":{\"start\":2.6096057490643796,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:50', '2025-12-27 11:01:50'),
(182, 6, '{\"trim\":{\"start\":2.6212552398468754,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:51', '2025-12-27 11:01:51'),
(183, 6, '{\"trim\":{\"start\":2.6911553843165326,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:52', '2025-12-27 11:01:52'),
(184, 6, '{\"trim\":{\"start\":2.702806297221109,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:54', '2025-12-27 11:01:54'),
(185, 6, '{\"trim\":{\"start\":2.726105278786101,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:55', '2025-12-27 11:01:55'),
(186, 6, '{\"trim\":{\"start\":2.7494053269426533,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:56', '2025-12-27 11:01:56'),
(187, 6, '{\"trim\":{\"start\":2.772706263925506,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:01:58', '2025-12-27 11:01:58'),
(188, 6, '{\"trim\":{\"start\":2.8076552695687744,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:00', '2025-12-27 11:02:00'),
(189, 6, '{\"trim\":{\"start\":2.854256076942919,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:01', '2025-12-27 11:02:01');
INSERT INTO `video_edits` (`id`, `video_id`, `edit_data`, `output_aspect_ratio`, `output_width`, `output_height`, `applied`, `user_id`, `created_at`, `updated_at`) VALUES
(190, 6, '{\"trim\":{\"start\":2.8892063269430075,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:03', '2025-12-27 11:02:03'),
(191, 6, '{\"trim\":{\"start\":2.91250566403852,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:04', '2025-12-27 11:02:04'),
(192, 6, '{\"trim\":{\"start\":2.947456447334388,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:06', '2025-12-27 11:02:06'),
(193, 6, '{\"trim\":{\"start\":3.1105566066649946,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:07', '2025-12-27 11:02:07'),
(194, 6, '{\"trim\":{\"start\":3.157155814151799,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:08', '2025-12-27 11:02:08'),
(195, 6, '{\"trim\":{\"start\":3.1921069529781874,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:09', '2025-12-27 11:02:09'),
(196, 6, '{\"trim\":{\"start\":3.2037564437606836,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:11', '2025-12-27 11:02:11'),
(197, 6, '{\"trim\":{\"start\":3.2154064678389602,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:12', '2025-12-27 11:02:12'),
(198, 6, '{\"trim\":{\"start\":3.2503570733695684,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:14', '2025-12-27 11:02:14'),
(199, 6, '{\"trim\":{\"start\":3.2853071456043965,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:15', '2025-12-27 11:02:15'),
(200, 6, '{\"trim\":{\"start\":3.308606482699909,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:16', '2025-12-27 11:02:16'),
(201, 6, '{\"trim\":{\"start\":3.3202566845434456,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:18', '2025-12-27 11:02:18'),
(202, 6, '{\"trim\":{\"start\":3.3319067086217213,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:19', '2025-12-27 11:02:19'),
(203, 6, '{\"trim\":{\"start\":3.343557621526298,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:19', '2025-12-27 11:02:19'),
(204, 6, '{\"trim\":{\"start\":3.3668566030912896,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:20', '2025-12-27 11:02:20'),
(205, 6, '{\"trim\":{\"start\":3.4018073863871576,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:21', '2025-12-27 11:02:21'),
(206, 6, '{\"trim\":{\"start\":3.460057151248019,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:22', '2025-12-27 11:02:22'),
(207, 6, '{\"trim\":{\"start\":3.5183072716394,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:23', '2025-12-27 11:02:23'),
(208, 6, '{\"trim\":{\"start\":3.541606964265432,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:24', '2025-12-27 11:02:24'),
(209, 6, '{\"trim\":{\"start\":3.5532571661089682,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:25', '2025-12-27 11:02:25'),
(210, 6, '{\"trim\":{\"start\":3.576557925326561,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:26', '2025-12-27 11:02:26'),
(211, 6, '{\"trim\":{\"start\":3.599857084656813,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:27', '2025-12-27 11:02:27'),
(212, 6, '{\"trim\":{\"start\":3.6581075605787134,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:28', '2025-12-27 11:02:28'),
(213, 6, '{\"trim\":{\"start\":3.7163576809700944,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:29', '2025-12-27 11:02:29'),
(214, 6, '{\"trim\":{\"start\":3.8561576143788887,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:30', '2025-12-27 11:02:30'),
(215, 6, '{\"trim\":{\"start\":3.961008364379154,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:31', '2025-12-27 11:02:31'),
(216, 6, '{\"trim\":{\"start\":4.077508427396655,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:32', '2025-12-27 11:02:32'),
(217, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:33', '2025-12-27 11:02:33'),
(218, 6, '{\"trim\":{\"start\":4.27555937002313,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:34', '2025-12-27 11:02:34'),
(219, 6, '{\"trim\":{\"start\":4.345458803431748,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:35', '2025-12-27 11:02:35'),
(220, 6, '{\"trim\":{\"start\":4.415358947901404,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:36', '2025-12-27 11:02:36'),
(221, 6, '{\"trim\":{\"start\":4.438658818292696,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:37', '2025-12-27 11:02:37'),
(222, 6, '{\"trim\":{\"start\":4.403709634884168,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:38', '2025-12-27 11:02:38'),
(223, 6, '{\"trim\":{\"start\":4.403709101588388,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:39', '2025-12-27 11:02:39'),
(224, 6, '{\"trim\":{\"start\":4.392059255275372,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:40', '2025-12-27 11:02:40'),
(225, 6, '{\"trim\":{\"start\":4.322158221979415,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:41', '2025-12-27 11:02:41'),
(226, 6, '{\"trim\":{\"start\":4.310509086727439,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:42', '2025-12-27 11:02:42'),
(227, 6, '{\"trim\":{\"start\":4.27555937002313,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:44', '2025-12-27 11:02:44'),
(228, 6, '{\"trim\":{\"start\":4.252258255275018,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:45', '2025-12-27 11:02:45'),
(229, 6, '{\"trim\":{\"start\":4.205658514492433,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:46', '2025-12-27 11:02:46'),
(230, 6, '{\"trim\":{\"start\":4.194008845944677,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:47', '2025-12-27 11:02:47'),
(231, 6, '{\"trim\":{\"start\":4.1823588218664005,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:48', '2025-12-27 11:02:48'),
(232, 6, '{\"trim\":{\"start\":4.170708797788125,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:49', '2025-12-27 11:02:49'),
(233, 6, '{\"trim\":{\"start\":4.159058773709848,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:51', '2025-12-27 11:02:51'),
(234, 6, '{\"trim\":{\"start\":4.147407860805273,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:52', '2025-12-27 11:02:52'),
(235, 6, '{\"trim\":{\"start\":4.12410887924028,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:52', '2025-12-27 11:02:52'),
(236, 6, '{\"trim\":{\"start\":4.112458677396744,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:53', '2025-12-27 11:02:53'),
(237, 6, '{\"trim\":{\"start\":4.100808653318468,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:54', '2025-12-27 11:02:54'),
(238, 6, '{\"trim\":{\"start\":4.135758014492256,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:55', '2025-12-27 11:02:55'),
(239, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:56', '2025-12-27 11:02:56'),
(240, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"16:9\"}', '16:9', 1920, 1080, 0, NULL, '2025-12-27 11:02:56', '2025-12-27 11:02:56'),
(241, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 11:02:57', '2025-12-27 11:02:57'),
(242, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"1:1\"}', '1:1', 1080, 1080, 0, NULL, '2025-12-27 11:02:58', '2025-12-27 11:02:58'),
(243, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 11:02:59', '2025-12-27 11:02:59'),
(244, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[{\"id\":1766853081611,\"type\":\"text\",\"text\":\"Your Text Here\",\"x\":50,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#ffffff\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 11:03:00', '2025-12-27 11:03:00'),
(245, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[{\"id\":1766853081611,\"type\":\"text\",\"text\":\"Hello Dear\",\"x\":50,\"y\":50,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f61e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 11:03:00', '2025-12-27 11:03:00'),
(246, 6, '{\"trim\":{\"start\":4.194008668179417,\"end\":12.56},\"overlays\":[{\"id\":1766853081611,\"type\":\"text\",\"text\":\"Hello Dear\",\"x\":602,\"y\":-1.5422363281336615e-5,\"width\":200,\"height\":100,\"fontSize\":24,\"color\":\"#f61e1e\",\"startTime\":0,\"duration\":5}],\"aspect_ratio\":\"9:16\",\"format\":\"mp4\",\"quality\":\"medium\"}', '9:16', 1080, 1920, 0, NULL, '2025-12-27 11:03:01', '2025-12-27 11:03:23');

-- --------------------------------------------------------

--
-- Table structure for table `video_exports`
--

CREATE TABLE `video_exports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `video_id` bigint(20) UNSIGNED NOT NULL,
  `video_edit_id` bigint(20) UNSIGNED DEFAULT NULL,
  `output_path` varchar(255) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `progress` int(11) NOT NULL DEFAULT 0,
  `format` varchar(255) NOT NULL DEFAULT 'mp4',
  `width` int(11) DEFAULT NULL,
  `height` int(11) DEFAULT NULL,
  `aspect_ratio` varchar(255) DEFAULT NULL,
  `error_message` text DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `video_exports`
--

INSERT INTO `video_exports` (`id`, `video_id`, `video_edit_id`, `output_path`, `status`, `progress`, `format`, `width`, `height`, `aspect_ratio`, `error_message`, `user_id`, `created_at`, `updated_at`, `completed_at`) VALUES
(1, 4, 55, NULL, 'pending', 0, 'mp4', 1080, 1080, '1:1', NULL, NULL, '2025-12-27 04:24:59', '2025-12-27 04:24:59', NULL),
(2, 4, 55, NULL, 'pending', 0, 'mp4', 1080, 1080, '1:1', NULL, NULL, '2025-12-27 04:29:00', '2025-12-27 04:29:00', NULL),
(3, 5, 124, 'videos/exports/3.mp4', 'completed', 100, 'mp4', 1920, 1080, '16:9', NULL, NULL, '2025-12-27 10:47:29', '2025-12-27 10:48:24', '2025-12-27 10:48:24'),
(4, 6, 246, 'videos/exports/4.mp4', 'completed', 100, 'mp4', 1080, 1920, '9:16', NULL, NULL, '2025-12-27 11:03:23', '2025-12-27 11:04:13', '2025-12-27 11:04:13');

--
-- Indexes for dumped tables
--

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `videos`
--
ALTER TABLE `videos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `videos_user_id_status_index` (`user_id`,`status`),
  ADD KEY `videos_created_at_index` (`created_at`);

--
-- Indexes for table `video_edits`
--
ALTER TABLE `video_edits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `video_edits_video_id_foreign` (`video_id`),
  ADD KEY `video_edits_user_id_foreign` (`user_id`);

--
-- Indexes for table `video_exports`
--
ALTER TABLE `video_exports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `video_exports_video_id_foreign` (`video_id`),
  ADD KEY `video_exports_video_edit_id_foreign` (`video_edit_id`),
  ADD KEY `video_exports_user_id_foreign` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `videos`
--
ALTER TABLE `videos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `video_edits`
--
ALTER TABLE `video_edits`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=247;

--
-- AUTO_INCREMENT for table `video_exports`
--
ALTER TABLE `video_exports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `videos`
--
ALTER TABLE `videos`
  ADD CONSTRAINT `videos_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `video_edits`
--
ALTER TABLE `video_edits`
  ADD CONSTRAINT `video_edits_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `video_edits_video_id_foreign` FOREIGN KEY (`video_id`) REFERENCES `videos` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `video_exports`
--
ALTER TABLE `video_exports`
  ADD CONSTRAINT `video_exports_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `video_exports_video_edit_id_foreign` FOREIGN KEY (`video_edit_id`) REFERENCES `video_edits` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `video_exports_video_id_foreign` FOREIGN KEY (`video_id`) REFERENCES `videos` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
