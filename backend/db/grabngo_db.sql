-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 25, 2026 at 02:28 PM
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
-- Database: `grabngo_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`log_id`, `user_id`, `action`, `entity_type`, `entity_id`, `old_values`, `new_values`, `ip_address`, `created_at`) VALUES
(1, 2, 'UPDATE', 'menu_item', 28, '{\"item_id\":28,\"category_id\":8,\"item_name\":\"Lemon Tea\",\"description\":\"asdasd\",\"price\":\"20.00\",\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":1,\"created_at\":\"2026-02-21T05:47:56.000Z\",\"updated_at\":\"2026-02-21T05:47:56.000Z\",\"is_active\":1}', '{\"item_name\":\"Lemon Tea\",\"category_id\":8,\"description\":\"asdasda\",\"price\":30,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":true}', '::1', '2026-02-21 06:01:34'),
(2, 2, 'UPDATE', 'menu_item', 28, '{\"item_id\":28,\"category_id\":8,\"item_name\":\"Lemon Tea\",\"description\":\"asdasda\",\"price\":\"30.00\",\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":1,\"created_at\":\"2026-02-21T05:47:56.000Z\",\"updated_at\":\"2026-02-21T06:01:34.000Z\",\"is_active\":1}', '{\"item_name\":\"Lemon Tea\",\"category_id\":8,\"description\":\"tea with grace\",\"price\":30,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":true}', '::1', '2026-02-21 06:04:16'),
(3, 2, 'UPDATE', 'menu_item', 21, '{\"item_id\":21,\"category_id\":5,\"item_name\":\"Aalu Paratha\",\"description\":\"paratha\",\"price\":\"70.00\",\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652715385-518622561.png\",\"is_available\":1,\"created_at\":\"2025-12-11T15:44:53.000Z\",\"updated_at\":\"2026-02-21T05:45:15.000Z\",\"is_active\":1}', '{\"item_name\":\"Aalu Paratha\",\"category_id\":5,\"description\":\"aalu de parathe\",\"price\":70,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652715385-518622561.png\",\"is_available\":true}', '::1', '2026-02-21 06:07:11'),
(4, 2, 'UPDATE', 'menu_item', 21, '{\"item_id\":21,\"category_id\":5,\"item_name\":\"Aalu Paratha\",\"description\":\"aalu de parathe\",\"price\":\"70.00\",\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652715385-518622561.png\",\"is_available\":1,\"created_at\":\"2025-12-11T15:44:53.000Z\",\"updated_at\":\"2026-02-21T06:07:11.000Z\",\"is_active\":1}', '{\"item_name\":\"Aalu Paratha\",\"category_id\":5,\"description\":\"aalu de parathe\",\"price\":70,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771689102289-129072260.png\",\"is_available\":true}', '::1', '2026-02-21 15:51:42'),
(5, 2, 'UPDATE', 'menu_item', 28, '{\"item_id\":28,\"category_id\":8,\"item_name\":\"Lemon Tea\",\"description\":\"tea with grace\",\"price\":\"30.00\",\"stock_quantity\":0,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":1,\"created_at\":\"2026-02-21T05:47:56.000Z\",\"updated_at\":\"2026-02-21T06:04:16.000Z\",\"is_active\":1}', '{\"item_name\":\"Lemon Tea\",\"category_id\":8,\"description\":\"tea with grace\",\"price\":30,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":true}', '::1', '2026-02-24 15:16:11'),
(6, 2, 'UPDATE', 'menu_item', 29, '{\"item_id\":29,\"category_id\":11,\"item_name\":\"MO:MO\",\"description\":\"hello\",\"price\":\"129.00\",\"stock_quantity\":0,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771685607735-546729224.png\",\"is_available\":1,\"created_at\":\"2026-02-21T14:53:27.000Z\",\"updated_at\":\"2026-02-21T14:53:36.000Z\",\"is_active\":1}', '{\"item_name\":\"MO:MO\",\"category_id\":11,\"description\":\"hello\",\"price\":129,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771685607735-546729224.png\",\"is_available\":true}', '::1', '2026-02-24 15:16:45'),
(7, 2, 'UPDATE', 'menu_item', 29, '{\"item_id\":29,\"category_id\":11,\"item_name\":\"MO:MO\",\"description\":\"hello\",\"price\":\"129.00\",\"stock_quantity\":4,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771685607735-546729224.png\",\"is_available\":1,\"created_at\":\"2026-02-21T14:53:27.000Z\",\"updated_at\":\"2026-02-24T15:17:35.000Z\",\"is_active\":1}', '{\"item_name\":\"MO:MO\",\"category_id\":11,\"description\":\"hello\",\"price\":129,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771685607735-546729224.png\",\"is_available\":true,\"stock_quantity\":5}', '::1', '2026-02-24 15:19:55'),
(8, 2, 'UPDATE', 'menu_item', 28, '{\"item_id\":28,\"category_id\":8,\"item_name\":\"Lemon Tea\",\"description\":\"tea with grace\",\"price\":\"30.00\",\"stock_quantity\":0,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":1,\"created_at\":\"2026-02-21T05:47:56.000Z\",\"updated_at\":\"2026-02-24T15:16:11.000Z\",\"is_active\":1}', '{\"item_name\":\"Lemon Tea\",\"category_id\":8,\"description\":\"tea with grace\",\"price\":30,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771652876855-640142210.png\",\"is_available\":true,\"stock_quantity\":4}', '::1', '2026-02-24 15:20:12'),
(9, 2, 'UPDATE', 'menu_item', 29, '{\"item_id\":29,\"category_id\":11,\"item_name\":\"MO:MO\",\"description\":\"hello\",\"price\":\"129.00\",\"stock_quantity\":0,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771685607735-546729224.png\",\"is_available\":1,\"created_at\":\"2026-02-21T14:53:27.000Z\",\"updated_at\":\"2026-02-24T15:20:46.000Z\",\"is_active\":1}', '{\"item_name\":\"MO:MO\",\"category_id\":11,\"description\":\"hello\",\"price\":129,\"image_url\":\"http://localhost:5000/uploads/menu/image-1771685607735-546729224.png\",\"is_available\":true,\"stock_quantity\":50}', '::1', '2026-02-24 15:24:19');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(100) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `is_active`, `created_at`, `updated_at`) VALUES
(5, 'Main Course', 1, '2025-11-15 14:02:22', '2026-01-12 08:20:30'),
(7, 'Desserts', 1, '2025-12-11 11:06:50', '2025-12-13 06:12:05'),
(8, 'Beverages', 1, '2025-12-11 14:20:58', '2025-12-13 06:14:46'),
(10, 'Snack', 1, '2025-12-13 06:15:44', '2026-01-12 08:14:42'),
(11, 'hello world', 1, '2026-02-21 04:48:14', '2026-02-21 14:53:36');

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `item_id` int(11) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `item_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) NOT NULL DEFAULT 0,
  `image_url` text DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `menu_items`
