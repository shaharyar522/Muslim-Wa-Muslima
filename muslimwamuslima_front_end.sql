-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 08, 2025 at 10:34 AM
-- Server version: 8.0.31
-- PHP Version: 8.0.26

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `muslimwamuslima_front_end`
--

-- --------------------------------------------------------

--
-- Table structure for table `blocks`
--

DROP TABLE IF EXISTS `blocks`;
CREATE TABLE IF NOT EXISTS `blocks` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `block_by` bigint UNSIGNED NOT NULL,
  `block_user` bigint UNSIGNED NOT NULL,
  `remarks` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `blocks_block_by_foreign` (`block_by`),
  KEY `blocks_block_user_foreign` (`block_user`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blocks`
--

INSERT INTO `blocks` (`id`, `block_by`, `block_user`, `remarks`, `created_at`, `updated_at`) VALUES
(3, 4, 3, 'no remarks', '2025-05-08 10:28:15', '2025-05-08 10:28:15');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('muslimwamuslima_cache_aatifshehzad68@gmail.com|127.0.0.1', 'i:1;', 1746446140),
('muslimwamuslima_cache_aatifshehzad68@gmail.com|127.0.0.1:timer', 'i:1746446140;', 1746446140),
('muslimwamuslima_cache_adsfasdf@gmail.com|127.0.0.1', 'i:1;', 1746446215),
('muslimwamuslima_cache_adsfasdf@gmail.com|127.0.0.1:timer', 'i:1746446215;', 1746446215),
('muslimwamuslima_cache_asatifshehzad668@gmail.com|127.0.0.1', 'i:1;', 1746446351),
('muslimwamuslima_cache_asatifshehzad668@gmail.com|127.0.0.1:timer', 'i:1746446351;', 1746446351),
('muslimwamuslima_cache_asdf@gmail.com|127.0.0.1', 'i:1;', 1746445953),
('muslimwamuslima_cache_asdf@gmail.com|127.0.0.1:timer', 'i:1746445953;', 1746445953);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `chats`
--

DROP TABLE IF EXISTS `chats`;
CREATE TABLE IF NOT EXISTS `chats` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sender_id` bigint UNSIGNED NOT NULL,
  `receiver_id` bigint UNSIGNED NOT NULL,
  `friend_id` bigint UNSIGNED NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('sent','delivered','read') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sent',
  `sent_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `chats_sender_id_foreign` (`sender_id`),
  KEY `chats_receiver_id_foreign` (`receiver_id`),
  KEY `chats_friend_id_foreign` (`friend_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `chats`
--

INSERT INTO `chats` (`id`, `sender_id`, `receiver_id`, `friend_id`, `message`, `status`, `sent_at`, `created_at`, `updated_at`) VALUES
(1, 1, 3, 2, 'sscscscsc', 'sent', '2025-05-08 08:38:57', '2025-05-08 08:38:57', '2025-05-08 08:38:57'),
(2, 1, 3, 2, 'sscscscsc', 'sent', '2025-05-08 08:39:02', '2025-05-08 08:39:02', '2025-05-08 08:39:02'),
(3, 1, 3, 2, 'sscscc', 'sent', '2025-05-08 08:39:08', '2025-05-08 08:39:08', '2025-05-08 08:39:08'),
(4, 1, 3, 2, 'scscssca', 'sent', '2025-05-08 08:39:14', '2025-05-08 08:39:14', '2025-05-08 08:39:14'),
(5, 1, 3, 2, 'cscscsc', 'sent', '2025-05-08 08:39:20', '2025-05-08 08:39:20', '2025-05-08 08:39:20'),
(6, 1, 3, 2, 'scscscscscs', 'sent', '2025-05-08 08:39:26', '2025-05-08 08:39:26', '2025-05-08 08:39:26'),
(7, 1, 3, 2, 'cdcdcdcdc', 'sent', '2025-05-08 08:39:41', '2025-05-08 08:39:41', '2025-05-08 08:39:41'),
(8, 1, 3, 2, 'cdcdcdcd', 'sent', '2025-05-08 08:40:17', '2025-05-08 08:40:17', '2025-05-08 08:40:17'),
(9, 1, 3, 2, 'CSCSACSA', 'sent', '2025-05-08 08:45:17', '2025-05-08 08:45:17', '2025-05-08 08:45:17'),
(10, 1, 3, 2, 'cscsc', 'sent', '2025-05-08 09:10:09', '2025-05-08 09:10:09', '2025-05-08 09:10:09'),
(11, 3, 4, 5, 'hy', 'sent', '2025-05-08 09:34:57', '2025-05-08 09:34:57', '2025-05-08 09:34:57'),
(12, 4, 3, 5, 'how are you', 'sent', '2025-05-08 09:35:09', '2025-05-08 09:35:09', '2025-05-08 09:35:09'),
(13, 3, 4, 5, 'i am good how about you', 'sent', '2025-05-08 09:35:18', '2025-05-08 09:35:18', '2025-05-08 09:35:18'),
(14, 4, 3, 5, 'what is your hobby', 'sent', '2025-05-08 09:35:28', '2025-05-08 09:35:28', '2025-05-08 09:35:28');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `friends`
--

DROP TABLE IF EXISTS `friends`;
CREATE TABLE IF NOT EXISTS `friends` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `request_from` bigint UNSIGNED NOT NULL,
  `request_to` bigint UNSIGNED NOT NULL,
  `accept` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `report_status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `block` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `user_block` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `friends_request_from_foreign` (`request_from`),
  KEY `friends_request_to_foreign` (`request_to`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `friends`
--

INSERT INTO `friends` (`id`, `request_from`, `request_to`, `accept`, `report_status`, `block`, `user_block`, `created_at`, `updated_at`) VALUES
(1, 3, 2, '1', '0', '0', '0', '2025-05-07 04:45:41', '2025-05-07 04:46:21'),
(2, 3, 1, '1', '0', '0', '0', '2025-05-07 05:14:41', '2025-05-07 05:14:41'),
(5, 3, 4, '1', '0', '0', '0', '2025-05-08 09:34:32', '2025-05-08 09:34:39');

-- --------------------------------------------------------

--
-- Table structure for table `galleries`
--

DROP TABLE IF EXISTS `galleries`;
CREATE TABLE IF NOT EXISTS `galleries` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` bigint UNSIGNED NOT NULL,
  `image_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `block` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `galleries_user_id_foreign` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `galleries`
--

INSERT INTO `galleries` (`id`, `user_id`, `image_type`, `image_path`, `status`, `block`, `created_at`, `updated_at`) VALUES
(1, 1, 'profile', 'uploads/gallery/1746517515_6819be0bbe370.jpg', '1', '0', '2025-05-06 02:39:36', '2025-05-06 02:45:15'),
(2, 1, 'cover', 'uploads/gallery/1746517488_6819bdf01f75e.jpg', '1', '0', '2025-05-06 02:40:22', '2025-05-06 02:44:48'),
(3, 1, 'profile', 'uploads/gallery/1746517230_6819bcee05ebf.jpg', '1', '0', '2025-05-06 02:40:30', '2025-05-06 02:40:30'),
(4, 1, 'cover', 'uploads/gallery/1746517324_6819bd4c32977.jpg', '1', '0', '2025-05-06 02:42:04', '2025-05-06 02:42:04'),
(5, 1, 'gallery', 'uploads/gallery/1746517507_6819be03ef567.jpg', '1', '0', '2025-05-06 02:44:59', '2025-05-06 02:45:07'),
(6, 2, 'profile', 'uploads/gallery/1746526811_6819e25badbe4.jpg', '1', '0', '2025-05-06 05:20:11', '2025-05-06 05:20:11'),
(7, 3, 'profile', 'uploads/gallery/1746542995_681a219388278.jpg', '1', '0', '2025-05-06 09:49:55', '2025-05-06 09:49:55'),
(8, 3, 'cover', 'uploads/gallery/1746626213_681b66a581ade.jpg', '1', '0', '2025-05-07 13:56:53', '2025-05-07 13:56:53');

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_05_05_085327_create_galleries_table', 2),
(5, '2025_05_06_131541_create_friends_table', 3),
(6, '2025_05_07_093624_create_chats_table', 4),
(7, '2025_05_08_144812_create_blocks_table', 5);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('qSrNOBgnq2uotlSgTlHbSqaFAezGB5bepj2oMy0M', 4, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRG04dXVsWmo0M1VUMjgyeDhaVVBJRFVveGdjWjdKUUJkQnd3UGtoeSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9tZW1iZXJzIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6NDt9', 1746700095),
('U3HgQEHvnD7wF5RcUtzwC1gO1vkulYCaaOMh5320', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/135.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoicVdQSnowazRodlFDbUhHQXVMNkRWTXRFWlJVYXBlVFNxS1ZrNU11aiI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjk6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9tZW1iZXJzIjt9czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mzt9', 1746700380);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `gender` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `age` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birthday` datetime DEFAULT NULL,
  `relationship_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `looking_for` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `work_as` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `education` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `languages` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `interests` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `smoking` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `eye_color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `religion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cast` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `about_us` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `gender`, `age`, `country`, `city`, `birthday`, `relationship_status`, `looking_for`, `work_as`, `education`, `languages`, `interests`, `smoking`, `eye_color`, `religion`, `cast`, `about_us`) VALUES
