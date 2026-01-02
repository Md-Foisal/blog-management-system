-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 02, 2026 at 12:00 PM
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
-- Database: `blog-management-system`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookmarks`
--

CREATE TABLE `bookmarks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookmarks`
--

INSERT INTO `bookmarks` (`id`, `post_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(2, 1, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(3, 1, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(4, 2, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(5, 2, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(6, 3, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(7, 3, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(8, 3, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(9, 4, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(10, 4, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(11, 6, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(12, 8, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(13, 9, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(14, 10, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(15, 10, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(16, 11, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(17, 11, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(18, 12, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(19, 12, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(20, 13, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(21, 14, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(22, 15, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(23, 18, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(24, 19, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(25, 19, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(26, 19, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(27, 20, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(28, 20, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(29, 21, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01');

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
-- Table structure for table `comments`
--

CREATE TABLE `comments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `parent_id` bigint(20) UNSIGNED DEFAULT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `comments`
--

INSERT INTO `comments` (`id`, `post_id`, `user_id`, `parent_id`, `content`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(2, 1, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(3, 2, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(4, 2, 3, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(5, 2, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(6, 3, 2, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(7, 3, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(8, 6, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(9, 6, 2, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(10, 7, 2, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(11, 7, 3, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(12, 7, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(13, 8, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(14, 8, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(15, 11, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(16, 11, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(17, 11, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(18, 12, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(19, 12, 2, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(20, 12, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(21, 12, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(22, 13, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(23, 16, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(24, 17, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(25, 17, 2, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(26, 17, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(27, 18, 3, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(28, 18, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(29, 18, 5, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(30, 21, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(31, 21, 2, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(32, 21, 4, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(33, 22, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(34, 22, 3, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(35, 23, 1, NULL, 'Great post! Thanks for sharing your thoughts.', '2026-01-02 04:04:01', '2026-01-02 04:04:01');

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
-- Table structure for table `likes`
--

CREATE TABLE `likes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `likes`
--

INSERT INTO `likes` (`id`, `post_id`, `user_id`, `created_at`, `updated_at`) VALUES
(1, 1, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(2, 1, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(3, 1, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(4, 1, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(5, 2, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(6, 2, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(7, 2, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(8, 2, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(9, 2, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(10, 3, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(11, 3, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(12, 4, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(13, 4, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(14, 5, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(15, 5, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(16, 6, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(17, 7, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(18, 7, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(19, 7, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(20, 8, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(21, 8, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(22, 9, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(23, 9, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(24, 9, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(25, 10, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(26, 11, 2, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(27, 11, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(28, 11, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(29, 11, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(30, 12, 1, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(31, 12, 3, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(32, 12, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(33, 12, 5, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(34, 13, 4, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(35, 14, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(36, 14, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(37, 14, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(38, 15, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(39, 15, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(40, 15, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(41, 16, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(42, 16, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(43, 16, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(44, 16, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(45, 17, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(46, 17, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(47, 18, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(48, 19, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(49, 19, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(50, 19, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(51, 19, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(52, 20, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(53, 20, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(54, 20, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(55, 21, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(56, 21, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(57, 21, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(58, 21, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(59, 22, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(60, 22, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(61, 22, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(62, 23, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(63, 23, 5, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(64, 24, 1, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(65, 24, 2, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(66, 25, 3, '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(67, 25, 4, '2026-01-02 04:04:01', '2026-01-02 04:04:01');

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
(4, '2025_12_31_125258_create_personal_access_tokens_table', 1),
(5, '2025_12_31_125340_add_username_and_profile_picture_to_users_table', 1),
(6, '2025_12_31_125356_create_posts_table', 1),
(7, '2025_12_31_125411_create_tags_table', 1),
(8, '2025_12_31_125424_create_post_tag_table', 1),
(9, '2025_12_31_125439_create_comments_table', 1),
(10, '2025_12_31_125454_create_likes_table', 1),
(11, '2025_12_31_125508_create_bookmarks_table', 1);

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
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\User', 1, 'auth_token', '6d17459249eccae9260bd441bf46894b7baaade4ede46fbcb6ef0706f1fd983d', '[\"*\"]', '2026-01-02 04:07:58', NULL, '2026-01-02 04:06:37', '2026-01-02 04:07:58');

-- --------------------------------------------------------

--
-- Table structure for table `posts`
--

CREATE TABLE `posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `visibility` enum('public','private') NOT NULL DEFAULT 'public',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `posts`
--

INSERT INTO `posts` (`id`, `user_id`, `title`, `content`, `image`, `visibility`, `created_at`, `updated_at`) VALUES
(1, 1, 'Amazing Blog Post 1 by User 1', 'This is a sample content for post 1. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(2, 1, 'Amazing Blog Post 2 by User 1', 'This is a sample content for post 2. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(3, 1, 'Amazing Blog Post 3 by User 1', 'This is a sample content for post 3. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(4, 1, '[Private] Amazing Blog Post 4 by User 1', 'This is a sample content for post 4. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(5, 1, '[Private] Amazing Blog Post 5 by User 1', 'This is a sample content for post 5. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(6, 2, 'Amazing Blog Post 1 by User 2', 'This is a sample content for post 1. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(7, 2, 'Amazing Blog Post 2 by User 2', 'This is a sample content for post 2. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(8, 2, 'Amazing Blog Post 3 by User 2', 'This is a sample content for post 3. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(9, 2, '[Private] Amazing Blog Post 4 by User 2', 'This is a sample content for post 4. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(10, 2, '[Private] Amazing Blog Post 5 by User 2', 'This is a sample content for post 5. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(11, 3, 'Amazing Blog Post 1 by User 3', 'This is a sample content for post 1. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(12, 3, 'Amazing Blog Post 2 by User 3', 'This is a sample content for post 2. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(13, 3, 'Amazing Blog Post 3 by User 3', 'This is a sample content for post 3. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(14, 3, '[Private] Amazing Blog Post 4 by User 3', 'This is a sample content for post 4. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(15, 3, '[Private] Amazing Blog Post 5 by User 3', 'This is a sample content for post 5. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(16, 4, 'Amazing Blog Post 1 by User 4', 'This is a sample content for post 1. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(17, 4, 'Amazing Blog Post 2 by User 4', 'This is a sample content for post 2. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(18, 4, 'Amazing Blog Post 3 by User 4', 'This is a sample content for post 3. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(19, 4, '[Private] Amazing Blog Post 4 by User 4', 'This is a sample content for post 4. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(20, 4, '[Private] Amazing Blog Post 5 by User 4', 'This is a sample content for post 5. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(21, 5, 'Amazing Blog Post 1 by User 5', 'This is a sample content for post 1. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(22, 5, 'Amazing Blog Post 2 by User 5', 'This is a sample content for post 2. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(23, 5, 'Amazing Blog Post 3 by User 5', 'This is a sample content for post 3. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'public', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(24, 5, '[Private] Amazing Blog Post 4 by User 5', 'This is a sample content for post 4. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:01', '2026-01-02 04:04:01'),
(25, 5, '[Private] Amazing Blog Post 5 by User 5', 'This is a sample content for post 5. It covers various topics about modern web development. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. Lorem ipsum dolor sit amet. ', NULL, 'private', '2026-01-02 04:04:01', '2026-01-02 04:04:01');

-- --------------------------------------------------------

--
-- Table structure for table `post_tag`
--

CREATE TABLE `post_tag` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `post_id` bigint(20) UNSIGNED NOT NULL,
  `tag_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `post_tag`
--

INSERT INTO `post_tag` (`id`, `post_id`, `tag_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, NULL, NULL),
(2, 1, 3, NULL, NULL),
(3, 2, 2, NULL, NULL),
(4, 2, 5, NULL, NULL),
(5, 3, 1, NULL, NULL),
(6, 3, 7, NULL, NULL),
(7, 4, 1, NULL, NULL),
(8, 4, 3, NULL, NULL),
(9, 5, 1, NULL, NULL),
(10, 5, 3, NULL, NULL),
(11, 5, 4, NULL, NULL),
(12, 6, 1, NULL, NULL),
(13, 6, 2, NULL, NULL),
(14, 6, 6, NULL, NULL),
(15, 7, 3, NULL, NULL),
(16, 7, 7, NULL, NULL),
(17, 8, 2, NULL, NULL),
(18, 8, 7, NULL, NULL),
(19, 9, 2, NULL, NULL),
(20, 9, 4, NULL, NULL),
(21, 9, 7, NULL, NULL),
(22, 10, 1, NULL, NULL),
(23, 10, 2, NULL, NULL),
(24, 11, 1, NULL, NULL),
(25, 11, 2, NULL, NULL),
(26, 12, 2, NULL, NULL),
(27, 12, 5, NULL, NULL),
(28, 12, 6, NULL, NULL),
(29, 13, 3, NULL, NULL),
(30, 13, 6, NULL, NULL),
(31, 14, 3, NULL, NULL),
(32, 14, 4, NULL, NULL),
(33, 14, 6, NULL, NULL),
(34, 15, 4, NULL, NULL),
(35, 15, 5, NULL, NULL),
(36, 16, 3, NULL, NULL),
(37, 16, 5, NULL, NULL),
(38, 16, 6, NULL, NULL),
(39, 17, 4, NULL, NULL),
(40, 17, 5, NULL, NULL),
(41, 17, 7, NULL, NULL),
(42, 18, 1, NULL, NULL),
(43, 18, 2, NULL, NULL),
(44, 18, 3, NULL, NULL),
(45, 19, 1, NULL, NULL),
(46, 19, 3, NULL, NULL),
(47, 19, 6, NULL, NULL),
(48, 20, 1, NULL, NULL),
(49, 20, 3, NULL, NULL),
(50, 21, 3, NULL, NULL),
(51, 21, 5, NULL, NULL),
(52, 22, 1, NULL, NULL),
(53, 22, 2, NULL, NULL),
(54, 23, 3, NULL, NULL),
(55, 23, 5, NULL, NULL),
(56, 24, 2, NULL, NULL),
(57, 24, 5, NULL, NULL),
(58, 25, 2, NULL, NULL),
(59, 25, 4, NULL, NULL),
(60, 25, 7, NULL, NULL);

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
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tags`
--

INSERT INTO `tags` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Laravel', '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(2, 'VueJS', '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(3, 'PHP', '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(4, 'Tailwind', '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(5, 'JavaScript', '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(6, 'Coding', '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(7, 'WebDev', '2026-01-02 04:03:58', '2026-01-02 04:03:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `username`, `profile_picture`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'User 1', 'user1', NULL, 'user1@example.com', NULL, '$2y$12$rSf7JZ2kJRBYi0d4eaJy5eRD6nD5k0vhUuX/1FCyy1uETMwewQFSW', NULL, '2026-01-02 04:03:58', '2026-01-02 04:03:58'),
(2, 'User 2', 'user2', NULL, 'user2@example.com', NULL, '$2y$12$mHdT95UUcSmBUBywojcUQOCm7rH1savAJ0Rp/ghJpu8D5iJD3R9Ra', NULL, '2026-01-02 04:03:59', '2026-01-02 04:03:59'),
(3, 'User 3', 'user3', NULL, 'user3@example.com', NULL, '$2y$12$lRxcWvZyxJdcnFMKNIiRceAf6D1v2f6h6Flb2LA/2D7n3e9yixnn2', NULL, '2026-01-02 04:03:59', '2026-01-02 04:03:59'),
(4, 'User 4', 'user4', NULL, 'user4@example.com', NULL, '$2y$12$uKaNGStqKpVkMzWNIphsJegciCB7ZpXdfWIJnditnmxEVY9oNfncK', NULL, '2026-01-02 04:04:00', '2026-01-02 04:04:00'),
(5, 'User 5', 'user5', NULL, 'user5@example.com', NULL, '$2y$12$YLUvj9HqL40VNCjd//kq.efYZQtSNFgnfXgX8q1lD0wZGyflMPP3G', NULL, '2026-01-02 04:04:00', '2026-01-02 04:04:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookmarks`
--
ALTER TABLE `bookmarks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bookmarks_post_id_user_id_unique` (`post_id`,`user_id`),
  ADD KEY `bookmarks_user_id_foreign` (`user_id`);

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
-- Indexes for table `comments`
--
ALTER TABLE `comments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `comments_post_id_foreign` (`post_id`),
  ADD KEY `comments_user_id_foreign` (`user_id`),
  ADD KEY `comments_parent_id_foreign` (`parent_id`);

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
-- Indexes for table `likes`
--
ALTER TABLE `likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `likes_post_id_user_id_unique` (`post_id`,`user_id`),
  ADD KEY `likes_user_id_foreign` (`user_id`);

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
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `posts_user_id_foreign` (`user_id`);

--
-- Indexes for table `post_tag`
--
ALTER TABLE `post_tag`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_tag_post_id_tag_id_unique` (`post_id`,`tag_id`),
  ADD KEY `post_tag_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tags_name_unique` (`name`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookmarks`
--
ALTER TABLE `bookmarks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `comments`
--
ALTER TABLE `comments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `likes`
--
ALTER TABLE `likes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `posts`
--
ALTER TABLE `posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `post_tag`
--
ALTER TABLE `post_tag`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookmarks`
--
ALTER TABLE `bookmarks`
  ADD CONSTRAINT `bookmarks_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookmarks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `comments`
--
ALTER TABLE `comments`
  ADD CONSTRAINT `comments_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `comments` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `comments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `likes`
--
ALTER TABLE `likes`
  ADD CONSTRAINT `likes_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `likes_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `post_tag`
--
ALTER TABLE `post_tag`
  ADD CONSTRAINT `post_tag_post_id_foreign` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `post_tag_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