--

INSERT INTO `menu_items` (`item_id`, `category_id`, `item_name`, `description`, `price`, `stock_quantity`, `image_url`, `is_available`, `created_at`, `updated_at`, `is_active`) VALUES
(9, 5, 'Fried Rice', 'hello whatsupp', 199.00, 0, 'http://localhost:5000/uploads/menu/image-1764689246690-617593176.jpeg', 1, '2025-12-02 15:27:26', '2026-02-21 15:51:22', 0),
(10, NULL, 'Pizza', 'Chicken Pizza', 1299.00, 0, 'http://localhost:5000/uploads/menu/image-1764735892901-193668175.jpeg', 1, '2025-12-03 04:24:53', '2025-12-13 06:13:02', 1),
(17, NULL, 'Mo:Mo', 'Veg Mo:Mo', 100.00, 0, 'http://localhost:5000/uploads/menu/image-1765453081988-949198565.png', 1, '2025-12-11 11:38:02', '2025-12-13 06:13:02', 1),
(18, 8, 'Lemon Tea', NULL, 20.00, 0, 'http://localhost:5000/uploads/menu/image-1765453181965-160234011.png', 1, '2025-12-11 11:39:41', '2026-02-21 04:24:01', 0),
(19, 7, 'Jerry', 'aa', 30.00, 0, 'http://localhost:5000/uploads/menu/image-1765453270427-509870809.png', 1, '2025-12-11 11:41:10', '2025-12-19 12:29:40', 0),
(20, NULL, 'Chowmin', 'Non-Veg Chowmin', 150.00, 0, 'http://localhost:5000/uploads/menu/image-1765462837686-746822074.png', 1, '2025-12-11 14:20:37', '2025-12-13 06:13:02', 1),
(21, 5, 'Aalu Paratha', 'aalu de parathe', 70.00, 0, 'http://localhost:5000/uploads/menu/image-1771689102289-129072260.png', 1, '2025-12-11 15:44:53', '2026-02-21 15:51:42', 1),
(22, 10, 'Mo:Mo', 'Jhol Mo:Mosadasd', 150.00, 0, 'http://localhost:5000/uploads/menu/image-1765606593646-327018285.png', 1, '2025-12-13 06:16:33', '2026-02-21 05:37:01', 0),
(23, 8, 'Coffeee', 'sda', 12321.00, 0, 'http://localhost:5000/uploads/menu/image-1768115645837-416903546.png', 1, '2026-01-11 07:14:05', '2026-01-11 07:24:58', 0),
(24, 8, 'coffee', 'americano!!', 35.00, 0, 'http://localhost:5000/uploads/menu/image-1768116885516-330500903.png', 1, '2026-01-11 07:34:45', '2026-01-11 07:34:50', 0),
(25, 7, 'Coffee', 'Coffee', 35.00, 0, 'http://localhost:5000/uploads/menu/image-1768116986543-186121122.png', 1, '2026-01-11 07:36:26', '2026-01-11 07:36:30', 0),
(26, 8, 'tea', 'lemon tea', 20.00, 0, 'http://localhost:5000/uploads/menu/image-1771648442433-237636766.png', 1, '2026-02-21 04:34:02', '2026-02-21 04:34:47', 0),
(27, 8, 'Lemon Tea', 'tea all over', 30.00, 0, 'http://localhost:5000/uploads/menu/image-1771650645400-53598593.png', 1, '2026-02-21 05:10:45', '2026-02-21 14:52:11', 0),
(28, 8, 'Lemon Tea', 'tea with grace', 30.00, 4, 'http://localhost:5000/uploads/menu/image-1771652876855-640142210.png', 1, '2026-02-21 05:47:56', '2026-02-24 15:20:12', 1),
(29, 11, 'MO:MO', 'hello', 129.00, 50, 'http://localhost:5000/uploads/menu/image-1771685607735-546729224.png', 1, '2026-02-21 14:53:27', '2026-02-24 15:24:19', 1);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `order_number` varchar(32) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `payment_method` enum('cash','card','upi') DEFAULT 'cash',
  `payment_status` enum('pending','paid','refunded') DEFAULT 'pending',
  `order_type` varchar(20) DEFAULT 'asap',
  `scheduled_at` datetime DEFAULT NULL,
  `status` enum('pending','confirmed','preparing','ready','completed','cancelled') DEFAULT 'pending',
  `special_instructions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `order_number`, `total_amount`, `payment_method`, `payment_status`, `order_type`, `scheduled_at`, `status`, `special_instructions`, `created_at`, `updated_at`) VALUES
(1, 12, 'ORD1763211364762', 3.99, 'card', 'pending', 'asap', NULL, 'pending', NULL, '2025-11-15 12:56:04', '2025-11-15 12:56:04'),
(2, 12, 'ORD1763211387312', 3.99, 'cash', 'paid', 'asap', NULL, 'confirmed', NULL, '2025-11-15 12:56:27', '2025-11-15 13:20:05'),
(3, 12, 'ORD1763254310636', 3.99, 'cash', 'pending', 'asap', NULL, 'pending', 'werw', '2025-11-16 00:51:50', '2025-11-16 00:51:50'),
(4, 12, 'ORD1763266655618', 3.99, 'cash', 'paid', 'asap', NULL, 'completed', NULL, '2025-11-16 04:17:35', '2025-11-16 04:18:43'),
(5, 12, 'ORD1763344602190', 3.99, 'cash', 'paid', 'asap', NULL, 'confirmed', 'sjhdasjd', '2025-11-17 01:56:42', '2025-11-17 01:57:48'),
(6, 12, 'ORD1763353412972', 13.98, 'cash', 'refunded', 'asap', NULL, 'cancelled', NULL, '2025-11-17 04:23:32', '2025-11-17 04:29:59'),
(7, 12, 'ORD1763649276581', 9.99, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2025-11-20 14:34:36', '2025-11-20 14:34:36'),
(8, 12, 'ORD1763653582711', 3.99, 'cash', 'pending', 'scheduled', '2025-11-21 01:45:00', 'pending', NULL, '2025-11-20 15:46:22', '2025-11-20 15:46:22'),
(9, 12, 'ORD1763694308249', 3.99, 'cash', 'pending', 'scheduled', '2025-11-22 01:04:00', 'pending', 'sdkjsjdk', '2025-11-21 03:05:08', '2025-11-21 03:05:08'),
(10, 12, 'ORD1763698554908', 3.99, 'cash', 'pending', 'scheduled', '2025-11-29 04:15:00', 'pending', NULL, '2025-11-21 04:15:54', '2025-11-21 04:15:54'),
(11, 12, 'ORD1764648122382', 3.99, 'cash', 'pending', 'scheduled', '2026-01-02 04:01:00', 'pending', 'non veg ', '2025-12-02 04:02:02', '2025-12-02 04:02:02'),
(12, 13, 'ORD1764736195205', 1498.00, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2025-12-03 04:29:55', '2025-12-03 04:29:55'),
(13, 12, 'ORD1765020051558', 398.00, 'cash', 'pending', 'asap', NULL, 'preparing', NULL, '2025-12-06 11:20:51', '2025-12-11 15:17:10'),
(14, 12, 'ORD1765023645533', 199.00, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2025-12-06 12:20:45', '2025-12-06 12:20:45'),
(15, 12, 'ORD1765455510628', 20.00, 'cash', 'pending', 'asap', NULL, 'confirmed', NULL, '2025-12-11 12:18:30', '2025-12-11 15:17:04'),
(16, 12, 'ORD1765459313728', 20.00, 'cash', 'paid', 'asap', NULL, 'completed', NULL, '2025-12-11 13:21:53', '2025-12-11 14:46:16'),
(17, 12, 'ORD1765464459379', 20.00, 'cash', 'paid', 'scheduled', '2025-12-11 23:48:00', 'completed', NULL, '2025-12-11 14:47:39', '2025-12-11 14:52:01'),
(18, 12, 'ORD1765466396498', 30.00, 'cash', 'refunded', 'asap', NULL, 'cancelled', NULL, '2025-12-11 15:19:56', '2025-12-11 15:21:29'),
(19, 12, 'ORD1765500814528', 100.00, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2025-12-12 00:53:34', '2025-12-12 00:53:34'),
(20, 13, 'ORD1765502511755', 250.00, 'cash', 'paid', 'asap', NULL, 'confirmed', NULL, '2025-12-12 01:21:51', '2025-12-12 01:23:20'),
(21, 12, 'ORD1765503581198', 90.00, 'cash', 'pending', 'scheduled', '2025-12-12 01:40:00', 'pending', NULL, '2025-12-12 01:39:41', '2025-12-12 01:39:41'),
(22, 12, 'ORD1765505487606', 1299.00, 'cash', 'refunded', 'asap', NULL, 'confirmed', NULL, '2025-12-12 02:11:27', '2025-12-13 05:09:33'),
(23, 12, 'ORD1765602660141', 20.00, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2025-12-13 05:11:00', '2025-12-13 05:11:00'),
(24, 12, 'ORD1765603595890', 100.00, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2025-12-13 05:26:35', '2025-12-13 05:26:35'),
(25, 12, 'ORD1766147319311', 20.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2025-12-19 12:28:39', '2026-01-11 08:11:18'),
(26, 12, 'ORD1767673856680', 20.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2026-01-06 04:30:56', '2026-01-11 08:04:32'),
(27, 12, 'ORD1768118190752', 20.00, 'cash', 'paid', 'asap', NULL, 'ready', 'dsaf', '2026-01-11 07:56:30', '2026-01-11 07:56:51'),
(28, 12, 'ORD1768194504684', 20.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2026-01-12 05:08:24', '2026-01-12 05:08:52'),
(29, 12, 'ORD1768196842918', 259.00, 'cash', 'paid', 'scheduled', '2026-01-13 05:46:00', 'ready', NULL, '2026-01-12 05:47:22', '2026-01-12 05:48:01'),
(30, 12, 'ORD1768199751754', 20.00, 'card', 'pending', 'asap', NULL, 'pending', NULL, '2026-01-12 06:35:51', '2026-01-12 06:35:51'),
(31, 12, 'ORD1768200460081', 20.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2026-01-12 06:47:40', '2026-01-12 06:48:38'),
(32, 12, 'ORD1768200556099', 20.00, 'card', 'paid', 'asap', NULL, 'ready', NULL, '2026-01-12 06:49:16', '2026-01-12 07:18:42'),
(33, 12, 'ORD1768202340249', 60.00, 'card', 'paid', 'asap', NULL, 'confirmed', NULL, '2026-01-12 07:19:00', '2026-01-12 07:40:57'),
(34, 12, 'ORD1768203696013', 60.00, 'card', 'paid', 'scheduled', '2026-01-13 01:43:00', 'ready', NULL, '2026-01-12 07:41:36', '2026-01-12 08:06:59'),
(35, 12, 'ORD1768205334480', 20.00, 'cash', 'paid', 'asap', NULL, 'pending', NULL, '2026-01-12 08:08:54', '2026-01-12 08:09:21'),
(36, 12, 'ORD1768205415985', 259.00, 'card', 'paid', 'asap', NULL, 'pending', NULL, '2026-01-12 08:10:15', '2026-01-12 08:10:41'),
(37, 12, 'ORD1768205584983', 20.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2026-01-12 08:13:04', '2026-01-12 08:13:25'),
(38, 12, 'ORD1770360263384', 20.00, 'card', 'paid', 'asap', NULL, 'pending', NULL, '2026-02-06 06:44:23', '2026-02-06 06:47:23'),
(39, 12, 'ORD1771577876228', 20.00, 'cash', 'pending', 'scheduled', '2026-02-21 11:59:00', 'ready', NULL, '2026-02-20 08:57:56', '2026-02-21 04:01:59'),
(40, 12, 'ORD1771646221492', 20.00, 'card', 'pending', 'asap', NULL, 'ready', NULL, '2026-02-21 03:57:01', '2026-02-21 04:02:09'),
(41, 12, 'ORD1771646609492', 20.00, 'cash', 'paid', 'asap', NULL, 'pending', NULL, '2026-02-21 04:03:29', '2026-02-21 04:47:51'),
(42, 12, 'ORD1771647587631', 20.00, 'cash', 'paid', 'asap', NULL, 'preparing', NULL, '2026-02-21 04:19:47', '2026-02-21 04:21:56'),
(43, 12, 'ORD1771653059419', 199.00, 'card', 'paid', 'asap', NULL, 'ready', NULL, '2026-02-21 05:50:59', '2026-02-21 05:51:44'),
(44, 12, 'ORD1771685303644', 30.00, 'cash', 'pending', 'asap', NULL, 'pending', NULL, '2026-02-21 14:48:23', '2026-02-21 14:48:23'),
(45, 12, 'ORD1771685460778', 30.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2026-02-21 14:51:00', '2026-02-21 14:51:57'),
(46, 12, 'ORD1771689016315', 70.00, 'card', 'paid', 'asap', NULL, 'ready', NULL, '2026-02-21 15:50:16', '2026-02-21 15:51:05'),
(47, 12, 'ORD1771738236947', 30.00, 'card', 'pending', 'asap', NULL, 'ready', NULL, '2026-02-22 05:30:36', '2026-02-22 05:33:57'),
(48, 12, 'ORD1771946446063', 645.00, 'cash', 'paid', 'asap', NULL, 'ready', NULL, '2026-02-24 15:20:46', '2026-02-24 15:21:36');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `order_item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL,
  `item_name_snapshot` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`order_item_id`, `order_id`, `item_id`, `item_name_snapshot`, `quantity`, `unit_price`, `subtotal`) VALUES