(1, 'Aatif Shehzad', 'aatifshehzad668@gmail.com', NULL, '$2y$12$nDkfp4eouIAQJNkDOCBkmekqafz5brXh2WhP1vd0sinvdhFS7RYoO', NULL, '2025-05-05 03:07:26', '2025-05-06 03:27:24', 'male', '29', 'pakistan', 'peshawar lahore', '2025-05-28 00:00:00', 'single', 'female', 'designer and developer', 'phd', '[\"urdu pashto punjabi\"]', 'Interested', 'yes', 'Brown white', 'hindu', 'Wahhabi', 'some information gggg'),
(2, 'muneeb khan', 'muneeb@gmail.com', NULL, '$2y$12$C9/eUGBCyg4OjvkR/l4tMO5ZhRvl9AEPC.sOXrTDViS4Ni.Or1/um', NULL, '2025-05-06 05:19:41', '2025-05-06 05:20:32', 'male', '26', 'Pakistan', NULL, '2000-04-02 15:19:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'karina', 'zahidaustaz@gmail.com', NULL, '$2y$12$hSZomEYnPfGZQeRu86zu2.smEFKCz3/eaehjaJaq8bkgw5eC0iL3e', NULL, '2025-05-06 05:24:36', '2025-05-07 13:28:53', 'female', '24', 'pakistan', NULL, '2000-04-03 15:24:00', NULL, 'male', NULL, NULL, '[\"pashto urdu\"]', NULL, 'Yes', 'brwon', NULL, NULL, NULL),
(4, 'uzair', 'uzair@gmail.com', NULL, '$2y$12$zEBKRc58NS0zTxRi2b4pL.otdPjGrb6C1MSoeJKuExs25TjbI4af6', NULL, '2025-05-08 07:20:46', '2025-05-08 07:20:46', 'male', NULL, 'Pakistan', NULL, '2025-05-07 12:20:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blocks`
--
ALTER TABLE `blocks`
  ADD CONSTRAINT `blocks_block_by_foreign` FOREIGN KEY (`block_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blocks_block_user_foreign` FOREIGN KEY (`block_user`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `chats`
--
ALTER TABLE `chats`
  ADD CONSTRAINT `chats_friend_id_foreign` FOREIGN KEY (`friend_id`) REFERENCES `friends` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chats_receiver_id_foreign` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `chats_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `friends`
--
ALTER TABLE `friends`
  ADD CONSTRAINT `friends_request_from_foreign` FOREIGN KEY (`request_from`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `friends_request_to_foreign` FOREIGN KEY (`request_to`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `galleries`
--
ALTER TABLE `galleries`
  ADD CONSTRAINT `galleries_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
