-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 29, 2025 at 06:20 PM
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
-- Database: `ecommerce2024`
--

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `phone` varchar(255) NOT NULL,
  `province_id` int(11) NOT NULL,
  `province_name` varchar(255) NOT NULL,
  `district_id` int(11) NOT NULL,
  `district_name` varchar(255) NOT NULL,
  `ward_id` int(11) NOT NULL,
  `ward_name` varchar(255) NOT NULL,
  `street_address` text NOT NULL,
  `postal_code` varchar(255) DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT 0,
  `note` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `user_id`, `full_name`, `phone`, `province_id`, `province_name`, `district_id`, `district_name`, `ward_id`, `ward_name`, `street_address`, `postal_code`, `is_default`, `note`, `created_at`, `updated_at`) VALUES
(1, 3, 'Đào Văn Tâm', '0969859400', 1, 'Thành phố Hà Nội', 3, 'Quận Tây Hồ', 103, 'Phường Xuân La', '10c', NULL, 1, NULL, '2025-09-10 00:15:57', '2025-09-10 00:15:57');

-- --------------------------------------------------------

--
-- Table structure for table `answers`
--

CREATE TABLE `answers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `content` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `api_tokens`
--

CREATE TABLE `api_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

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
(2, 1, '2025-08-29 00:00:02', '2025-08-29 00:00:02'),
(3, 2, '2025-09-10 00:15:05', '2025-09-10 00:15:05'),
(4, 3, '2025-09-27 06:11:31', '2025-09-27 06:11:31');

-- --------------------------------------------------------

--
-- Table structure for table `cart_items`
--