(13, 12, 9, NULL, 1, 199.00, 199.00),
(14, 12, 10, NULL, 1, 1299.00, 1299.00),
(15, 13, 9, NULL, 2, 199.00, 398.00),
(16, 14, 9, NULL, 1, 199.00, 199.00),
(17, 15, 18, NULL, 1, 20.00, 20.00),
(18, 16, 18, NULL, 1, 20.00, 20.00),
(19, 17, 18, NULL, 1, 20.00, 20.00),
(20, 18, 19, NULL, 1, 30.00, 30.00),
(21, 19, 17, NULL, 1, 100.00, 100.00),
(22, 20, 20, NULL, 1, 150.00, 150.00),
(23, 20, 17, NULL, 1, 100.00, 100.00),
(24, 21, 18, NULL, 3, 20.00, 60.00),
(25, 21, 19, NULL, 1, 30.00, 30.00),
(26, 22, 10, NULL, 1, 1299.00, 1299.00),
(27, 23, 18, NULL, 1, 20.00, 20.00),
(28, 24, 17, NULL, 1, 100.00, 100.00),
(29, 25, 18, NULL, 1, 20.00, 20.00),
(30, 26, 18, NULL, 1, 20.00, 20.00),
(31, 27, 18, NULL, 1, 20.00, 20.00),
(32, 28, 18, NULL, 1, 20.00, 20.00),
(33, 29, 21, NULL, 1, 60.00, 60.00),
(34, 29, 9, NULL, 1, 199.00, 199.00),
(35, 30, 18, NULL, 1, 20.00, 20.00),
(36, 31, 18, NULL, 1, 20.00, 20.00),
(37, 32, 18, NULL, 1, 20.00, 20.00),
(38, 33, 21, NULL, 1, 60.00, 60.00),
(39, 34, 21, NULL, 1, 60.00, 60.00),
(40, 35, 18, NULL, 1, 20.00, 20.00),
(41, 36, 21, NULL, 1, 60.00, 60.00),
(42, 36, 9, NULL, 1, 199.00, 199.00),
(43, 37, 18, NULL, 1, 20.00, 20.00),
(44, 38, 18, NULL, 1, 20.00, 20.00),
(45, 39, 18, NULL, 1, 20.00, 20.00),
(46, 40, 18, NULL, 1, 20.00, 20.00),
(47, 41, 18, NULL, 1, 20.00, 20.00),
(48, 42, 18, NULL, 1, 20.00, 20.00),
(49, 43, 9, NULL, 1, 199.00, 199.00),
(50, 44, 28, NULL, 1, 30.00, 30.00),
(51, 45, 28, NULL, 1, 30.00, 30.00),
(52, 46, 21, NULL, 1, 70.00, 70.00),
(53, 47, 28, NULL, 1, 30.00, 30.00),
(54, 48, 29, NULL, 5, 129.00, 645.00);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `role` enum('customer','admin','staff') NOT NULL DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `email`, `password`, `full_name`, `phone`, `role`, `created_at`, `updated_at`) VALUES
(2, 'nishant', 'gocayev919@limtu.com', '$2b$10$h2srWHB.M7X40U4ii62pmuaD4ujT/VpNtaK1ihSmFpFJvRdLCRKn6', 'neshan', '12345678', 'admin', '2025-11-04 13:38:15', '2025-11-04 13:38:15'),
(12, 'neshan', 'kandelnishant01@gmail.com', '$2b$10$e4aCx5rze6MHaHJsR.xHweJFWhJCzN0t9JzE6AYUvnv4eFaDidUUa', 'Nishant Kandel', '9847009236', 'customer', '2025-11-15 12:37:34', '2025-11-15 12:37:34'),
(13, 'simraaan', 'dewoshrestha@gmail.com', '$2b$10$B6RyQsefh9mFFbzfw6bCHeWi57n3draNkdgvsbDDILENMSrJjE/na', 'Simran Shrestha', '9827285310', 'customer', '2025-11-17 04:03:41', '2025-11-17 04:03:41'),
(20, 'simran', 'simran@gmail.com', '$2b$10$Y9kT4365mSdIcsi/BpS9ResUVUFKBaCw1btsXboPXaFYIWQ3wiuEa', 'Simran Shrestha', '12345678', 'admin', '2025-11-20 16:23:03', '2025-11-20 16:23:03'),
(21, 'Supps', 'supps@gmail.com', '$2b$10$W33dWOaXyQ/pfjrtPt1rX.hGo4JYcZ8EDlh66/iCe0cESnjxHOvSy', 'Supriya Thapa', '12345678', 'customer', '2025-12-11 13:10:47', '2025-12-11 13:10:47'),
(22, 'sda', 'asdasd@gmail.com', '$2b$10$WP3TtKFwCrKvGXhZ.jMEaOkJFPauy8cdGbgdT.a6hmq74rSQIwkoK', 'jk', 'asdasd', 'customer', '2026-01-11 08:28:52', '2026-01-11 08:28:52'),
(23, 'asdasd', '123@123.com', '$2b$10$IRAcQW/VUBOTcOEO6kWmMe5iywDp.UZ1XpkLfrPdexRbuuLfgmXi.', 'supps', '0000000000', 'customer', '2026-02-23 15:54:59', '2026-02-23 15:54:59');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_user_id` (`user_id`),
  ADD KEY `idx_action` (`action`),
  ADD KEY `idx_entity` (`entity_type`,`entity_id`),
  ADD KEY `idx_created_at` (`created_at`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`),
  ADD KEY `idx_categories_active` (`is_active`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `idx_menu_available` (`is_available`),
  ADD KEY `idx_menu_category` (`category_id`),
  ADD KEY `idx_menu_sort` (`is_available`,`item_name`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD UNIQUE KEY `order_number` (`order_number`),
  ADD KEY `idx_orders_user` (`user_id`),
  ADD KEY `idx_orders_created` (`created_at`),
  ADD KEY `idx_orders_status` (`status`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`order_item_id`),
  ADD KEY `idx_order_items_order` (`order_id`),
  ADD KEY `idx_order_items_item` (`item_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `order_item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=55;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `fk_menu_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `fk_orders_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `fk_order_items_item` FOREIGN KEY (`item_id`) REFERENCES `menu_items` (`item_id`),
  ADD CONSTRAINT `fk_order_items_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