CREATE TABLE `cart_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `cart_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `quantity` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cart_items`
--

INSERT INTO `cart_items` (`id`, `cart_id`, `product_id`, `quantity`, `created_at`, `updated_at`) VALUES
(6, 3, 2, 1, '2025-09-10 00:25:08', '2025-09-10 00:25:08'),
(7, 2, 2, 1, '2025-09-11 20:37:29', '2025-09-11 20:37:29');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'Máy hút mùi âm tủ', '2025-08-28 22:31:49', '2025-08-28 22:31:49'),
(2, 'Máy hút mùi kính cong', '2025-08-28 22:31:49', '2025-08-28 22:31:49'),
(3, 'Máy hút mùi đảo bếp', '2025-08-28 22:31:49', '2025-08-28 22:31:49'),
(4, 'Máy hút mùi ống khói', '2025-08-28 22:31:49', '2025-08-28 22:31:49'),
(5, 'Máy hút mùi mini', '2025-08-28 22:31:49', '2025-08-28 22:31:49'),
(6, 'Phụ kiện máy hút mùi', '2025-08-28 22:31:49', '2025-08-28 22:31:49');

-- --------------------------------------------------------

--
-- Table structure for table `faqs`
--

CREATE TABLE `faqs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `question` text NOT NULL,
  `answer` longtext NOT NULL,
  `is_visible` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faqs`
--

INSERT INTO `faqs` (`id`, `question`, `answer`, `is_visible`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Chính sách vận chuyển như thế nào?', '<p>Chúng tôi <strong>miễn phí vận chuyển toàn quốc</strong> cho đơn hàng từ 5.000.000 VNĐ. Thời gian giao hàng dự kiến từ 2-5 ngày làm việc tùy khu vực.</p>', 1, 1, '2025-09-10 00:52:19', '2025-09-10 00:52:19'),
(2, 'Sản phẩm được bảo hành bao lâu?', '<p>Tất cả máy hút mùi đều được <strong>bảo hành 5 năm chính hãng</strong>. Vui lòng giữ hóa đơn/phiếu bảo hành để được hỗ trợ tốt nhất.</p>', 1, 2, '2025-09-10 00:52:19', '2025-09-10 00:52:19'),
(3, 'Làm sao để vệ sinh máy hút mùi đúng cách?', '<p>Vệ sinh lưới lọc 2 tuần/lần bằng nước ấm và xà phòng. Với máy dùng than hoạt tính, <strong>thay than lọc sau 6-12 tháng</strong> tùy mức sử dụng.</p>', 1, 3, '2025-09-10 00:52:19', '2025-09-10 00:52:19'),
(4, 'Có hỗ trợ lắp đặt tại nhà không?', '<p>Chúng tôi có <strong>dịch vụ lắp đặt tận nơi</strong> cho khách hàng tại các thành phố lớn. Phí lắp đặt được thông báo trước khi tiến hành.</p>', 1, 4, '2025-09-10 00:52:19', '2025-09-10 00:52:19');

-- --------------------------------------------------------

--
-- Table structure for table `favorites`
--

CREATE TABLE `favorites` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `favorites`
--

INSERT INTO `favorites` (`id`, `user_id`, `product_id`, `created_at`, `updated_at`) VALUES
(9, 3, 2, '2025-09-27 06:38:10', '2025-09-27 06:38:10'),
(11, 3, 1, '2025-09-29 08:48:17', '2025-09-29 08:48:17');

-- --------------------------------------------------------

--
-- Table structure for table `inventory_transactions`
--

CREATE TABLE `inventory_transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `type` enum('in','out') NOT NULL,
  `quantity` int(11) NOT NULL,
  `quantity_before` int(11) NOT NULL,
  `quantity_after` int(11) NOT NULL,
  `notes` text DEFAULT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `order_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `inventory_transactions`
--

INSERT INTO `inventory_transactions` (`id`, `product_id`, `type`, `quantity`, `quantity_before`, `quantity_after`, `notes`, `user_id`, `order_id`, `created_at`, `updated_at`) VALUES
(1, 1, 'in', 15, 0, 15, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:09', '2025-09-03 21:02:09'),
(2, 1, 'in', 15, 0, 15, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(3, 1, 'out', 1, 16, 15, 'Xuất hàng cho đơn hàng #ORD-20250904-68B9007ED2BA4', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(4, 2, 'in', 12, 0, 12, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(5, 3, 'in', 18, 0, 18, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(6, 4, 'in', 10, 0, 10, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(7, 5, 'in', 14, 0, 14, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(8, 6, 'in', 16, 0, 16, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(9, 7, 'in', 8, 0, 8, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(10, 8, 'in', 12, 0, 12, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(11, 9, 'in', 15, 0, 15, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(12, 10, 'in', 6, 0, 6, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(13, 11, 'in', 8, 0, 8, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(14, 12, 'in', 10, 0, 10, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(15, 13, 'in', 25, 0, 25, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(16, 14, 'in', 30, 0, 30, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(17, 15, 'in', 28, 0, 28, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(18, 16, 'in', 100, 0, 100, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(19, 17, 'in', 80, 0, 80, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(20, 18, 'in', 60, 0, 60, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(21, 19, 'in', 45, 0, 45, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(22, 20, 'in', 35, 0, 35, 'Nhập hàng ban đầu', 1, NULL, '2025-09-03 21:02:24', '2025-09-03 21:02:24'),
(23, 10, 'in', 10, 6, 16, NULL, 1, NULL, '2025-09-03 21:03:10', '2025-09-03 21:03:10'),
(24, 2, 'out', 1, 12, 11, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7E9E52C39D', 3, NULL, '2025-09-27 06:43:01', '2025-09-27 06:43:01'),
(25, 1, 'out', 1, 15, 14, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7E9E52C39D', 3, NULL, '2025-09-27 06:43:01', '2025-09-27 06:43:01'),
(26, 3, 'out', 1, 18, 17, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7E9E52C39D', 3, NULL, '2025-09-27 06:43:01', '2025-09-27 06:43:01'),
(27, 2, 'out', 1, 11, 10, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7E9FF293E6', 3, NULL, '2025-09-27 06:43:27', '2025-09-27 06:43:27'),
(28, 1, 'out', 1, 14, 13, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7E9FF293E6', 3, NULL, '2025-09-27 06:43:27', '2025-09-27 06:43:27'),
(29, 3, 'out', 1, 17, 16, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7E9FF293E6', 3, NULL, '2025-09-27 06:43:27', '2025-09-27 06:43:27'),
(30, 2, 'out', 1, 10, 9, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7EBC5EBB3D', 3, NULL, '2025-09-27 06:51:01', '2025-09-27 06:51:01'),
(31, 2, 'out', 1, 9, 8, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7ECE5C53EE', 3, NULL, '2025-09-27 06:55:49', '2025-09-27 06:55:49'),
(32, 2, 'out', 1, 8, 7, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7ED1881A36', 3, NULL, '2025-09-27 06:56:40', '2025-09-27 06:56:40'),
(33, 2, 'out', 1, 7, 6, 'Xuất hàng cho đơn hàng #ORD-20250927-68D7FB6DB4A4A', 3, NULL, '2025-09-27 07:57:49', '2025-09-27 07:57:49'),
(34, 2, 'out', 1, 6, 5, 'Xuất hàng cho đơn hàng #ORD-20250927-68D802C309C2A', 3, 8, '2025-09-27 08:30:34', '2025-09-27 08:30:34'),
(35, 21, 'out', 1, 15, 14, 'Xuất hàng cho đơn hàng #ORD-20250928-2PPUNTA0', 3, 9, '2025-09-28 00:46:43', '2025-09-28 00:46:43'),
(36, 22, 'out', 1, 12, 11, 'Xuất hàng cho đơn hàng #ORD-20250928-2PPUNTA0', 3, 9, '2025-09-28 00:46:43', '2025-09-28 00:46:43'),
(37, 23, 'out', 1, 18, 17, 'Xuất hàng cho đơn hàng #ORD-20250928-2PPUNTA0', 3, 9, '2025-09-28 00:46:43', '2025-09-28 00:46:43'),
(38, 21, 'out', 1, 14, 13, 'Xuất hàng cho đơn hàng #ORD-20250929-68DA7CCD855AB', 3, 12, '2025-09-29 05:34:21', '2025-09-29 05:34:21'),
(39, 1, 'in', 10, 13, 23, 'Nhập bổ sung', 3, NULL, '2025-09-29 08:15:09', '2025-09-29 08:15:09'),
(40, 1, 'out', 1, 23, 22, 'Xuất hàng cho đơn hàng #ORD-20250929-GIQLAB4O', 3, 13, '2025-09-29 08:34:37', '2025-09-29 08:34:37'),
(41, 1, 'out', 1, 22, 21, 'Xuất hàng cho đơn hàng #ORD-20250929-BZRLOGUP', 3, 14, '2025-09-29 08:44:14', '2025-09-29 08:44:14'),
(42, 21, 'out', 1, 13, 12, 'Xuất hàng cho đơn hàng #ORD-20250929-RKIS9KBB', 3, 15, '2025-09-29 08:56:55', '2025-09-29 08:56:55'),
(43, 21, 'in', 1, 12, 13, 'add stock', 3, NULL, '2025-09-29 08:57:02', '2025-09-29 08:57:02'),
(44, 21, 'out', 1, 13, 12, 'Xuất hàng cho đơn hàng #ORD-20250929-AZY8T6OC', 3, 16, '2025-09-29 08:57:49', '2025-09-29 08:57:49'),
(45, 21, 'in', 1, 12, 13, 'add stock', 3, NULL, '2025-09-29 08:57:55', '2025-09-29 08:57:55'),
(46, 21, 'out', 1, 13, 12, 'Xuất hàng cho đơn hàng #ORD-20250929-RYC2TF5C', 3, 17, '2025-09-29 09:00:47', '2025-09-29 09:00:47'),
(47, 21, 'out', 1, 12, 11, 'Xuất hàng cho đơn hàng #ORD-20250929-AG2E6YHV', 3, 18, '2025-09-29 09:01:39', '2025-09-29 09:01:39'),
(48, 21, 'in', 1, 11, 12, 'add stock', 3, NULL, '2025-09-29 09:01:46', '2025-09-29 09:01:46'),
(49, 21, 'out', 1, 12, 11, 'Xuất hàng cho đơn hàng #ORD-20250929-J12CFVND', 3, 19, '2025-09-29 09:08:03', '2025-09-29 09:08:03'),
(50, 21, 'in', 1, 11, 12, 'add stock', 3, NULL, '2025-09-29 09:08:12', '2025-09-29 09:08:12'),
(51, 21, 'out', 1, 12, 11, 'Xuất hàng cho đơn hàng #ORD-20250929-LQJ5SC3T', 3, 20, '2025-09-29 09:12:40', '2025-09-29 09:12:40'),
(52, 21, 'in', 1, 11, 12, 'add stock', 3, NULL, '2025-09-29 09:12:46', '2025-09-29 09:12:46'),
(53, 21, 'out', 1, 12, 11, 'Xuất hàng cho đơn hàng #ORD-20250929-QJZKXPER', 3, 21, '2025-09-29 09:18:39', '2025-09-29 09:18:39'),
(54, 21, 'in', 1, 11, 12, 'add stock', 3, NULL, '2025-09-29 09:18:42', '2025-09-29 09:18:42');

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
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `sender_id` bigint(20) UNSIGNED NOT NULL,
  `receiver_id` bigint(20) UNSIGNED NOT NULL,
  `sender_type` enum('user','admin') NOT NULL,
  `receiver_type` enum('user','admin') NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `messages`
--

INSERT INTO `messages` (`id`, `sender_id`, `receiver_id`, `sender_type`, `receiver_type`, `message`, `is_read`, `read_at`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 'admin', 'admin', 'Xin chào', 0, NULL, '2025-09-29 08:13:27', '2025-09-29 08:13:27'),
(2, 3, 3, 'admin', 'admin', 'Ping', 0, NULL, '2025-09-29 08:57:05', '2025-09-29 08:57:05'),
(3, 3, 3, 'admin', 'admin', 'Ping', 0, NULL, '2025-09-29 08:57:57', '2025-09-29 08:57:57'),
(4, 3, 3, 'admin', 'admin', 'Ping', 0, NULL, '2025-09-29 09:01:49', '2025-09-29 09:01:49'),
(5, 3, 3, 'admin', 'admin', 'Ping', 0, NULL, '2025-09-29 09:08:14', '2025-09-29 09:08:14'),
(6, 3, 3, 'admin', 'admin', 'Ping', 0, NULL, '2025-09-29 09:12:49', '2025-09-29 09:12:49'),
(7, 3, 3, 'admin', 'admin', 'Ping', 0, NULL, '2025-09-29 09:18:43', '2025-09-29 09:18:43');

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
(1, '2025_01_20_000000_create_orders_table', 1),
(2, '2025_01_20_000001_create_order_items_table', 1),
(3, '2025_08_16_025848_create_categories_table', 1),
(4, '2025_08_16_025850_create_products_table', 1),
(5, '2025_08_16_030206_create_sessions_table', 1),
(6, '2025_08_16_030208_create_cache_table', 1),
(7, '2025_08_16_030210_create_jobs_table', 1),
(8, '2025_08_22_020240_create_users_table', 1),
(9, '2025_08_22_023639_add_image_to_products_table', 1),
(10, '2025_08_23_023253_add_email_verification_to_users_table', 1),
(11, '2025_08_25_000500_create_carts_table', 1),
(12, '2025_08_25_000510_create_cart_items_table', 1),
(13, '2025_08_26_033610_create_news_table', 1),
(14, '2025_08_26_100000_create_product_details_table', 1),
(15, '2025_08_29_020318_create_addresses_table', 1),
(16, '2025_08_29_023433_update_orders_table_structure', 1),
(17, '2025_08_29_023457_update_order_items_table_structure', 1),
(18, '2025_08_29_023648_add_payment_fields_to_orders_table', 1),
(19, '2025_08_29_023721_restructure_orders_table_for_new_schema', 1),
(20, '2025_08_29_024105_update_order_items_table_structure', 1),
(21, '2025_08_29_025529_add_notes_to_orders_table', 1),
(22, '2025_08_29_051950_update_addresses_table_for_api_provinces', 1),
(23, '2025_08_29_052155_update_orders_table_for_user_tracking', 1),
(24, '2025_08_29_052220_create_order_history_table', 1),
(27, '2025_08_29_053959_update_addresses_table_for_api_provinces_new', 2),
(28, '2025_08_29_054031_update_orders_table_for_new_structure', 2),
(29, '2025_09_04_022441_create_reviews_table', 3),
(30, '2025_09_04_035759_create_inventory_transactions_table', 4),
(31, '2025_09_10_074803_create_faqs_table', 5),
(32, '2025_01_15_000000_create_questions_answers_table', 6),
(33, '2025_01_15_000002_create_questions_and_answers_tables', 6),
(34, '2025_01_15_000003_add_category_to_questions_table', 6),
(35, '2025_01_15_000005_add_category_to_questions_table', 6),
(36, '2025_09_12_040359_create_payment_methods_table', 6),
(37, '2025_09_12_041700_update_orders_payment_method_enum', 6),
(38, '2025_09_13_030954_add_profile_fields_to_users_table', 6),
(39, '2025_09_18_034921_add_social_ids_to_users_table', 6),
(40, '2025_09_18_043333_add_momo_fields_to_orders_table', 6),
(41, '2025_09_18_173123_remove_qr_code_from_payment_method_enum', 6),
(42, '2025_09_18_173242_drop_payment_methods_table', 6),
(43, '2025_09_18_174235_create_favorites_table', 6),
(44, '2025_09_18_181242_create_messages_table', 6),
(45, '2025_09_20_023627_add_password_set_to_users_table', 6),
(46, '2025_09_20_024035_add_waiting_payment_status_to_orders_table', 6),
(47, '2025_09_20_025835_add_images_to_reviews_table', 6),
(48, '2025_09_27_021300_update_order_history_table_structure', 6),
(49, '2025_09_27_021315_add_shipping_ward_code_to_orders_table', 6),
(50, '2025_09_27_021832_add_order_code_to_orders_table', 6),
(51, '2025_09_27_155409_create_api_tokens_table', 7),
(52, '2025_09_27_155534_add_api_token_to_users_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `excerpt` text NOT NULL,
  `content` longtext NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `category` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL DEFAULT 'Admin',
  `is_featured` tinyint(1) NOT NULL DEFAULT 0,
  `is_published` tinyint(1) NOT NULL DEFAULT 1,
  `views` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `slug`, `excerpt`, `content`, `image`, `category`, `author`, `is_featured`, `is_published`, `views`, `created_at`, `updated_at`) VALUES
(1, 'Xu Hướng Máy Hút Mùi 2025', 'xu-huong-may-hut-mui-2025', 'Khám phá những xu hướng mới nhất trong thiết kế và công nghệ máy hút mùi cho căn bếp hiện đại năm 2025.', '<h2>Xu Hướng Thiết Kế 2025</h2>\r\n<p>Năm 2025 mang đến những xu hướng thiết kế m&aacute;y h&uacute;t m&ugrave;i ho&agrave;n to&agrave;n mới, tập trung v&agrave;o t&iacute;nh thẩm mỹ v&agrave; hiệu quả sử dụng.</p>\r\n<h3>1. Thiết Kế Tối Giản</h3>\r\n<p>Xu hướng thiết kế tối giản tiếp tục thống trị thị trường với những đường n&eacute;t sạch sẽ, m&agrave;u sắc trung t&iacute;nh v&agrave; kiểu d&aacute;ng hiện đại.</p>\r\n<h3>2. C&ocirc;ng Nghệ Th&ocirc;ng Minh</h3>\r\n<p>C&aacute;c d&ograve;ng m&aacute;y h&uacute;t m&ugrave;i mới được t&iacute;ch hợp c&ocirc;ng nghệ IoT, cho ph&eacute;p điều khiển từ xa qua smartphone v&agrave; tự động điều chỉnh tốc độ h&uacute;t.</p>\r\n<h3>3. Tiết Kiệm Năng Lượng</h3>\r\n<p>Với c&ocirc;ng nghệ inverter ti&ecirc;n tiến, m&aacute;y h&uacute;t m&ugrave;i 2025 tiết kiệm điện năng l&ecirc;n đến 40% so với c&aacute;c d&ograve;ng cũ.</p>\r\n<h3>4. Vật Liệu Cao Cấp</h3>\r\n<p>Sử dụng th&eacute;p kh&ocirc;ng gỉ 304, k&iacute;nh cường lực v&agrave; c&aacute;c vật liệu chống b&aacute;m d&iacute;nh gi&uacute;p dễ d&agrave;ng vệ sinh v&agrave; bảo tr&igrave;.</p>', 'news/WkQu7U1dPTc77E45lWFxzIsL0EsQCqUu5bcdX6U4.jpg', 'xu-hướng', 'Admin', 1, 1, 159, '2025-08-28 22:31:56', '2025-09-11 20:25:03'),
(2, 'Cách Bảo Trì Máy Hút Mùi', 'cach-bao-tri-may-hut-mui', 'Hướng dẫn chi tiết cách vệ sinh và bảo trì máy hút mùi để đảm bảo hiệu suất tối ưu và tuổi thọ lâu dài.', '<h2>Hướng Dẫn Bảo Tr&igrave; M&aacute;y H&uacute;t M&ugrave;i</h2>\r\n<p>Việc bảo tr&igrave; định kỳ m&aacute;y h&uacute;t m&ugrave;i kh&ocirc;ng chỉ gi&uacute;p tăng tuổi thọ sản phẩm m&agrave; c&ograve;n đảm bảo hiệu suất hoạt động tối ưu.</p>\r\n<h3>1. Vệ Sinh Bộ Lọc</h3>\r\n<p><strong>Tần suất:</strong> Mỗi th&aacute;ng 1 lần</p>\r\n<ul>\r\n<li>Th&aacute;o bộ lọc khỏi m&aacute;y</li>\r\n<li>Ng&acirc;m trong nước ấm với x&agrave; ph&ograve;ng</li>\r\n<li>Chải nhẹ bằng b&agrave;n chải mềm</li>\r\n<li>Rửa sạch v&agrave; để kh&ocirc; ho&agrave;n to&agrave;n</li>\r\n</ul>\r\n<h3>2. Vệ Sinh Th&acirc;n M&aacute;y</h3>\r\n<p><strong>Tần suất:</strong> Mỗi tuần 1 lần</p>\r\n<ul>\r\n<li>D&ugrave;ng khăn ẩm lau bề mặt ngo&agrave;i</li>\r\n<li>Tr&aacute;nh sử dụng h&oacute;a chất mạnh</li>\r\n<li>Lau kh&ocirc; bằng khăn mềm</li>\r\n</ul>\r\n<h3>3. Kiểm Tra Định Kỳ</h3>\r\n<p><strong>Tần suất:</strong> Mỗi 6 th&aacute;ng</p>\r\n<ul>\r\n<li>Kiểm tra d&acirc;y điện v&agrave; ổ cắm</li>\r\n<li>L&agrave;m sạch quạt gi&oacute;</li>\r\n<li>Kiểm tra độ rung v&agrave; tiếng ồn</li>\r\n</ul>', 'news/nYcelZdFgtf8UjGPbyCfyZ5ZPNfg9vos2kjiiN43.jpg', 'hướng-dẫn', 'Admin', 1, 1, 93, '2025-08-28 22:31:56', '2025-09-10 01:58:57'),
(3, 'Khuyến Mãi Tết Nguyên Đán', 'khuyen-mai-tet-nguyen-dan', 'Chương trình khuyến mãi đặc biệt nhân dịp Tết Nguyên Đán với nhiều ưu đãi hấp dẫn cho khách hàng.', '<h2>Chương Tr&igrave;nh Khuyến M&atilde;i Tết 2025</h2>\r\n<p>Nh&acirc;n dịp Tết Nguy&ecirc;n Đ&aacute;n, KitchenHood Pro mang đến chương tr&igrave;nh khuyến m&atilde;i đặc biệt với nhiều ưu đ&atilde;i hấp dẫn.</p>\r\n<h3>🎉 Ưu Đ&atilde;i Đặc Biệt</h3>\r\n<ul>\r\n<li><strong>Giảm gi&aacute; 30%</strong> cho tất cả sản phẩm m&aacute;y h&uacute;t m&ugrave;i</li>\r\n<li><strong>Miễn ph&iacute; vận chuyển</strong> to&agrave;n quốc</li>\r\n<li><strong>Tặng k&egrave;m bộ lọc</strong> trị gi&aacute; 500.000 VNĐ</li>\r\n<li><strong>Bảo h&agrave;nh mở rộng</strong> l&ecirc;n 7 năm</li>\r\n</ul>\r\n<h3>📅 Thời Gian &Aacute;p Dụng</h3>\r\n<p><strong>Từ ng&agrave;y:</strong> 15/01/2025<br><strong>Đến ng&agrave;y:</strong> 15/02/2025</p>\r\n<h3>🎁 Qu&agrave; Tặng Đặc Biệt</h3>\r\n<p>Kh&aacute;ch h&agrave;ng mua từ 2 sản phẩm trở l&ecirc;n sẽ được tặng th&ecirc;m:</p>\r\n<ul>\r\n<li>Bộ dụng cụ vệ sinh chuy&ecirc;n dụng</li>\r\n<li>G&oacute;i bảo tr&igrave; miễn ph&iacute; 1 năm</li>\r\n<li>Hướng dẫn sử dụng chi tiết</li>\r\n</ul>\r\n<h3>📞 Li&ecirc;n Hệ Ngay</h3>\r\n<p>Để được tư vấn v&agrave; đặt h&agrave;ng, vui l&ograve;ng li&ecirc;n hệ:</p>\r\n<ul>\r\n<li><strong>Hotline:</strong> 1900 1234</li>\r\n<li><strong>Email:</strong> sales@kitchenhoodpro.com</li>\r\n<li><strong>Website:</strong> www.kitchenhoodpro.com</li>\r\n</ul>', 'news/wXcFS1SowXTYEHp6gP2AAycKDs8rePhkZPnkA2ol.png', 'khuyến-mãi', 'Admin', 1, 1, 237, '2025-08-28 22:31:56', '2025-09-10 00:13:20'),
(4, 'Công Nghệ Lọc Không Khí Mới', 'cong-nghe-loc-khong-khi-moi', 'Khám phá công nghệ lọc không khí tiên tiến mới nhất được tích hợp trong các dòng máy hút mùi cao cấp hiện nay.', '<h2>C&ocirc;ng Nghệ Lọc Kh&ocirc;ng Kh&iacute; Ti&ecirc;n Tiến</h2>\r\n<p>C&ocirc;ng nghệ lọc kh&ocirc;ng kh&iacute; trong m&aacute;y h&uacute;t m&ugrave;i đ&atilde; c&oacute; những bước tiến vượt bậc, mang lại hiệu quả lọc sạch tối ưu.</p>\r\n<h3>1. Bộ Lọc HEPA</h3>\r\n<p>Bộ lọc HEPA (High Efficiency Particulate Air) c&oacute; khả năng lọc 99.97% c&aacute;c hạt bụi c&oacute; k&iacute;ch thước từ 0.3 micron trở l&ecirc;n.</p>\r\n<h3>2. C&ocirc;ng Nghệ Ion &Acirc;m</h3>\r\n<p>Ion &acirc;m gi&uacute;p trung h&ograve;a c&aacute;c chất độc hại trong kh&ocirc;ng kh&iacute;, tạo ra m&ocirc;i trường trong l&agrave;nh v&agrave; an to&agrave;n cho sức khỏe.</p>\r\n<h3>3. Bộ Lọc Than Hoạt T&iacute;nh</h3>\r\n<p>Than hoạt t&iacute;nh c&oacute; khả năng hấp thụ m&ugrave;i h&ocirc;i v&agrave; c&aacute;c chất hữu cơ bay hơi (VOC) hiệu quả.</p>\r\n<h3>4. C&ocirc;ng Nghệ UV-C</h3>\r\n<p>Tia UV-C c&oacute; khả năng ti&ecirc;u diệt vi khuẩn, virus v&agrave; nấm mốc, đảm bảo kh&ocirc;ng kh&iacute; sạch khuẩn.</p>\r\n<h3>5. Bộ Lọc Nano Silver</h3>\r\n<p>Nano Silver c&oacute; t&iacute;nh kh&aacute;ng khuẩn tự nhi&ecirc;n, gi&uacute;p ngăn chặn sự ph&aacute;t triển của vi khuẩn tr&ecirc;n bề mặt lọc.</p>', 'news/7Qdq6vOO1tM0aklLSXWSqFc9E0MPVIu0iESdkQJx.jpg', 'công-nghệ', 'Admin', 0, 1, 68, '2025-08-28 22:31:56', '2025-09-10 00:13:15'),
(5, 'Thiết Kế Nhà Bếp Hiện Đại', 'thiet-ke-nha-bep-hien-dai', 'Những xu hướng thiết kế nhà bếp hiện đại kết hợp với máy hút mùi để tạo nên không gian bếp hoàn hảo và tiện nghi.', '<h2>Xu Hướng Thiết Kế Nh&agrave; Bếp 2025</h2>\r\n<p>Thiết kế nh&agrave; bếp hiện đại kh&ocirc;ng chỉ đẹp mắt m&agrave; c&ograve;n phải thực dụng v&agrave; tiện nghi cho cuộc sống h&agrave;ng ng&agrave;y.</p>\r\n<h3>1. Phong C&aacute;ch Tối Giản</h3>\r\n<p>Thiết kế tối giản với đường n&eacute;t sạch sẽ, m&agrave;u sắc trung t&iacute;nh v&agrave; kh&ocirc;ng gian mở tạo cảm gi&aacute;c thoải m&aacute;i.</p>\r\n<h3>2. T&iacute;ch Hợp C&ocirc;ng Nghệ Th&ocirc;ng Minh</h3>\r\n<p>M&aacute;y h&uacute;t m&ugrave;i th&ocirc;ng minh được t&iacute;ch hợp v&agrave;o thiết kế tổng thể, c&oacute; thể điều khiển qua app hoặc giọng n&oacute;i.</p>\r\n<h3>3. Vật Liệu Cao Cấp</h3>\r\n<p>Sử dụng đ&aacute; granite, th&eacute;p kh&ocirc;ng gỉ v&agrave; gỗ tự nhi&ecirc;n tạo n&ecirc;n vẻ sang trọng v&agrave; bền bỉ.</p>\r\n<h3>4. &Aacute;nh S&aacute;ng Tự Nhi&ecirc;n</h3>\r\n<p>Thiết kế cửa sổ lớn v&agrave; &aacute;nh s&aacute;ng LED gi&uacute;p kh&ocirc;ng gian bếp s&aacute;ng sủa v&agrave; tiết kiệm năng lượng.</p>\r\n<h3>5. Khu Vực Lưu Trữ Th&ocirc;ng Minh</h3>\r\n<p>Hệ thống tủ k&eacute;o hiện đại với ngăn k&eacute;o s&acirc;u v&agrave; kệ xoay gi&uacute;p tối ưu kh&ocirc;ng gian lưu trữ.</p>', 'news/aDYsfgfMIla9pyEqkJLuOx6exShqCaAHvhCj9PHe.jpg', 'thiết-kế', 'Admin', 0, 1, 46, '2025-08-28 22:31:56', '2025-09-10 01:58:53'),
(6, 'Máy Hút Mùi Tiết Kiệm Điện', 'may-hut-mui-tiet-kiem-dien', 'Cách chọn và sử dụng máy hút mùi để tiết kiệm điện năng hiệu quả mà vẫn đảm bảo hiệu suất hoạt động tối ưu.', '<h2>Tiết Kiệm Điện Với M&aacute;y H&uacute;t M&ugrave;i</h2>\r\n<p>Việc sử dụng m&aacute;y h&uacute;t m&ugrave;i hiệu quả kh&ocirc;ng chỉ gi&uacute;p tiết kiệm điện m&agrave; c&ograve;n bảo vệ m&ocirc;i trường.</p>\r\n<h3>1. Chọn C&ocirc;ng Suất Ph&ugrave; Hợp</h3>\r\n<p>Kh&ocirc;ng phải c&ocirc;ng suất cao lu&ocirc;n tốt. Chọn c&ocirc;ng suất ph&ugrave; hợp với k&iacute;ch thước bếp để tiết kiệm điện.</p>\r\n<h3>2. Sử Dụng C&ocirc;ng Nghệ Inverter</h3>\r\n<p>M&aacute;y h&uacute;t m&ugrave;i với c&ocirc;ng nghệ Inverter tiết kiệm điện l&ecirc;n đến 40% so với m&aacute;y th&ocirc;ng thường.</p>\r\n<h3>3. Điều Chỉnh Tốc Độ Hợp L&yacute;</h3>\r\n<p>Chỉ sử dụng tốc độ cao khi cần thiết, thường xuy&ecirc;n sử dụng tốc độ thấp v&agrave; trung b&igrave;nh.</p>\r\n<h3>4. Vệ Sinh Định Kỳ</h3>\r\n<p>Bộ lọc bẩn l&agrave;m tăng ti&ecirc;u thụ điện. Vệ sinh định kỳ gi&uacute;p m&aacute;y hoạt động hiệu quả hơn.</p>\r\n<h3>5. Tắt M&aacute;y Khi Kh&ocirc;ng Sử Dụng</h3>\r\n<p>Lu&ocirc;n tắt m&aacute;y h&uacute;t m&ugrave;i khi kh&ocirc;ng nấu ăn để tiết kiệm điện năng.</p>\r\n<h3>6. Sử Dụng Đ&egrave;n LED</h3>\r\n<p>Chọn m&aacute;y h&uacute;t m&ugrave;i c&oacute; đ&egrave;n LED thay v&igrave; đ&egrave;n halogen để tiết kiệm điện.</p>', 'news/jOnAp8iSw4XxwWCLxRkktwlevq9NJXbZ2ZMygGVX.png', 'tiết-kiệm', 'Admin', 0, 1, 79, '2025-08-28 22:31:56', '2025-09-10 01:46:15');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `order_number` varchar(255) NOT NULL,
  `order_code` varchar(255) DEFAULT NULL,
  `subtotal` bigint(20) NOT NULL,
  `payment_method` enum('cod','bank_transfer','momo') NOT NULL,
  `payment_status` enum('pending','paid','failed','refunded') NOT NULL DEFAULT 'pending',
  `shipping_name` varchar(255) NOT NULL,
  `shipping_phone` varchar(255) NOT NULL,
  `shipping_address` text NOT NULL,
  `shipping_province_id` int(11) NOT NULL,
  `shipping_province_name` varchar(255) NOT NULL,
  `shipping_district_id` int(11) NOT NULL,
  `shipping_district_name` varchar(255) NOT NULL,
  `shipping_ward_id` int(11) NOT NULL,
  `shipping_ward_name` varchar(255) NOT NULL,
  `shipping_ward_code` varchar(255) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `momo_request_id` varchar(255) DEFAULT NULL,
  `momo_order_id` varchar(255) DEFAULT NULL,
  `rating` int(11) DEFAULT NULL,
  `review_comment` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `status` enum('pending','waiting_payment','processing','shipped','delivered','cancelled') DEFAULT 'pending',
  `total_amount` bigint(20) NOT NULL,
  `shipping_fee` bigint(20) NOT NULL,
  `discount_amount` bigint(20) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `user_id`, `order_number`, `order_code`, `subtotal`, `payment_method`, `payment_status`, `shipping_name`, `shipping_phone`, `shipping_address`, `shipping_province_id`, `shipping_province_name`, `shipping_district_id`, `shipping_district_name`, `shipping_ward_id`, `shipping_ward_name`, `shipping_ward_code`, `notes`, `momo_request_id`, `momo_order_id`, `rating`, `review_comment`, `reviewed_at`, `status`, `total_amount`, `shipping_fee`, `discount_amount`, `created_at`, `updated_at`) VALUES
(8, 3, 'ORD-20250927-68D802C309C2A', '', 7200000, 'momo', 'paid', 'Đào Văn Tâm', '0969859400', '10c, Phường Xuân La, Quận Tây Hồ, Thành phố Hà Nội', 1, 'Thành phố Hà Nội', 3, 'Quận Tây Hồ', 103, 'Phường Xuân La', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'cancelled', 7200000, 0, 0, '2025-09-27 08:30:34', '2025-09-28 01:19:21'),
(9, 3, 'ORD-20250928-2PPUNTA0', '', 22500000, 'cod', 'pending', 'Nguyễn Văn A', '0123456789', 'Số 123, đường ABC', 1, 'Hà Nội', 1, 'Cầu Giấy', 1, 'Dịch Vọng', NULL, 'Giao hàng vào buổi chiều', NULL, NULL, NULL, NULL, NULL, 'cancelled', 22530000, 30000, 0, '2025-09-28 00:46:43', '2025-09-28 01:23:01'),
(11, 3, 'ORD-20250928-2PPU5655', '', 22500000, 'momo', 'pending', 'Nguyễn Văn A', '0123456789', 'Số 123, đường ABC', 1, 'Hà Nội', 1, 'Cầu Giấy', 1, 'Dịch Vọng', NULL, 'Giao hàng vào buổi chiều', NULL, NULL, NULL, NULL, NULL, 'pending', 22530000, 30000, 0, '2025-09-28 00:46:43', '2025-09-29 05:17:36'),
(12, 3, 'ORD-20250929-68DA7CCD855AB', 'L4QPWW', 8500000, 'cod', 'pending', 'Đào Văn Tâm', '0969859400', '10c, Phường Xuân La, Quận Tây Hồ, Thành phố Hà Nội', 1, 'Thành phố Hà Nội', 3, 'Quận Tây Hồ', 103, 'Phường Xuân La', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'delivered', 8500000, 0, 0, '2025-09-29 05:34:21', '2025-09-29 05:34:30'),
(13, 3, 'ORD-20250929-GIQLAB4O', '', 8500000, 'momo', 'paid', 'Nguyễn Văn A', '0123456789', 'Số 123, đường ABC', 1, 'Hà Nội', 1, 'Cầu Giấy', 1, 'Dịch Vọng', NULL, 'Test thanh toán', NULL, NULL, NULL, NULL, NULL, 'processing', 8530000, 30000, 0, '2025-09-29 08:34:37', '2025-09-29 08:37:51'),
(14, 3, 'ORD-20250929-BZRLOGUP', '', 8500000, 'momo', 'pending', 'Nguyễn Văn A', '0123456789', 'Số 123, đường ABC', 1, 'Hà Nội', 1, 'Cầu Giấy', 1, 'Dịch Vọng', NULL, 'Test thanh toán', NULL, NULL, NULL, NULL, NULL, 'pending', 8530000, 30000, 0, '2025-09-29 08:44:14', '2025-09-29 08:44:14'),
(15, 3, 'ORD-20250929-RKIS9KBB', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'cancelled', 8530000, 30000, 0, '2025-09-29 08:56:55', '2025-09-29 08:57:01'),
(16, 3, 'ORD-20250929-AZY8T6OC', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'cancelled', 8530000, 30000, 0, '2025-09-29 08:57:49', '2025-09-29 08:57:53'),
(17, 3, 'ORD-20250929-RYC2TF5C', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'pending', 8530000, 30000, 0, '2025-09-29 09:00:47', '2025-09-29 09:00:47'),
(18, 3, 'ORD-20250929-AG2E6YHV', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'cancelled', 8530000, 30000, 0, '2025-09-29 09:01:39', '2025-09-29 09:01:44'),
(19, 3, 'ORD-20250929-J12CFVND', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'cancelled', 8530000, 30000, 0, '2025-09-29 09:08:03', '2025-09-29 09:08:09'),
(20, 3, 'ORD-20250929-LQJ5SC3T', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'cancelled', 8530000, 30000, 0, '2025-09-29 09:12:40', '2025-09-29 09:12:45'),
(21, 3, 'ORD-20250929-QJZKXPER', '', 8500000, 'momo', 'pending', 'Nguyen Van A', '0123456789', 'So 123, duong ABC', 1, 'Ha Noi', 1, 'Cau Giay', 1, 'Dich Vong', NULL, 'API smoke', NULL, NULL, NULL, NULL, NULL, 'cancelled', 8530000, 30000, 0, '2025-09-29 09:18:39', '2025-09-29 09:18:41');

-- --------------------------------------------------------

--
-- Table structure for table `order_history`
--

CREATE TABLE `order_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `status` varchar(255) NOT NULL,
  `note` text DEFAULT NULL,
  `created_by` varchar(255) NOT NULL DEFAULT 'system',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_history`
--

INSERT INTO `order_history` (`id`, `order_id`, `status`, `note`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 8, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-28 01:19:21', '2025-09-28 01:19:21'),
(2, 9, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-28 01:23:02', '2025-09-28 01:23:02'),
(3, 11, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-28 01:24:41', '2025-09-28 01:24:41'),
(4, 11, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 05:13:20', '2025-09-29 05:13:20'),
(5, 11, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 05:17:27', '2025-09-29 05:17:27'),
(6, 11, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 05:17:36', '2025-09-29 05:17:36'),
(7, 15, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 08:57:01', '2025-09-29 08:57:01'),
(8, 16, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 08:57:53', '2025-09-29 08:57:53'),
(9, 18, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 09:01:44', '2025-09-29 09:01:44'),
(10, 19, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 09:08:09', '2025-09-29 09:08:09'),
(11, 20, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 09:12:45', '2025-09-29 09:12:45'),
(12, 21, 'cancelled', 'Khách hàng hủy đơn hàng', 'Nguyễn Tiến Toán', '2025-09-29 09:18:41', '2025-09-29 09:18:41');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_price` bigint(20) NOT NULL,
  `quantity` int(11) NOT NULL,
  `subtotal` bigint(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`id`, `order_id`, `product_id`, `product_name`, `product_price`, `quantity`, `subtotal`, `created_at`, `updated_at`) VALUES
(12, 8, 2, 'Máy hút mùi âm tủ Electrolux LFC97CR50', 7200000, 1, 7200000, '2025-09-27 08:30:34', '2025-09-27 08:30:34'),
(13, 9, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-28 00:46:43', '2025-09-28 00:46:43'),
(14, 9, 22, 'Máy hút mùi âm tủ Electrolux LFC97CR50', 7200000, 1, 7200000, '2025-09-28 00:46:43', '2025-09-28 00:46:43'),
(15, 9, 23, 'Máy hút mùi âm tủ Samsung NK36M5070DS', 6800000, 1, 6800000, '2025-09-28 00:46:43', '2025-09-28 00:46:43'),
(16, 12, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 05:34:21', '2025-09-29 05:34:21'),
(17, 13, 1, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 08:34:37', '2025-09-29 08:34:37'),
(18, 14, 1, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 08:44:14', '2025-09-29 08:44:14'),
(19, 15, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 08:56:55', '2025-09-29 08:56:55'),
(20, 16, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 08:57:49', '2025-09-29 08:57:49'),
(21, 17, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 09:00:47', '2025-09-29 09:00:47'),
(22, 18, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 09:01:39', '2025-09-29 09:01:39'),
(23, 19, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 09:08:03', '2025-09-29 09:08:03'),
(24, 20, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 09:12:40', '2025-09-29 09:12:40'),
(25, 21, 21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 8500000, 1, 8500000, '2025-09-29 09:18:39', '2025-09-29 09:18:39');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `image2` varchar(255) DEFAULT NULL,
  `image3` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `price` decimal(10,2) NOT NULL,
  `features` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`features`)),
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `description`, `image`, `image2`, `image3`, `quantity`, `price`, `features`, `category_id`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'Máy hút mùi âm tủ Bosch DWF97CR50', 'Máy hút mùi âm tủ cao cấp của Bosch với công suất 650m³/h, thiết kế hiện đại, tích hợp đèn LED, 3 tốc độ hút và bộ lọc than hoạt tính.', 'products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg', NULL, NULL, 21, 8500000.00, '[{\"key\": \"Công suất hút\", \"value\": \"650m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"3 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"65dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 1, 1, '2025-08-28 22:31:49', '2025-09-29 08:44:14'),
(2, 'Máy hút mùi âm tủ Electrolux LFC97CR50', 'Máy hút mùi âm tủ Electrolux với thiết kế tối giản, công suất 600m³/h, bộ lọc 3 lớp hiệu quả, điều khiển cảm ứng và đèn LED chiếu sáng.', 'products/APi0bC8uyN7UmTcXAtnwbbzFdyXzkWjK7xNnxlM9.jpg', NULL, NULL, 5, 7200000.00, '[{\"key\": \"Công suất hút\", \"value\": \"600m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"3 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"62dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 1, 1, '2025-08-28 22:31:49', '2025-09-27 08:30:34'),
(3, 'Máy hút mùi âm tủ Samsung NK36M5070DS', 'Máy hút mùi âm tủ Samsung với công nghệ Cyclone Force, công suất 550m³/h, bộ lọc thông minh và thiết kế phù hợp với mọi không gian bếp.', 'products/eBHrh91cP8KUioJQBmDtR4moLUxQMvkfvGrLzAhE.jpg', NULL, NULL, 16, 6800000.00, '[{\"key\": \"Công suất hút\", \"value\": \"550m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"3 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"64dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 1, 1, '2025-08-28 22:31:49', '2025-09-27 06:43:27'),
(4, 'Máy hút mùi kính cong Bosch DWF97CR50', 'Máy hút mùi kính cong Bosch với thiết kế kính cong hiện đại, công suất 700m³/h, bộ lọc than hoạt tính và điều khiển cảm ứng thông minh.', 'products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg', NULL, NULL, 10, 9200000.00, '[{\"key\": \"Công suất hút\", \"value\": \"700m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"4 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"63dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 2, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(5, 'Máy hút mùi kính cong Electrolux LFC97CR50', 'Máy hút mùi kính cong Electrolux với thiết kế kính cong 90 độ, công suất 650m³/h, bộ lọc 4 lớp và đèn LED chiếu sáng mạnh mẽ.', 'products/APi0bC8uyN7UmTcXAtnwbbzFdyXzkWjK7xNnxlM9.jpg', NULL, NULL, 14, 7800000.00, '[{\"key\": \"Công suất hút\", \"value\": \"650m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"4 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"61dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 2, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(6, 'Máy hút mùi kính cong Samsung NK36M5070DS', 'Máy hút mùi kính cong Samsung với công nghệ Cyclone Force, công suất 600m³/h, bộ lọc thông minh và thiết kế kính cong hiện đại.', 'products/eBHrh91cP8KUioJQBmDtR4moLUxQMvkfvGrLzAhE.jpg', NULL, NULL, 16, 7500000.00, '[{\"key\": \"Công suất hút\", \"value\": \"600m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"3 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"62dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 2, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(7, 'Máy hút mùi đảo bếp Bosch DWF97CR50', 'Máy hút mùi đảo bếp Bosch với thiết kế đảo bếp hiện đại, công suất 800m³/h, bộ lọc than hoạt tính và điều khiển cảm ứng thông minh.', 'products/06PY00xxJ8nFMHa8aiFT8Aj800PQSGgrjuHao9UW.jpg', NULL, NULL, 8, 11500000.00, '[{\"key\": \"Công suất hút\", \"value\": \"800m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"4 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"65dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 3, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(8, 'Máy hút mùi đảo bếp Electrolux LFC97CR50', 'Máy hút mùi đảo bếp Electrolux với thiết kế đảo bếp sang trọng, công suất 750m³/h, bộ lọc 4 lớp và đèn LED chiếu sáng mạnh mẽ.', 'products/2KJt7NndcBJvw6oxx94zH57z09FvxLwyeEoCRN74.jpg', NULL, NULL, 12, 9800000.00, '[{\"key\": \"Công suất hút\", \"value\": \"750m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"4 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"63dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 3, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(9, 'Máy hút mùi đảo bếp Samsung NK36M5070DS', 'Máy hút mùi đảo bếp Samsung với công nghệ Cyclone Force, công suất 700m³/h, bộ lọc thông minh và thiết kế đảo bếp hiện đại.', 'products/2Wcr8KSJmNresouchZg5aFUhea1v2Gxc8mOuWBIy.jpg', NULL, NULL, 15, 9200000.00, '[{\"key\": \"Công suất hút\", \"value\": \"700m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"3 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"64dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 3, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(10, 'Máy hút mùi ống khói Bosch DWF97CR50', 'Máy hút mùi ống khói Bosch với thiết kế ống khói hiện đại, công suất 900m³/h, bộ lọc than hoạt tính và điều khiển cảm ứng thông minh.', 'products/2xejLMClir8I9pqNT9LGaXBz6N0fJM2QeV7vQLVC.jpg', NULL, NULL, 16, 13500000.00, '[{\"key\": \"Công suất hút\", \"value\": \"900m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"5 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"67dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 4, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(11, 'Máy hút mùi ống khói Electrolux LFC97CR50', 'Máy hút mùi ống khói Electrolux với thiết kế ống khói sang trọng, công suất 850m³/h, bộ lọc 4 lớp và đèn LED chiếu sáng mạnh mẽ.', 'products/3DNdIDyhdsvI7yf1xRu5ga5kYH1Rsvjfn46jZn2H.jpg', NULL, NULL, 8, 11800000.00, '[{\"key\": \"Công suất hút\", \"value\": \"850m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"5 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"65dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 4, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(12, 'Máy hút mùi ống khói Samsung NK36M5070DS', 'Máy hút mùi ống khói Samsung với công nghệ Cyclone Force, công suất 800m³/h, bộ lọc thông minh và thiết kế ống khói hiện đại.', 'products/3EPyH1nREmne66q1HQNStNp0tAzYTDcVjKgTbNms.jpg', NULL, NULL, 10, 11200000.00, '[{\"key\": \"Công suất hút\", \"value\": \"800m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"4 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"66dB\"}, {\"key\": \"Kích thước\", \"value\": \"900 x 500 x 500mm\"}, {\"key\": \"Bảo hành\", \"value\": \"2 năm\"}]', 4, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(13, 'Máy hút mùi mini Bosch DWF97CR50', 'Máy hút mùi mini Bosch với thiết kế nhỏ gọn, công suất 300m³/h, bộ lọc than hoạt tính và điều khiển cơ đơn giản.', 'products/3RFWOsGV565M5Pn817ycqitbZI7ItA9BMIROzC5p.jpg', NULL, NULL, 25, 2800000.00, '[{\"key\": \"Công suất hút\", \"value\": \"300m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"2 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"58dB\"}, {\"key\": \"Kích thước\", \"value\": \"600 x 300 x 300mm\"}, {\"key\": \"Bảo hành\", \"value\": \"1 năm\"}]', 5, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(14, 'Máy hút mùi mini Electrolux LFC97CR50', 'Máy hút mùi mini Electrolux với thiết kế nhỏ gọn, công suất 280m³/h, bộ lọc 2 lớp và đèn LED chiếu sáng.', 'products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg', NULL, NULL, 30, 2500000.00, '[{\"key\": \"Công suất hút\", \"value\": \"280m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"2 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"56dB\"}, {\"key\": \"Kích thước\", \"value\": \"600 x 300 x 300mm\"}, {\"key\": \"Bảo hành\", \"value\": \"1 năm\"}]', 5, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(15, 'Máy hút mùi mini Samsung NK36M5070DS', 'Máy hút mùi mini Samsung với công nghệ Cyclone Force, công suất 320m³/h, bộ lọc thông minh và thiết kế nhỏ gọn.', 'products/APi0bC8uyN7UmTcXAtnwbbzFdyXzkWjK7xNnxlM9.jpg', NULL, NULL, 28, 3200000.00, '[{\"key\": \"Công suất hút\", \"value\": \"320m³/h\"}, {\"key\": \"Số tốc độ\", \"value\": \"2 tốc độ\"}, {\"key\": \"Độ ồn\", \"value\": \"57dB\"}, {\"key\": \"Kích thước\", \"value\": \"600 x 300 x 300mm\"}, {\"key\": \"Bảo hành\", \"value\": \"1 năm\"}]', 5, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(16, 'Bộ lọc than hoạt tính cho máy hút mùi', 'Bộ lọc than hoạt tính chất lượng cao, giúp loại bỏ mùi hôi và khói bếp hiệu quả. Phù hợp với hầu hết các loại máy hút mùi.', 'products/eBHrh91cP8KUioJQBmDtR4moLUxQMvkfvGrLzAhE.jpg', NULL, NULL, 100, 150000.00, '[{\"key\": \"Chất liệu\", \"value\": \"Than hoạt tính cao cấp\"}, {\"key\": \"Kích thước\", \"value\": \"Phù hợp đa số máy hút mùi\"}, {\"key\": \"Tuổi thọ\", \"value\": \"6-12 tháng\"}, {\"key\": \"Hiệu quả\", \"value\": \"Loại bỏ 99% mùi hôi\"}, {\"key\": \"Bảo hành\", \"value\": \"3 tháng\"}]', 6, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(17, 'Bộ lọc dầu mỡ cho máy hút mùi', 'Bộ lọc dầu mỡ chuyên dụng, giúp bảo vệ động cơ máy hút mùi khỏi dầu mỡ và bụi bẩn. Dễ dàng thay thế và vệ sinh.', 'products/06PY00xxJ8nFMHa8aiFT8Aj800PQSGgrjuHao9UW.jpg', NULL, NULL, 80, 120000.00, '[{\"key\": \"Chất liệu\", \"value\": \"Vải lọc chống dầu mỡ\"}, {\"key\": \"Kích thước\", \"value\": \"Phù hợp đa số máy hút mùi\"}, {\"key\": \"Tuổi thọ\", \"value\": \"3-6 tháng\"}, {\"key\": \"Hiệu quả\", \"value\": \"Lọc 95% dầu mỡ\"}, {\"key\": \"Bảo hành\", \"value\": \"3 tháng\"}]', 6, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(18, 'Ống thông gió mềm cho máy hút mùi', 'Ống thông gió mềm chất lượng cao, dễ dàng uốn cong và lắp đặt. Giúp thông gió hiệu quả cho máy hút mùi.', 'products/2KJt7NndcBJvw6oxx94zH57z09FvxLwyeEoCRN74.jpg', NULL, NULL, 60, 180000.00, '[{\"key\": \"Chất liệu\", \"value\": \"Nhôm mềm cao cấp\"}, {\"key\": \"Đường kính\", \"value\": \"150mm\"}, {\"key\": \"Chiều dài\", \"value\": \"2m\"}, {\"key\": \"Độ bền\", \"value\": \"Chống ăn mòn\"}, {\"key\": \"Bảo hành\", \"value\": \"6 tháng\"}]', 6, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(19, 'Van một chiều cho máy hút mùi', 'Van một chiều chống ngược gió, giúp bảo vệ máy hút mùi khỏi gió ngược và côn trùng. Dễ dàng lắp đặt và bảo trì.', 'products/2Wcr8KSJmNresouchZg5aFUhea1v2Gxc8mOuWBIy.jpg', NULL, NULL, 45, 220000.00, '[{\"key\": \"Chất liệu\", \"value\": \"Nhựa ABS cao cấp\"}, {\"key\": \"Đường kính\", \"value\": \"150mm\"}, {\"key\": \"Chức năng\", \"value\": \"Chống ngược gió\"}, {\"key\": \"Độ bền\", \"value\": \"Chống ăn mòn\"}, {\"key\": \"Bảo hành\", \"value\": \"1 năm\"}]', 6, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(20, 'Bộ điều khiển cảm ứng cho máy hút mùi', 'Bộ điều khiển cảm ứng hiện đại, giúp điều khiển máy hút mùi một cách dễ dàng và chính xác. Tương thích với nhiều loại máy.', 'products/2xejLMClir8I9pqNT9LGaXBz6N0fJM2QeV7vQLVC.jpg', NULL, NULL, 35, 350000.00, '[{\"key\": \"Chất liệu\", \"value\": \"Kính cường lực\"}, {\"key\": \"Chức năng\", \"value\": \"Điều khiển cảm ứng\"}, {\"key\": \"Tương thích\", \"value\": \"Đa dạng máy hút mùi\"}, {\"key\": \"Độ bền\", \"value\": \"Chống trầy xước\"}, {\"key\": \"Bảo hành\", \"value\": \"1 năm\"}]', 6, 1, '2025-08-28 22:31:49', '2025-09-28 00:26:34'),
(21, 'Máy hút mùi âm tủ Bosch DWF97CR50', 'Máy hút mùi âm tủ cao cấp của Bosch với công suất 650m³/h, thiết kế hiện đại, tích hợp đèn LED, 3 tốc độ hút và bộ lọc than hoạt tính.', 'products/3DNdIDyhdsvI7yf1xRu5ga5kYH1Rsvjfn46jZn2H.jpg', NULL, NULL, 12, 8500000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"650m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"3 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"65dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 1, 1, '2025-09-28 00:06:51', '2025-09-29 09:18:42'),
(22, 'Máy hút mùi âm tủ Electrolux LFC97CR50', 'Máy hút mùi âm tủ Electrolux với thiết kế tối giản, công suất 600m³/h, bộ lọc 3 lớp hiệu quả, điều khiển cảm ứng và đèn LED chiếu sáng.', 'products/3EPyH1nREmne66q1HQNStNp0tAzYTDcVjKgTbNms.jpg', NULL, NULL, 11, 7200000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"600m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"3 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"62dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 1, 1, '2025-09-28 00:06:51', '2025-09-28 00:46:43'),
(23, 'Máy hút mùi âm tủ Samsung NK36M5070DS', 'Máy hút mùi âm tủ Samsung với công nghệ Cyclone Force, công suất 550m³/h, bộ lọc thông minh và thiết kế phù hợp với mọi không gian bếp.', 'products/3RFWOsGV565M5Pn817ycqitbZI7ItA9BMIROzC5p.jpg', NULL, NULL, 17, 6800000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"550m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"3 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"64dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 1, 1, '2025-09-28 00:06:51', '2025-09-28 00:46:43'),
(24, 'Máy hút mùi kính cong Bosch DWF97CR50', 'Máy hút mùi kính cong Bosch với thiết kế kính cong hiện đại, công suất 700m³/h, bộ lọc than hoạt tính và điều khiển cảm ứng thông minh.', 'products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg', NULL, NULL, 10, 9200000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"700m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"4 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"63dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 2, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(25, 'Máy hút mùi kính cong Electrolux LFC97CR50', 'Máy hút mùi kính cong Electrolux với thiết kế kính cong 90 độ, công suất 650m³/h, bộ lọc 4 lớp và đèn LED chiếu sáng mạnh mẽ.', 'products/APi0bC8uyN7UmTcXAtnwbbzFdyXzkWjK7xNnxlM9.jpg', NULL, NULL, 14, 7800000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"650m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"4 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"61dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 2, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(26, 'Máy hút mùi kính cong Samsung NK36M5070DS', 'Máy hút mùi kính cong Samsung với công nghệ Cyclone Force, công suất 600m³/h, bộ lọc thông minh và thiết kế kính cong hiện đại.', 'products/eBHrh91cP8KUioJQBmDtR4moLUxQMvkfvGrLzAhE.jpg', NULL, NULL, 16, 7500000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"600m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"3 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"62dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 2, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(27, 'Máy hút mùi đảo bếp Bosch DWF97CR50', 'Máy hút mùi đảo bếp Bosch với thiết kế đảo bếp hiện đại, công suất 800m³/h, bộ lọc than hoạt tính và điều khiển cảm ứng thông minh.', 'products/06PY00xxJ8nFMHa8aiFT8Aj800PQSGgrjuHao9UW.jpg', NULL, NULL, 8, 11500000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"800m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"4 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"65dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 3, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(28, 'Máy hút mùi đảo bếp Electrolux LFC97CR50', 'Máy hút mùi đảo bếp Electrolux với thiết kế đảo bếp sang trọng, công suất 750m³/h, bộ lọc 4 lớp và đèn LED chiếu sáng mạnh mẽ.', 'products/2KJt7NndcBJvw6oxx94zH57z09FvxLwyeEoCRN74.jpg', NULL, NULL, 12, 9800000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"750m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"4 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"63dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 3, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(29, 'Máy hút mùi đảo bếp Samsung NK36M5070DS', 'Máy hút mùi đảo bếp Samsung với công nghệ Cyclone Force, công suất 700m³/h, bộ lọc thông minh và thiết kế đảo bếp hiện đại.', 'products/2Wcr8KSJmNresouchZg5aFUhea1v2Gxc8mOuWBIy.jpg', NULL, NULL, 15, 9200000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"700m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"3 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"64dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 3, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(30, 'Máy hút mùi ống khói Bosch DWF97CR50', 'Máy hút mùi ống khói Bosch với thiết kế ống khói hiện đại, công suất 900m³/h, bộ lọc than hoạt tính và điều khiển cảm ứng thông minh.', 'products/2xejLMClir8I9pqNT9LGaXBz6N0fJM2QeV7vQLVC.jpg', NULL, NULL, 6, 13500000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"900m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"5 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"67dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 4, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(31, 'Máy hút mùi ống khói Electrolux LFC97CR50', 'Máy hút mùi ống khói Electrolux với thiết kế ống khói sang trọng, công suất 850m³/h, bộ lọc 4 lớp và đèn LED chiếu sáng mạnh mẽ.', 'products/3DNdIDyhdsvI7yf1xRu5ga5kYH1Rsvjfn46jZn2H.jpg', NULL, NULL, 8, 11800000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"850m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"5 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"65dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 4, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(32, 'Máy hút mùi ống khói Samsung NK36M5070DS', 'Máy hút mùi ống khói Samsung với công nghệ Cyclone Force, công suất 800m³/h, bộ lọc thông minh và thiết kế ống khói hiện đại.', 'products/3EPyH1nREmne66q1HQNStNp0tAzYTDcVjKgTbNms.jpg', NULL, NULL, 10, 11200000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"800m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"4 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"66dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"900 x 500 x 500mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"2 n\\u0103m\"}]', 4, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(33, 'Máy hút mùi mini Bosch DWF97CR50', 'Máy hút mùi mini Bosch với thiết kế nhỏ gọn, công suất 300m³/h, bộ lọc than hoạt tính và điều khiển cơ đơn giản.', 'products/3RFWOsGV565M5Pn817ycqitbZI7ItA9BMIROzC5p.jpg', NULL, NULL, 25, 2800000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"300m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"2 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"58dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"600 x 300 x 300mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"1 n\\u0103m\"}]', 5, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(34, 'Máy hút mùi mini Electrolux LFC97CR50', 'Máy hút mùi mini Electrolux với thiết kế nhỏ gọn, công suất 280m³/h, bộ lọc 2 lớp và đèn LED chiếu sáng.', 'products/ifePMkhH7LcoPXjPY4gMYZKkmZiUpOPCLzh03UTv.jpg', NULL, NULL, 30, 2500000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"280m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"2 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"56dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"600 x 300 x 300mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"1 n\\u0103m\"}]', 5, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(35, 'Máy hút mùi mini Samsung NK36M5070DS', 'Máy hút mùi mini Samsung với công nghệ Cyclone Force, công suất 320m³/h, bộ lọc thông minh và thiết kế nhỏ gọn.', 'products/APi0bC8uyN7UmTcXAtnwbbzFdyXzkWjK7xNnxlM9.jpg', NULL, NULL, 28, 3200000.00, '[{\"key\":\"C\\u00f4ng su\\u1ea5t h\\u00fat\",\"value\":\"320m\\u00b3\\/h\"},{\"key\":\"S\\u1ed1 t\\u1ed1c \\u0111\\u1ed9\",\"value\":\"2 t\\u1ed1c \\u0111\\u1ed9\"},{\"key\":\"\\u0110\\u1ed9 \\u1ed3n\",\"value\":\"57dB\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"600 x 300 x 300mm\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"1 n\\u0103m\"}]', 5, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(36, 'Bộ lọc than hoạt tính cho máy hút mùi', 'Bộ lọc than hoạt tính chất lượng cao, giúp loại bỏ mùi hôi và khói bếp hiệu quả. Phù hợp với hầu hết các loại máy hút mùi.', 'products/eBHrh91cP8KUioJQBmDtR4moLUxQMvkfvGrLzAhE.jpg', NULL, NULL, 100, 150000.00, '[{\"key\":\"Ch\\u1ea5t li\\u1ec7u\",\"value\":\"Than ho\\u1ea1t t\\u00ednh cao c\\u1ea5p\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"Ph\\u00f9 h\\u1ee3p \\u0111a s\\u1ed1 m\\u00e1y h\\u00fat m\\u00f9i\"},{\"key\":\"Tu\\u1ed5i th\\u1ecd\",\"value\":\"6-12 th\\u00e1ng\"},{\"key\":\"Hi\\u1ec7u qu\\u1ea3\",\"value\":\"Lo\\u1ea1i b\\u1ecf 99% m\\u00f9i h\\u00f4i\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"3 th\\u00e1ng\"}]', 6, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(37, 'Bộ lọc dầu mỡ cho máy hút mùi', 'Bộ lọc dầu mỡ chuyên dụng, giúp bảo vệ động cơ máy hút mùi khỏi dầu mỡ và bụi bẩn. Dễ dàng thay thế và vệ sinh.', 'products/06PY00xxJ8nFMHa8aiFT8Aj800PQSGgrjuHao9UW.jpg', NULL, NULL, 80, 120000.00, '[{\"key\":\"Ch\\u1ea5t li\\u1ec7u\",\"value\":\"V\\u1ea3i l\\u1ecdc ch\\u1ed1ng d\\u1ea7u m\\u1ee1\"},{\"key\":\"K\\u00edch th\\u01b0\\u1edbc\",\"value\":\"Ph\\u00f9 h\\u1ee3p \\u0111a s\\u1ed1 m\\u00e1y h\\u00fat m\\u00f9i\"},{\"key\":\"Tu\\u1ed5i th\\u1ecd\",\"value\":\"3-6 th\\u00e1ng\"},{\"key\":\"Hi\\u1ec7u qu\\u1ea3\",\"value\":\"L\\u1ecdc 95% d\\u1ea7u m\\u1ee1\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"3 th\\u00e1ng\"}]', 6, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(38, 'Ống thông gió mềm cho máy hút mùi', 'Ống thông gió mềm chất lượng cao, dễ dàng uốn cong và lắp đặt. Giúp thông gió hiệu quả cho máy hút mùi.', 'products/2KJt7NndcBJvw6oxx94zH57z09FvxLwyeEoCRN74.jpg', NULL, NULL, 60, 180000.00, '[{\"key\":\"Ch\\u1ea5t li\\u1ec7u\",\"value\":\"Nh\\u00f4m m\\u1ec1m cao c\\u1ea5p\"},{\"key\":\"\\u0110\\u01b0\\u1eddng k\\u00ednh\",\"value\":\"150mm\"},{\"key\":\"Chi\\u1ec1u d\\u00e0i\",\"value\":\"2m\"},{\"key\":\"\\u0110\\u1ed9 b\\u1ec1n\",\"value\":\"Ch\\u1ed1ng \\u0103n m\\u00f2n\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"6 th\\u00e1ng\"}]', 6, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(39, 'Van một chiều cho máy hút mùi', 'Van một chiều chống ngược gió, giúp bảo vệ máy hút mùi khỏi gió ngược và côn trùng. Dễ dàng lắp đặt và bảo trì.', 'products/2Wcr8KSJmNresouchZg5aFUhea1v2Gxc8mOuWBIy.jpg', NULL, NULL, 45, 220000.00, '[{\"key\":\"Ch\\u1ea5t li\\u1ec7u\",\"value\":\"Nh\\u1ef1a ABS cao c\\u1ea5p\"},{\"key\":\"\\u0110\\u01b0\\u1eddng k\\u00ednh\",\"value\":\"150mm\"},{\"key\":\"Ch\\u1ee9c n\\u0103ng\",\"value\":\"Ch\\u1ed1ng ng\\u01b0\\u1ee3c gi\\u00f3\"},{\"key\":\"\\u0110\\u1ed9 b\\u1ec1n\",\"value\":\"Ch\\u1ed1ng \\u0103n m\\u00f2n\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"1 n\\u0103m\"}]', 6, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34'),
(40, 'Bộ điều khiển cảm ứng cho máy hút mùi', 'Bộ điều khiển cảm ứng hiện đại, giúp điều khiển máy hút mùi một cách dễ dàng và chính xác. Tương thích với nhiều loại máy.', 'products/2xejLMClir8I9pqNT9LGaXBz6N0fJM2QeV7vQLVC.jpg', NULL, NULL, 35, 350000.00, '[{\"key\":\"Ch\\u1ea5t li\\u1ec7u\",\"value\":\"K\\u00ednh c\\u01b0\\u1eddng l\\u1ef1c\"},{\"key\":\"Ch\\u1ee9c n\\u0103ng\",\"value\":\"\\u0110i\\u1ec1u khi\\u1ec3n c\\u1ea3m \\u1ee9ng\"},{\"key\":\"T\\u01b0\\u01a1ng th\\u00edch\",\"value\":\"\\u0110a d\\u1ea1ng m\\u00e1y h\\u00fat m\\u00f9i\"},{\"key\":\"\\u0110\\u1ed9 b\\u1ec1n\",\"value\":\"Ch\\u1ed1ng tr\\u1ea7y x\\u01b0\\u1edbc\"},{\"key\":\"B\\u1ea3o h\\u00e0nh\",\"value\":\"1 n\\u0103m\"}]', 6, 1, '2025-09-28 00:06:51', '2025-09-28 00:26:34');

-- --------------------------------------------------------

--
-- Table structure for table `product_details`
--

CREATE TABLE `product_details` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `specs` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`specs`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `questions`
--

CREATE TABLE `questions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `category` varchar(255) NOT NULL DEFAULT 'general',
  `content` text NOT NULL,
  `is_answered` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `product_id` bigint(20) UNSIGNED NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` text DEFAULT NULL,
  `images` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`images`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `reviews`
--

INSERT INTO `reviews` (`id`, `user_id`, `product_id`, `rating`, `comment`, `images`, `created_at`, `updated_at`) VALUES
(2, 1, 1, 5, 'Sản phẩm rất tốt, chất lượng cao! Máy hút mùi hoạt động hiệu quả, thiết kế đẹp và dễ sử dụng.', NULL, '2025-09-03 20:34:49', '2025-09-03 20:34:49'),
(4, 1, 1, 5, 'Tuyệt vời! Đã sử dụng được 6 tháng, không có vấn đề gì. Âm thanh hoạt động êm ái.', NULL, '2025-09-03 20:34:49', '2025-09-03 20:34:49');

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
('OFiK8NK3re4fOCJEMkjo6g3c0Lrz662agMIxl0mC', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiRnp1SmQ4TkZWNFppSGNldGE1NXplN2o0ek9UOHI2dWVxa3E5R2VkSiI7czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MztzOjk6Il9wcmV2aW91cyI7YToxOntzOjM6InVybCI7czozOToiaHR0cDovLzEyNy4wLjAuMTo4MDAwL2NoYXQvdW5yZWFkLWNvdW50Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1759162808);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `address` text DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','customer') NOT NULL DEFAULT 'customer',
  `remember_token` varchar(100) DEFAULT NULL,
  `api_token` varchar(64) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `google_id` varchar(255) DEFAULT NULL,
  `facebook_id` varchar(255) DEFAULT NULL,
  `password_set` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `avatar`, `phone`, `birth_date`, `gender`, `address`, `password`, `role`, `remember_token`, `api_token`, `created_at`, `updated_at`, `email_verified_at`, `google_id`, `facebook_id`, `password_set`) VALUES
(1, 'Admin', 'admin123@gmail.com', NULL, NULL, NULL, NULL, NULL, '$2y$12$6UgtI5Q3X6jdfF87IJw92OZ6cfPntZ9En6LJI/ZlSj2VGPh8upwHu', 'admin', NULL, NULL, '2025-08-28 22:31:49', '2025-09-29 06:29:22', '2025-08-29 06:58:17', NULL, NULL, 0),
(2, 'Tâm', 'tamblvp@gmail.com', NULL, NULL, NULL, NULL, NULL, '$2y$12$paOmgVPf9el6bHXCYXEuOuLPGH6Mo0tM8QXHTUHqdpik.l7crg5Pq', 'customer', NULL, NULL, '2025-09-10 00:14:19', '2025-09-10 00:14:55', '2025-09-10 00:14:55', NULL, NULL, 0),
(3, 'Nguyễn Tiến Toán', '22111062493@hunre.edu.vn', NULL, NULL, NULL, NULL, NULL, '$2y$12$zSlY3DCAwt416IEttzQj/esdQkdW3pfBpLNqE6nF7fKEhj7jQhnqW', 'admin', 'VeDUEdVP3UB4FkWNOHXO9DUEZAMSd6tVtYwvTkErFbuMGUEzwTOCl7GMAQDW', '9dfa5389b963d3eae037cda9c84af515892bbb55057892747cd55abee3a5ba39', '2025-09-27 06:04:38', '2025-09-28 00:21:52', '2025-09-28 00:21:52', NULL, NULL, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_user_id_is_default_index` (`user_id`,`is_default`);

--
-- Indexes for table `answers`
--
ALTER TABLE `answers`
  ADD PRIMARY KEY (`id`),
  ADD KEY `answers_user_id_foreign` (`user_id`),
  ADD KEY `answers_question_id_foreign` (`question_id`);

--
-- Indexes for table `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD PRIMARY KEY (`id`);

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
  ADD UNIQUE KEY `carts_user_id_unique` (`user_id`);

--
-- Indexes for table `cart_items`
--
ALTER TABLE `cart_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cart_items_cart_id_product_id_unique` (`cart_id`,`product_id`),
  ADD KEY `cart_items_product_id_foreign` (`product_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `faqs`
--
ALTER TABLE `faqs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `favorites`
--
ALTER TABLE `favorites`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `favorites_user_id_product_id_unique` (`user_id`,`product_id`),
  ADD KEY `favorites_user_id_index` (`user_id`),
  ADD KEY `favorites_product_id_index` (`product_id`);

--
-- Indexes for table `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `inventory_transactions_user_id_foreign` (`user_id`),
  ADD KEY `inventory_transactions_order_id_foreign` (`order_id`),
  ADD KEY `inventory_transactions_product_id_type_index` (`product_id`,`type`),
  ADD KEY `inventory_transactions_created_at_index` (`created_at`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `messages_sender_id_receiver_id_index` (`sender_id`,`receiver_id`),
  ADD KEY `messages_receiver_id_sender_id_index` (`receiver_id`,`sender_id`),
  ADD KEY `messages_created_at_index` (`created_at`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `news_slug_unique` (`slug`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `orders_order_number_unique` (`order_number`),
  ADD KEY `orders_shipping_ward_code_index` (`shipping_ward_code`),
  ADD KEY `orders_order_code_index` (`order_code`);

--
-- Indexes for table `order_history`
--
ALTER TABLE `order_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_history_order_id_created_at_index` (`order_id`,`created_at`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_items_order_id_foreign` (`order_id`),
  ADD KEY `order_items_product_id_index` (`product_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_details`
--
ALTER TABLE `product_details`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_details_product_id_foreign` (`product_id`);

--
-- Indexes for table `questions`
--
ALTER TABLE `questions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `questions_user_id_foreign` (`user_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_user_id_foreign` (`user_id`),
  ADD KEY `reviews_product_id_foreign` (`product_id`);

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
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_api_token_unique` (`api_token`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `answers`
--
ALTER TABLE `answers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `api_tokens`
--
ALTER TABLE `api_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `carts`
--
ALTER TABLE `carts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `cart_items`
--
ALTER TABLE `cart_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `faqs`
--
ALTER TABLE `faqs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `favorites`
--
ALTER TABLE `favorites`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `order_history`
--
ALTER TABLE `order_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `product_details`
--
ALTER TABLE `product_details`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `questions`
--
ALTER TABLE `questions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `answers`
--
ALTER TABLE `answers`
  ADD CONSTRAINT `answers_question_id_foreign` FOREIGN KEY (`question_id`) REFERENCES `questions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `answers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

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
  ADD CONSTRAINT `cart_items_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `favorites`
--
ALTER TABLE `favorites`
  ADD CONSTRAINT `favorites_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `favorites_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `inventory_transactions`
--
ALTER TABLE `inventory_transactions`
  ADD CONSTRAINT `inventory_transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `inventory_transactions_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `inventory_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_receiver_id_foreign` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_history`
--
ALTER TABLE `order_history`
  ADD CONSTRAINT `order_history_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_details`
--
ALTER TABLE `product_details`
  ADD CONSTRAINT `product_details_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `questions`
--
ALTER TABLE `questions`
  ADD CONSTRAINT `questions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `reviews_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
