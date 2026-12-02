-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 09:23 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `edocredits`
--

-- --------------------------------------------------------

--
-- Table structure for table `activations`
--

CREATE TABLE `activations` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `code` varchar(191) NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activations`
--

INSERT INTO `activations` (`id`, `user_id`, `code`, `completed`, `completed_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'j6yZat104hEmrXTayBDrJM2c5I1oKbrJ', 1, '2026-11-09 08:46:57', '2026-11-09 07:46:57', '2026-11-09 07:46:57'),
(2, 4, 'TJtEvM35vM2cdXpCQ2kpZue4jcJ7v8TY', 1, '2026-11-09 15:48:37', '2026-11-09 14:48:37', '2026-11-09 14:48:37');

-- --------------------------------------------------------

--
-- Table structure for table `addresses`
--

CREATE TABLE `addresses` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(191) NOT NULL,
  `last_name` varchar(191) NOT NULL,
  `address_1` varchar(191) NOT NULL,
  `address_2` varchar(191) DEFAULT NULL,
  `city` varchar(191) NOT NULL,
  `state` varchar(191) NOT NULL,
  `zip` varchar(191) NOT NULL,
  `country` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `addresses`
--

INSERT INTO `addresses` (`id`, `customer_id`, `first_name`, `last_name`, `address_1`, `address_2`, `city`, `state`, `zip`, `country`, `created_at`, `updated_at`) VALUES
(1, 1, 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', '2026-11-09 16:38:31', '2026-11-09 16:38:31'),
(2, 1, 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', '2026-11-09 16:38:40', '2026-11-09 16:38:40'),
(3, 1, 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', '2026-11-09 16:47:10', '2026-11-09 16:47:10');

-- --------------------------------------------------------

--
-- Table structure for table `attributes`
--

CREATE TABLE `attributes` (
  `id` int(10) UNSIGNED NOT NULL,
  `attribute_set_id` int(10) UNSIGNED NOT NULL,
  `is_filterable` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `slug` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_categories`
--

CREATE TABLE `attribute_categories` (
  `attribute_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_sets`
--

CREATE TABLE `attribute_sets` (
  `id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_set_translations`
--

CREATE TABLE `attribute_set_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `attribute_set_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_translations`
--

CREATE TABLE `attribute_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `attribute_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_values`
--

CREATE TABLE `attribute_values` (
  `id` int(10) UNSIGNED NOT NULL,
  `attribute_id` int(10) UNSIGNED NOT NULL,
  `position` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `attribute_value_translations`
--

CREATE TABLE `attribute_value_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `attribute_value_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `value` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_categories`
--

CREATE TABLE `blog_categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_category_translations`
--

CREATE TABLE `blog_category_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `blog_category_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_posts`
--

CREATE TABLE `blog_posts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `blog_category_id` bigint(20) UNSIGNED DEFAULT NULL,
  `slug` varchar(191) NOT NULL,
  `publish_status` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_post_blog_tag`
--

CREATE TABLE `blog_post_blog_tag` (
  `blog_post_id` bigint(20) UNSIGNED NOT NULL,
  `blog_tag_id` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_post_translations`
--

CREATE TABLE `blog_post_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `blog_post_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_tags`
--

CREATE TABLE `blog_tags` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blog_tag_translations`
--

CREATE TABLE `blog_tag_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `blog_tag_id` bigint(20) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `brands`
--

CREATE TABLE `brands` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brands`
--

INSERT INTO `brands` (`id`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'itel', 1, '2026-11-09 16:08:34', '2026-11-09 16:08:34'),
(2, 'techno', 1, '2026-11-09 16:08:47', '2026-11-09 16:08:47'),
(3, 'lg', 1, '2026-11-09 16:09:02', '2026-11-09 16:09:02');

-- --------------------------------------------------------

--
-- Table structure for table `brand_translations`
--

CREATE TABLE `brand_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `brand_id` int(11) NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `brand_translations`
--

INSERT INTO `brand_translations` (`id`, `brand_id`, `locale`, `name`) VALUES
(1, 1, 'en', 'Itel'),
(2, 2, 'en', 'Techno'),
(3, 3, 'en', 'LG');

-- --------------------------------------------------------

--
-- Table structure for table `carts`
--

CREATE TABLE `carts` (
  `id` varchar(191) NOT NULL,
  `data` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `carts`
--

INSERT INTO `carts` (`id`, `data`, `created_at`, `updated_at`) VALUES
('20c73CmiUo7Ybf3Isb6LRRi7AdOhQZOwDMJo03Bf_cart_conditions', 'O:41:\"Darryldecode\\Cart\\CartConditionCollection\":2:{s:8:\"\0*\0items\";a:1:{s:13:\"Free Shipping\";O:26:\"Modules\\Cart\\CartCondition\":2:{s:37:\"\0Darryldecode\\Cart\\CartCondition\0args\";a:6:{s:4:\"name\";s:13:\"Free Shipping\";s:4:\"type\";s:15:\"shipping_method\";s:6:\"target\";s:5:\"total\";s:5:\"value\";i:0;s:5:\"order\";i:1;s:10:\"attributes\";a:1:{s:15:\"shipping_method\";O:23:\"Modules\\Shipping\\Method\":3:{s:4:\"name\";s:13:\"free_shipping\";s:5:\"label\";s:13:\"Free Shipping\";s:4:\"cost\";O:21:\"Modules\\Support\\Money\":2:{s:29:\"\0Modules\\Support\\Money\0amount\";i:0;s:31:\"\0Modules\\Support\\Money\0currency\";s:3:\"NGN\";}}}}s:14:\"parsedRawValue\";N;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', '2026-11-29 21:06:33', '2026-11-29 21:06:36'),
('20c73CmiUo7Ybf3Isb6LRRi7AdOhQZOwDMJo03Bf_cart_items', 'O:32:\"Darryldecode\\Cart\\CartCollection\":2:{s:8:\"\0*\0items\";a:1:{s:32:\"09b3b836ea3feec4fd5445ffdddeb999\";O:32:\"Darryldecode\\Cart\\ItemCollection\":3:{s:8:\"\0*\0items\";a:6:{s:2:\"id\";s:32:\"09b3b836ea3feec4fd5445ffdddeb999\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:5:\"price\";d:110000;s:8:\"quantity\";i:1;s:10:\"attributes\";O:41:\"Darryldecode\\Cart\\ItemAttributeCollection\":2:{s:8:\"\0*\0items\";a:6:{s:7:\"product\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:22:{s:2:\"id\";i:1;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";N;s:4:\"slug\";s:23:\"itel-power-go-iess-320t\";s:5:\"price\";s:11:\"120000.0000\";s:13:\"special_price\";s:11:\"110000.0000\";s:18:\"special_price_type\";s:5:\"fixed\";s:19:\"special_price_start\";N;s:17:\"special_price_end\";N;s:13:\"selling_price\";s:11:\"110000.0000\";s:3:\"sku\";N;s:12:\"manage_stock\";i:1;s:3:\"qty\";i:936;s:8:\"in_stock\";i:1;s:6:\"viewed\";i:3;s:9:\"is_active\";i:1;s:8:\"new_from\";N;s:6:\"new_to\";N;s:10:\"deleted_at\";N;s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 18:16:19\";s:10:\"is_virtual\";i:0;}s:11:\"\0*\0original\";a:22:{s:2:\"id\";i:1;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";N;s:4:\"slug\";s:23:\"itel-power-go-iess-320t\";s:5:\"price\";s:11:\"120000.0000\";s:13:\"special_price\";s:11:\"110000.0000\";s:18:\"special_price_type\";s:5:\"fixed\";s:19:\"special_price_start\";N;s:17:\"special_price_end\";N;s:13:\"selling_price\";s:11:\"110000.0000\";s:3:\"sku\";N;s:12:\"manage_stock\";i:1;s:3:\"qty\";i:936;s:8:\"in_stock\";i:1;s:6:\"viewed\";i:3;s:9:\"is_active\";i:1;s:8:\"new_from\";N;s:6:\"new_to\";N;s:10:\"deleted_at\";N;s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 18:16:19\";s:10:\"is_virtual\";i:0;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:4:{s:12:\"translations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:43:\"Modules\\Product\\Entities\\ProductTranslation\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:20:\"product_translations\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:10:\"product_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:11:\"description\";s:336:\"<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>\";s:17:\"short_description\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:10:\"product_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:11:\"description\";s:336:\"<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>\";s:17:\"short_description\";N;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:5:\"files\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:27:\"Modules\\Media\\Entities\\File\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:5:\"files\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:10:{s:2:\"id\";i:1;s:7:\"user_id\";i:1;s:8:\"filename\";s:45:\"WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg\";s:4:\"disk\";s:14:\"public_storage\";s:4:\"path\";s:50:\"media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg\";s:9:\"extension\";s:3:\"jpg\";s:4:\"mime\";s:10:\"image/jpeg\";s:4:\"size\";s:5:\"94193\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:07\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:07\";}s:11:\"\0*\0original\";a:17:{s:2:\"id\";i:1;s:7:\"user_id\";i:1;s:8:\"filename\";s:45:\"WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg\";s:4:\"disk\";s:14:\"public_storage\";s:4:\"path\";s:50:\"media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg\";s:9:\"extension\";s:3:\"jpg\";s:4:\"mime\";s:10:\"image/jpeg\";s:4:\"size\";s:5:\"94193\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:07\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:07\";s:15:\"pivot_entity_id\";i:1;s:13:\"pivot_file_id\";i:1;s:17:\"pivot_entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:8:\"pivot_id\";i:1;s:10:\"pivot_zone\";s:10:\"base_image\";s:16:\"pivot_created_at\";s:19:\"2026-11-09 17:14:34\";s:16:\"pivot_updated_at\";s:19:\"2026-11-09 17:14:34\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:5:\"pivot\";O:49:\"Illuminate\\Database\\Eloquent\\Relations\\MorphPivot\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:12:\"entity_files\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:0;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:7:{s:11:\"entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:9:\"entity_id\";i:1;s:7:\"file_id\";i:1;s:2:\"id\";i:1;s:4:\"zone\";s:10:\"base_image\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:34\";}s:11:\"\0*\0original\";a:7:{s:11:\"entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:9:\"entity_id\";i:1;s:7:\"file_id\";i:1;s:2:\"id\";i:1;s:4:\"zone\";s:10:\"base_image\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:34\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}s:11:\"pivotParent\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:13:\"\0*\0foreignKey\";s:9:\"entity_id\";s:13:\"\0*\0relatedKey\";s:7:\"file_id\";s:12:\"\0*\0morphType\";s:11:\"entity_type\";s:13:\"\0*\0morphClass\";s:32:\"Modules\\Product\\Entities\\Product\";}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:3:{i:0;s:2:\"id\";i:1;s:8:\"filename\";i:2;s:4:\"path\";}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"categories\";O:26:\"TypiCMS\\NestableCollection\":8:{s:8:\"\0*\0items\";a:1:{i:0;O:34:\"Modules\\Category\\Entities\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:8:{s:2:\"id\";i:1;s:9:\"parent_id\";N;s:4:\"slug\";s:15:\"home-appliances\";s:8:\"position\";N;s:13:\"is_searchable\";i:1;s:9:\"is_active\";i:1;s:10:\"created_at\";s:19:\"2026-11-09 17:07:52\";s:10:\"updated_at\";s:19:\"2026-11-09 17:07:52\";}s:11:\"\0*\0original\";a:10:{s:2:\"id\";i:1;s:9:\"parent_id\";N;s:4:\"slug\";s:15:\"home-appliances\";s:8:\"position\";N;s:13:\"is_searchable\";i:1;s:9:\"is_active\";i:1;s:10:\"created_at\";s:19:\"2026-11-09 17:07:52\";s:10:\"updated_at\";s:19:\"2026-11-09 17:07:52\";s:16:\"pivot_product_id\";i:1;s:17:\"pivot_category_id\";i:1;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:13:\"is_searchable\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:2:{s:5:\"pivot\";O:44:\"Illuminate\\Database\\Eloquent\\Relations\\Pivot\":33:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:18:\"product_categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:0;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:2:{s:10:\"product_id\";i:1;s:11:\"category_id\";i:1;}s:11:\"\0*\0original\";a:2:{s:10:\"product_id\";i:1;s:11:\"category_id\";i:1;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}s:11:\"pivotParent\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:13:\"\0*\0foreignKey\";s:10:\"product_id\";s:13:\"\0*\0relatedKey\";s:11:\"category_id\";}s:12:\"translations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:45:\"Modules\\Category\\Entities\\CategoryTranslation\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:21:\"category_translations\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:1;s:11:\"category_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:15:\"Home Appliances\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:1;s:11:\"category_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:15:\"Home Appliances\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:1:{i:0;s:12:\"translations\";}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:5:{i:0;s:9:\"parent_id\";i:1;s:4:\"slug\";i:2;s:8:\"position\";i:3;s:13:\"is_searchable\";i:4;s:9:\"is_active\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:1:{i:0;s:4:\"name\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:8:\"\0*\0total\";i:1;s:15:\"\0*\0parentColumn\";s:9:\"parent_id\";s:33:\"\0*\0removeItemsWithMissingAncestor\";b:1;s:14:\"\0*\0indentChars\";s:8:\"    \";s:15:\"\0*\0childrenName\";s:5:\"items\";s:17:\"\0*\0parentRelation\";s:6:\"parent\";}s:8:\"taxClass\";O:29:\"Modules\\Tax\\Entities\\TaxClass\":33:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:11:\"tax_classes\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:3:{s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:8:\"based_on\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:20:\"translatedAttributes\";a:1:{i:0;s:5:\"label\";}s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0forceDeleting\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:7:\"variant\";N;s:4:\"item\";r:11;s:10:\"variations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:7:\"options\";O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"created_at\";i:1795986389;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"conditions\";a:0:{}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:9:\"\0*\0config\";a:5:{s:14:\"format_numbers\";b:0;s:8:\"decimals\";i:0;s:9:\"dec_point\";s:1:\".\";s:13:\"thousands_sep\";s:1:\",\";s:6:\"events\";N;}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', '2026-11-29 21:06:29', '2026-11-29 21:06:29'),
('Dz4krRFnMDXPIDYIT8mX2HEDN2wbIaWqlXLkxfhi_cart_conditions', 'a:0:{}', '2026-11-30 17:16:54', '2026-11-30 17:16:54'),
('Dz4krRFnMDXPIDYIT8mX2HEDN2wbIaWqlXLkxfhi_cart_items', 'a:0:{}', '2026-11-30 17:16:54', '2026-11-30 17:16:54'),
('NjuQDwm5zlk9tpnOlJlmcRoFgJNKr3DYPSluB5Ed_cart_conditions', 'O:41:\"Darryldecode\\Cart\\CartConditionCollection\":2:{s:8:\"\0*\0items\";a:1:{s:13:\"Free Shipping\";O:26:\"Modules\\Cart\\CartCondition\":2:{s:37:\"\0Darryldecode\\Cart\\CartCondition\0args\";a:6:{s:4:\"name\";s:13:\"Free Shipping\";s:4:\"type\";s:15:\"shipping_method\";s:6:\"target\";s:5:\"total\";s:5:\"value\";i:0;s:5:\"order\";i:1;s:10:\"attributes\";a:1:{s:15:\"shipping_method\";O:23:\"Modules\\Shipping\\Method\":3:{s:4:\"name\";s:13:\"free_shipping\";s:5:\"label\";s:13:\"Free Shipping\";s:4:\"cost\";O:21:\"Modules\\Support\\Money\":2:{s:29:\"\0Modules\\Support\\Money\0amount\";i:0;s:31:\"\0Modules\\Support\\Money\0currency\";s:3:\"NGN\";}}}}s:14:\"parsedRawValue\";N;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', '2026-11-09 16:36:26', '2026-11-09 17:15:37'),
('NjuQDwm5zlk9tpnOlJlmcRoFgJNKr3DYPSluB5Ed_cart_items', 'O:32:\"Darryldecode\\Cart\\CartCollection\":2:{s:8:\"\0*\0items\";a:1:{s:32:\"09b3b836ea3feec4fd5445ffdddeb999\";O:32:\"Darryldecode\\Cart\\ItemCollection\":3:{s:8:\"\0*\0items\";a:6:{s:2:\"id\";s:32:\"09b3b836ea3feec4fd5445ffdddeb999\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:5:\"price\";d:110000;s:8:\"quantity\";i:1;s:10:\"attributes\";O:41:\"Darryldecode\\Cart\\ItemAttributeCollection\":2:{s:8:\"\0*\0items\";a:6:{s:7:\"product\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:22:{s:2:\"id\";i:1;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";N;s:4:\"slug\";s:23:\"itel-power-go-iess-320t\";s:5:\"price\";s:11:\"120000.0000\";s:13:\"special_price\";s:11:\"110000.0000\";s:18:\"special_price_type\";s:5:\"fixed\";s:19:\"special_price_start\";N;s:17:\"special_price_end\";N;s:13:\"selling_price\";s:11:\"110000.0000\";s:3:\"sku\";N;s:12:\"manage_stock\";i:1;s:3:\"qty\";i:936;s:8:\"in_stock\";i:1;s:6:\"viewed\";i:2;s:9:\"is_active\";i:1;s:8:\"new_from\";N;s:6:\"new_to\";N;s:10:\"deleted_at\";N;s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 18:06:22\";s:10:\"is_virtual\";i:0;}s:11:\"\0*\0original\";a:22:{s:2:\"id\";i:1;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";N;s:4:\"slug\";s:23:\"itel-power-go-iess-320t\";s:5:\"price\";s:11:\"120000.0000\";s:13:\"special_price\";s:11:\"110000.0000\";s:18:\"special_price_type\";s:5:\"fixed\";s:19:\"special_price_start\";N;s:17:\"special_price_end\";N;s:13:\"selling_price\";s:11:\"110000.0000\";s:3:\"sku\";N;s:12:\"manage_stock\";i:1;s:3:\"qty\";i:936;s:8:\"in_stock\";i:1;s:6:\"viewed\";i:2;s:9:\"is_active\";i:1;s:8:\"new_from\";N;s:6:\"new_to\";N;s:10:\"deleted_at\";N;s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 18:06:22\";s:10:\"is_virtual\";i:0;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:4:{s:12:\"translations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:43:\"Modules\\Product\\Entities\\ProductTranslation\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:20:\"product_translations\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:10:\"product_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:11:\"description\";s:336:\"<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>\";s:17:\"short_description\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:10:\"product_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:11:\"description\";s:336:\"<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>\";s:17:\"short_description\";N;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:5:\"files\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:27:\"Modules\\Media\\Entities\\File\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:5:\"files\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:10:{s:2:\"id\";i:1;s:7:\"user_id\";i:1;s:8:\"filename\";s:45:\"WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg\";s:4:\"disk\";s:14:\"public_storage\";s:4:\"path\";s:50:\"media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg\";s:9:\"extension\";s:3:\"jpg\";s:4:\"mime\";s:10:\"image/jpeg\";s:4:\"size\";s:5:\"94193\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:07\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:07\";}s:11:\"\0*\0original\";a:17:{s:2:\"id\";i:1;s:7:\"user_id\";i:1;s:8:\"filename\";s:45:\"WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg\";s:4:\"disk\";s:14:\"public_storage\";s:4:\"path\";s:50:\"media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg\";s:9:\"extension\";s:3:\"jpg\";s:4:\"mime\";s:10:\"image/jpeg\";s:4:\"size\";s:5:\"94193\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:07\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:07\";s:15:\"pivot_entity_id\";i:1;s:13:\"pivot_file_id\";i:1;s:17:\"pivot_entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:8:\"pivot_id\";i:1;s:10:\"pivot_zone\";s:10:\"base_image\";s:16:\"pivot_created_at\";s:19:\"2026-11-09 17:14:34\";s:16:\"pivot_updated_at\";s:19:\"2026-11-09 17:14:34\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:5:\"pivot\";O:49:\"Illuminate\\Database\\Eloquent\\Relations\\MorphPivot\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:12:\"entity_files\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:0;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:7:{s:11:\"entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:9:\"entity_id\";i:1;s:7:\"file_id\";i:1;s:2:\"id\";i:1;s:4:\"zone\";s:10:\"base_image\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:34\";}s:11:\"\0*\0original\";a:7:{s:11:\"entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:9:\"entity_id\";i:1;s:7:\"file_id\";i:1;s:2:\"id\";i:1;s:4:\"zone\";s:10:\"base_image\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:34\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}s:11:\"pivotParent\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:13:\"\0*\0foreignKey\";s:9:\"entity_id\";s:13:\"\0*\0relatedKey\";s:7:\"file_id\";s:12:\"\0*\0morphType\";s:11:\"entity_type\";s:13:\"\0*\0morphClass\";s:32:\"Modules\\Product\\Entities\\Product\";}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:3:{i:0;s:2:\"id\";i:1;s:8:\"filename\";i:2;s:4:\"path\";}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"categories\";O:26:\"TypiCMS\\NestableCollection\":8:{s:8:\"\0*\0items\";a:1:{i:0;O:34:\"Modules\\Category\\Entities\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:8:{s:2:\"id\";i:1;s:9:\"parent_id\";N;s:4:\"slug\";s:15:\"home-appliances\";s:8:\"position\";N;s:13:\"is_searchable\";i:1;s:9:\"is_active\";i:1;s:10:\"created_at\";s:19:\"2026-11-09 17:07:52\";s:10:\"updated_at\";s:19:\"2026-11-09 17:07:52\";}s:11:\"\0*\0original\";a:10:{s:2:\"id\";i:1;s:9:\"parent_id\";N;s:4:\"slug\";s:15:\"home-appliances\";s:8:\"position\";N;s:13:\"is_searchable\";i:1;s:9:\"is_active\";i:1;s:10:\"created_at\";s:19:\"2026-11-09 17:07:52\";s:10:\"updated_at\";s:19:\"2026-11-09 17:07:52\";s:16:\"pivot_product_id\";i:1;s:17:\"pivot_category_id\";i:1;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:13:\"is_searchable\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:2:{s:5:\"pivot\";O:44:\"Illuminate\\Database\\Eloquent\\Relations\\Pivot\":33:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:18:\"product_categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:0;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:2:{s:10:\"product_id\";i:1;s:11:\"category_id\";i:1;}s:11:\"\0*\0original\";a:2:{s:10:\"product_id\";i:1;s:11:\"category_id\";i:1;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}s:11:\"pivotParent\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:13:\"\0*\0foreignKey\";s:10:\"product_id\";s:13:\"\0*\0relatedKey\";s:11:\"category_id\";}s:12:\"translations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:45:\"Modules\\Category\\Entities\\CategoryTranslation\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:21:\"category_translations\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:1;s:11:\"category_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:15:\"Home Appliances\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:1;s:11:\"category_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:15:\"Home Appliances\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:1:{i:0;s:12:\"translations\";}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:5:{i:0;s:9:\"parent_id\";i:1;s:4:\"slug\";i:2;s:8:\"position\";i:3;s:13:\"is_searchable\";i:4;s:9:\"is_active\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:1:{i:0;s:4:\"name\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:8:\"\0*\0total\";i:1;s:15:\"\0*\0parentColumn\";s:9:\"parent_id\";s:33:\"\0*\0removeItemsWithMissingAncestor\";b:1;s:14:\"\0*\0indentChars\";s:8:\"    \";s:15:\"\0*\0childrenName\";s:5:\"items\";s:17:\"\0*\0parentRelation\";s:6:\"parent\";}s:8:\"taxClass\";O:29:\"Modules\\Tax\\Entities\\TaxClass\":33:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:11:\"tax_classes\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:3:{s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:8:\"based_on\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:20:\"translatedAttributes\";a:1:{i:0;s:5:\"label\";}s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0forceDeleting\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:7:\"variant\";N;s:4:\"item\";r:11;s:10:\"variations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:7:\"options\";O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"created_at\";i:1794244532;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"conditions\";a:0:{}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:9:\"\0*\0config\";a:5:{s:14:\"format_numbers\";b:0;s:8:\"decimals\";i:0;s:9:\"dec_point\";s:1:\".\";s:13:\"thousands_sep\";s:1:\",\";s:6:\"events\";N;}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', '2026-11-09 16:33:48', '2026-11-09 17:15:32'),
('v0JWVmlkEtJvZ0iI0BKtIsOATnQTM13rr37nBJUZ_cart_conditions', 'O:41:\"Darryldecode\\Cart\\CartConditionCollection\":2:{s:8:\"\0*\0items\";a:2:{s:13:\"Free Shipping\";O:26:\"Modules\\Cart\\CartCondition\":2:{s:37:\"\0Darryldecode\\Cart\\CartCondition\0args\";a:6:{s:4:\"name\";s:13:\"Free Shipping\";s:4:\"type\";s:15:\"shipping_method\";s:6:\"target\";s:5:\"total\";s:5:\"value\";i:0;s:5:\"order\";i:1;s:10:\"attributes\";a:1:{s:15:\"shipping_method\";O:23:\"Modules\\Shipping\\Method\":3:{s:4:\"name\";s:13:\"free_shipping\";s:5:\"label\";s:13:\"Free Shipping\";s:4:\"cost\";O:21:\"Modules\\Support\\Money\":2:{s:29:\"\0Modules\\Support\\Money\0amount\";i:0;s:31:\"\0Modules\\Support\\Money\0currency\";s:3:\"NGN\";}}}}s:14:\"parsedRawValue\";N;}i:1;O:26:\"Modules\\Cart\\CartCondition\":2:{s:37:\"\0Darryldecode\\Cart\\CartCondition\0args\";a:6:{s:4:\"name\";i:1;s:4:\"type\";s:3:\"tax\";s:6:\"target\";s:5:\"total\";s:5:\"value\";s:8:\"+7.5000%\";s:5:\"order\";i:3;s:10:\"attributes\";a:1:{s:11:\"tax_rate_id\";i:1;}}s:14:\"parsedRawValue\";N;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', '2026-11-30 17:26:07', '2026-11-30 18:08:41');
INSERT INTO `carts` (`id`, `data`, `created_at`, `updated_at`) VALUES
('v0JWVmlkEtJvZ0iI0BKtIsOATnQTM13rr37nBJUZ_cart_items', 'O:32:\"Darryldecode\\Cart\\CartCollection\":2:{s:8:\"\0*\0items\";a:1:{s:32:\"09b3b836ea3feec4fd5445ffdddeb999\";O:32:\"Darryldecode\\Cart\\ItemCollection\":3:{s:8:\"\0*\0items\";a:6:{s:2:\"id\";s:32:\"09b3b836ea3feec4fd5445ffdddeb999\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:5:\"price\";d:110000;s:8:\"quantity\";i:1;s:10:\"attributes\";O:41:\"Darryldecode\\Cart\\ItemAttributeCollection\":2:{s:8:\"\0*\0items\";a:6:{s:7:\"product\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:22:{s:2:\"id\";i:1;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";N;s:4:\"slug\";s:23:\"itel-power-go-iess-320t\";s:5:\"price\";s:11:\"120000.0000\";s:13:\"special_price\";s:11:\"110000.0000\";s:18:\"special_price_type\";s:5:\"fixed\";s:19:\"special_price_start\";N;s:17:\"special_price_end\";N;s:13:\"selling_price\";s:11:\"110000.0000\";s:3:\"sku\";N;s:12:\"manage_stock\";i:1;s:3:\"qty\";i:936;s:8:\"in_stock\";i:1;s:6:\"viewed\";i:4;s:9:\"is_active\";i:1;s:8:\"new_from\";N;s:6:\"new_to\";N;s:10:\"deleted_at\";N;s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 18:16:19\";s:10:\"is_virtual\";i:0;}s:11:\"\0*\0original\";a:22:{s:2:\"id\";i:1;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";N;s:4:\"slug\";s:23:\"itel-power-go-iess-320t\";s:5:\"price\";s:11:\"120000.0000\";s:13:\"special_price\";s:11:\"110000.0000\";s:18:\"special_price_type\";s:5:\"fixed\";s:19:\"special_price_start\";N;s:17:\"special_price_end\";N;s:13:\"selling_price\";s:11:\"110000.0000\";s:3:\"sku\";N;s:12:\"manage_stock\";i:1;s:3:\"qty\";i:936;s:8:\"in_stock\";i:1;s:6:\"viewed\";i:4;s:9:\"is_active\";i:1;s:8:\"new_from\";N;s:6:\"new_to\";N;s:10:\"deleted_at\";N;s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 18:16:19\";s:10:\"is_virtual\";i:0;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:4:{s:12:\"translations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:43:\"Modules\\Product\\Entities\\ProductTranslation\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:20:\"product_translations\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:6:{s:2:\"id\";i:1;s:10:\"product_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:11:\"description\";s:336:\"<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>\";s:17:\"short_description\";N;}s:11:\"\0*\0original\";a:6:{s:2:\"id\";i:1;s:10:\"product_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:25:\"ITEL POWER GO (IESS-320T)\";s:11:\"description\";s:336:\"<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>\";s:17:\"short_description\";N;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:5:\"files\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:27:\"Modules\\Media\\Entities\\File\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:5:\"files\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:10:{s:2:\"id\";i:1;s:7:\"user_id\";i:1;s:8:\"filename\";s:45:\"WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg\";s:4:\"disk\";s:14:\"public_storage\";s:4:\"path\";s:50:\"media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg\";s:9:\"extension\";s:3:\"jpg\";s:4:\"mime\";s:10:\"image/jpeg\";s:4:\"size\";s:5:\"94193\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:07\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:07\";}s:11:\"\0*\0original\";a:17:{s:2:\"id\";i:1;s:7:\"user_id\";i:1;s:8:\"filename\";s:45:\"WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg\";s:4:\"disk\";s:14:\"public_storage\";s:4:\"path\";s:50:\"media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg\";s:9:\"extension\";s:3:\"jpg\";s:4:\"mime\";s:10:\"image/jpeg\";s:4:\"size\";s:5:\"94193\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:07\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:07\";s:15:\"pivot_entity_id\";i:1;s:13:\"pivot_file_id\";i:1;s:17:\"pivot_entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:8:\"pivot_id\";i:1;s:10:\"pivot_zone\";s:10:\"base_image\";s:16:\"pivot_created_at\";s:19:\"2026-11-09 17:14:34\";s:16:\"pivot_updated_at\";s:19:\"2026-11-09 17:14:34\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:1:{s:5:\"pivot\";O:49:\"Illuminate\\Database\\Eloquent\\Relations\\MorphPivot\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:12:\"entity_files\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:0;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:7:{s:11:\"entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:9:\"entity_id\";i:1;s:7:\"file_id\";i:1;s:2:\"id\";i:1;s:4:\"zone\";s:10:\"base_image\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:34\";}s:11:\"\0*\0original\";a:7:{s:11:\"entity_type\";s:32:\"Modules\\Product\\Entities\\Product\";s:9:\"entity_id\";i:1;s:7:\"file_id\";i:1;s:2:\"id\";i:1;s:4:\"zone\";s:10:\"base_image\";s:10:\"created_at\";s:19:\"2026-11-09 17:14:34\";s:10:\"updated_at\";s:19:\"2026-11-09 17:14:34\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}s:11:\"pivotParent\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:13:\"\0*\0foreignKey\";s:9:\"entity_id\";s:13:\"\0*\0relatedKey\";s:7:\"file_id\";s:12:\"\0*\0morphType\";s:11:\"entity_type\";s:13:\"\0*\0morphClass\";s:32:\"Modules\\Product\\Entities\\Product\";}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:3:{i:0;s:2:\"id\";i:1;s:8:\"filename\";i:2;s:4:\"path\";}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"categories\";O:26:\"TypiCMS\\NestableCollection\":8:{s:8:\"\0*\0items\";a:1:{i:0;O:34:\"Modules\\Category\\Entities\\Category\":33:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:10:\"categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:8:{s:2:\"id\";i:1;s:9:\"parent_id\";N;s:4:\"slug\";s:15:\"home-appliances\";s:8:\"position\";N;s:13:\"is_searchable\";i:1;s:9:\"is_active\";i:1;s:10:\"created_at\";s:19:\"2026-11-09 17:07:52\";s:10:\"updated_at\";s:19:\"2026-11-09 17:07:52\";}s:11:\"\0*\0original\";a:10:{s:2:\"id\";i:1;s:9:\"parent_id\";N;s:4:\"slug\";s:15:\"home-appliances\";s:8:\"position\";N;s:13:\"is_searchable\";i:1;s:9:\"is_active\";i:1;s:10:\"created_at\";s:19:\"2026-11-09 17:07:52\";s:10:\"updated_at\";s:19:\"2026-11-09 17:07:52\";s:16:\"pivot_product_id\";i:1;s:17:\"pivot_category_id\";i:1;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:2:{s:13:\"is_searchable\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:2:{s:5:\"pivot\";O:44:\"Illuminate\\Database\\Eloquent\\Relations\\Pivot\":33:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:18:\"product_categories\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:0;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:2:{s:10:\"product_id\";i:1;s:11:\"category_id\";i:1;}s:11:\"\0*\0original\";a:2:{s:10:\"product_id\";i:1;s:11:\"category_id\";i:1;}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:0:{}s:10:\"\0*\0guarded\";a:0:{}s:11:\"pivotParent\";O:32:\"Modules\\Product\\Entities\\Product\":35:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:8:\"products\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:9:{s:10:\"is_virtual\";s:7:\"boolean\";s:9:\"is_active\";s:7:\"boolean\";s:19:\"special_price_start\";s:8:\"datetime\";s:17:\"special_price_end\";s:8:\"datetime\";s:8:\"new_from\";s:8:\"datetime\";s:6:\"new_to\";s:8:\"datetime\";s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:13:{i:0;s:10:\"base_image\";i:1;s:17:\"additional_images\";i:2;s:5:\"media\";i:3;s:15:\"formatted_price\";i:4;s:21:\"formatted_price_range\";i:5;s:28:\"has_percentage_special_price\";i:6;s:21:\"special_price_percent\";i:7;s:14:\"rating_percent\";i:8;s:17:\"does_manage_stock\";i:9;s:11:\"is_in_stock\";i:10;s:15:\"is_out_of_stock\";i:11;s:6:\"is_new\";i:12;s:7:\"variant\";}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:13:\"\0*\0foreignKey\";s:10:\"product_id\";s:13:\"\0*\0relatedKey\";s:11:\"category_id\";}s:12:\"translations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:1:{i:0;O:45:\"Modules\\Category\\Entities\\CategoryTranslation\":30:{s:13:\"\0*\0connection\";s:5:\"mysql\";s:8:\"\0*\0table\";s:21:\"category_translations\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:0:{}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:1;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:4:{s:2:\"id\";i:1;s:11:\"category_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:15:\"Home Appliances\";}s:11:\"\0*\0original\";a:4:{s:2:\"id\";i:1;s:11:\"category_id\";i:1;s:6:\"locale\";s:2:\"en\";s:4:\"name\";s:15:\"Home Appliances\";}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:0:{}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:0;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:4:\"name\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:1:{i:0;s:12:\"translations\";}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:5:{i:0;s:9:\"parent_id\";i:1;s:4:\"slug\";i:2;s:8:\"position\";i:3;s:13:\"is_searchable\";i:4;s:9:\"is_active\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:1:{i:0;s:4:\"name\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:8:\"\0*\0total\";i:1;s:15:\"\0*\0parentColumn\";s:9:\"parent_id\";s:33:\"\0*\0removeItemsWithMissingAncestor\";b:1;s:14:\"\0*\0indentChars\";s:8:\"    \";s:15:\"\0*\0childrenName\";s:5:\"items\";s:17:\"\0*\0parentRelation\";s:6:\"parent\";}s:8:\"taxClass\";O:29:\"Modules\\Tax\\Entities\\TaxClass\":33:{s:13:\"\0*\0connection\";N;s:8:\"\0*\0table\";s:11:\"tax_classes\";s:13:\"\0*\0primaryKey\";s:2:\"id\";s:10:\"\0*\0keyType\";s:3:\"int\";s:12:\"incrementing\";b:1;s:7:\"\0*\0with\";a:1:{i:0;s:12:\"translations\";}s:12:\"\0*\0withCount\";a:0:{}s:19:\"preventsLazyLoading\";b:0;s:10:\"\0*\0perPage\";i:15;s:6:\"exists\";b:0;s:18:\"wasRecentlyCreated\";b:0;s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:13:\"\0*\0attributes\";a:0:{}s:11:\"\0*\0original\";a:0:{}s:10:\"\0*\0changes\";a:0:{}s:8:\"\0*\0casts\";a:3:{s:10:\"start_date\";s:8:\"datetime\";s:8:\"end_date\";s:8:\"datetime\";s:10:\"deleted_at\";s:8:\"datetime\";}s:17:\"\0*\0classCastCache\";a:0:{}s:21:\"\0*\0attributeCastCache\";a:0:{}s:13:\"\0*\0dateFormat\";N;s:10:\"\0*\0appends\";a:0:{}s:19:\"\0*\0dispatchesEvents\";a:0:{}s:14:\"\0*\0observables\";a:0:{}s:12:\"\0*\0relations\";a:0:{}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:1:{i:0;s:8:\"based_on\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:20:\"translatedAttributes\";a:1:{i:0;s:5:\"label\";}s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0forceDeleting\";b:0;}}s:10:\"\0*\0touches\";a:0:{}s:10:\"timestamps\";b:1;s:13:\"usesUniqueIds\";b:0;s:9:\"\0*\0hidden\";a:0:{}s:10:\"\0*\0visible\";a:0:{}s:11:\"\0*\0fillable\";a:17:{i:0;s:8:\"brand_id\";i:1;s:12:\"tax_class_id\";i:2;s:4:\"slug\";i:3;s:3:\"sku\";i:4;s:5:\"price\";i:5;s:13:\"special_price\";i:6;s:18:\"special_price_type\";i:7;s:19:\"special_price_start\";i:8;s:17:\"special_price_end\";i:9;s:13:\"selling_price\";i:10;s:12:\"manage_stock\";i:11;s:3:\"qty\";i:12;s:8:\"in_stock\";i:13;s:10:\"is_virtual\";i:14;s:9:\"is_active\";i:15;s:8:\"new_from\";i:16;s:6:\"new_to\";}s:10:\"\0*\0guarded\";a:1:{i:0;s:1:\"*\";}s:23:\"\0*\0translatedAttributes\";a:3:{i:0;s:4:\"name\";i:1;s:11:\"description\";i:2;s:17:\"short_description\";}s:16:\"\0*\0slugAttribute\";s:4:\"name\";s:16:\"\0*\0defaultLocale\";N;s:16:\"\0*\0scoutMetadata\";a:0:{}s:16:\"\0*\0forceDeleting\";b:0;}s:7:\"variant\";N;s:4:\"item\";r:11;s:10:\"variations\";O:39:\"Illuminate\\Database\\Eloquent\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:7:\"options\";O:29:\"Illuminate\\Support\\Collection\":2:{s:8:\"\0*\0items\";a:0:{}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"created_at\";i:1796059563;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:10:\"conditions\";a:0:{}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;s:9:\"\0*\0config\";a:5:{s:14:\"format_numbers\";b:0;s:8:\"decimals\";i:0;s:9:\"dec_point\";s:1:\".\";s:13:\"thousands_sep\";s:1:\",\";s:6:\"events\";N;}}}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}', '2026-11-30 17:26:03', '2026-11-30 17:26:03'),
('zhIcCcf5NQMwyHpSD3hwOpOk4TwUCJDxG6WNZglO_cart_conditions', 'a:0:{}', '2026-11-30 17:18:28', '2026-11-30 17:18:29'),
('zhIcCcf5NQMwyHpSD3hwOpOk4TwUCJDxG6WNZglO_cart_items', 'a:0:{}', '2026-11-30 17:18:28', '2026-11-30 17:18:29'),
('ZszAdrRjPccpVKfoZa68iMAHuJC8IfB21fDQurWK_cart_conditions', 'a:0:{}', '2026-11-30 17:17:33', '2026-11-30 17:17:33'),
('ZszAdrRjPccpVKfoZa68iMAHuJC8IfB21fDQurWK_cart_items', 'a:0:{}', '2026-11-30 17:17:33', '2026-11-30 17:17:33');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `slug` varchar(191) NOT NULL,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `is_searchable` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `parent_id`, `slug`, `position`, `is_searchable`, `is_active`, `created_at`, `updated_at`) VALUES
(1, NULL, 'home-appliances', NULL, 1, 1, '2026-11-09 16:07:52', '2026-11-09 16:07:52'),
(2, NULL, 'fashion', NULL, 1, 1, '2026-11-09 16:08:06', '2026-11-09 16:08:06'),
(3, NULL, 'gadgets', NULL, 1, 1, '2026-11-09 16:08:15', '2026-11-09 16:08:15');

-- --------------------------------------------------------

--
-- Table structure for table `category_translations`
--

CREATE TABLE `category_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `category_translations`
--

INSERT INTO `category_translations` (`id`, `category_id`, `locale`, `name`) VALUES
(1, 1, 'en', 'Home Appliances'),
(2, 2, 'en', 'Fashion'),
(3, 3, 'en', 'Gadgets');

-- --------------------------------------------------------

--
-- Table structure for table `coupons`
--

CREATE TABLE `coupons` (
  `id` int(10) UNSIGNED NOT NULL,
  `code` varchar(191) NOT NULL,
  `value` decimal(18,4) UNSIGNED DEFAULT NULL,
  `is_percent` tinyint(1) NOT NULL,
  `free_shipping` tinyint(1) NOT NULL,
  `minimum_spend` decimal(18,4) UNSIGNED DEFAULT NULL,
  `maximum_spend` decimal(18,4) UNSIGNED DEFAULT NULL,
  `usage_limit_per_coupon` int(10) UNSIGNED DEFAULT NULL,
  `usage_limit_per_customer` int(10) UNSIGNED DEFAULT NULL,
  `used` int(11) NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_categories`
--

CREATE TABLE `coupon_categories` (
  `coupon_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL,
  `exclude` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_products`
--

CREATE TABLE `coupon_products` (
  `coupon_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `exclude` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `coupon_translations`
--

CREATE TABLE `coupon_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `coupon_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cross_sell_products`
--

CREATE TABLE `cross_sell_products` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `cross_sell_product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `currency_rates`
--

CREATE TABLE `currency_rates` (
  `id` int(10) UNSIGNED NOT NULL,
  `currency` varchar(191) NOT NULL,
  `rate` decimal(12,4) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `currency_rates`
--

INSERT INTO `currency_rates` (`id`, `currency`, `rate`, `created_at`, `updated_at`) VALUES
(1, 'USD', 1.0000, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(2, 'NGN', 1.0000, '2026-11-09 08:51:22', '2026-11-09 08:51:22');

-- --------------------------------------------------------

--
-- Table structure for table `default_addresses`
--

CREATE TABLE `default_addresses` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `address_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `default_addresses`
--

INSERT INTO `default_addresses` (`id`, `customer_id`, `address_id`) VALUES
(1, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `entity_files`
--

CREATE TABLE `entity_files` (
  `id` int(10) UNSIGNED NOT NULL,
  `file_id` int(10) UNSIGNED NOT NULL,
  `entity_type` varchar(191) NOT NULL,
  `entity_id` bigint(20) UNSIGNED NOT NULL,
  `zone` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `entity_files`
--

INSERT INTO `entity_files` (`id`, `file_id`, `entity_type`, `entity_id`, `zone`, `created_at`, `updated_at`) VALUES
(1, 1, 'Modules\\Product\\Entities\\Product', 1, 'base_image', '2026-11-09 16:14:34', '2026-11-09 16:14:34');

-- --------------------------------------------------------

--
-- Table structure for table `files`
--

CREATE TABLE `files` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `filename` varchar(191) NOT NULL,
  `disk` varchar(191) NOT NULL,
  `path` varchar(191) NOT NULL,
  `extension` varchar(191) NOT NULL,
  `mime` varchar(191) NOT NULL,
  `size` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `files`
--

INSERT INTO `files` (`id`, `user_id`, `filename`, `disk`, `path`, `extension`, `mime`, `size`, `created_at`, `updated_at`) VALUES
(1, 1, 'WhatsApp-Image-2026-01-26-at-10.24.17-AM.jpeg', 'public_storage', 'media/D4O7xHrNBDvY0CFVTbrQVZAnzeV406tQEG8j7D2z.jpg', 'jpg', 'image/jpeg', '94193', '2026-11-09 16:14:07', '2026-11-09 16:14:07');

-- --------------------------------------------------------

--
-- Table structure for table `flash_sales`
--

CREATE TABLE `flash_sales` (
  `id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flash_sale_products`
--

CREATE TABLE `flash_sale_products` (
  `id` int(10) UNSIGNED NOT NULL,
  `flash_sale_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `end_date` date NOT NULL,
  `price` decimal(18,4) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `position` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flash_sale_product_orders`
--

CREATE TABLE `flash_sale_product_orders` (
  `flash_sale_product_id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `flash_sale_translations`
--

CREATE TABLE `flash_sale_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `flash_sale_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `campaign_name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` int(10) UNSIGNED NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_items`
--

CREATE TABLE `menu_items` (
  `id` int(10) UNSIGNED NOT NULL,
  `menu_id` int(10) UNSIGNED NOT NULL,
  `parent_id` int(10) UNSIGNED DEFAULT NULL,
  `category_id` int(10) UNSIGNED DEFAULT NULL,
  `page_id` int(10) UNSIGNED DEFAULT NULL,
  `type` varchar(191) NOT NULL,
  `url` varchar(191) DEFAULT NULL,
  `icon` varchar(191) DEFAULT NULL,
  `target` varchar(191) NOT NULL,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `is_root` tinyint(1) NOT NULL DEFAULT 0,
  `is_fluid` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_item_translations`
--

CREATE TABLE `menu_item_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `menu_item_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `menu_translations`
--

CREATE TABLE `menu_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `menu_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `meta_data`
--

CREATE TABLE `meta_data` (
  `id` int(10) UNSIGNED NOT NULL,
  `entity_type` varchar(191) NOT NULL,
  `entity_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meta_data`
--

INSERT INTO `meta_data` (`id`, `entity_type`, `entity_id`, `created_at`, `updated_at`) VALUES
(1, 'Modules\\Brand\\Entities\\Brand', 1, '2026-11-09 16:08:34', '2026-11-09 16:08:34'),
(2, 'Modules\\Brand\\Entities\\Brand', 2, '2026-11-09 16:08:47', '2026-11-09 16:08:47'),
(3, 'Modules\\Brand\\Entities\\Brand', 3, '2026-11-09 16:09:02', '2026-11-09 16:09:02'),
(4, 'Modules\\Product\\Entities\\Product', 1, '2026-11-09 16:14:34', '2026-11-09 16:14:34'),
(5, 'Modules\\Page\\Entities\\Page', 1, '2026-11-09 16:25:20', '2026-11-09 16:25:20'),
(6, 'Modules\\Page\\Entities\\Page', 2, '2026-11-09 16:25:37', '2026-11-09 16:25:37'),
(7, 'Modules\\Page\\Entities\\Page', 3, '2026-11-09 16:25:51', '2026-11-09 16:25:51');

-- --------------------------------------------------------

--
-- Table structure for table `meta_data_translations`
--

CREATE TABLE `meta_data_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `meta_data_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `meta_title` varchar(191) DEFAULT NULL,
  `meta_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `meta_data_translations`
--

INSERT INTO `meta_data_translations` (`id`, `meta_data_id`, `locale`, `meta_title`, `meta_description`) VALUES
(1, 1, 'en', NULL, NULL),
(2, 2, 'en', NULL, NULL),
(3, 3, 'en', NULL, NULL),
(4, 5, 'en', NULL, NULL),
(5, 6, 'en', NULL, NULL),
(6, 7, 'en', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_07_02_230147_migration_cartalyst_sentinel', 1),
(2, '2014_10_14_200250_create_settings_table', 1),
(3, '2014_10_26_162751_create_files_table', 1),
(4, '2014_10_30_191858_create_pages_table', 1),
(5, '2014_11_31_125848_create_page_translations_table', 1),
(6, '2015_02_27_105241_create_entity_files_table', 1),
(7, '2015_11_20_184604486385_create_translations_table', 1),
(8, '2015_11_20_184604743083_create_translation_translations_table', 1),
(9, '2017_05_29_155126144426_create_products_table', 1),
(10, '2017_05_30_155126416338_create_product_translations_table', 1),
(11, '2017_08_02_153217_create_options_table', 1),
(12, '2017_08_02_153217_create_variations_table', 1),
(13, '2017_08_02_153348_create_option_translations_table', 1),
(14, '2017_08_02_153348_create_variation_translations_table', 1),
(15, '2017_08_02_153406_create_option_values_table', 1),
(16, '2017_08_02_153406_create_variation_values_table', 1),
(17, '2017_08_02_153736_create_option_value_translations_table', 1),
(18, '2017_08_02_153736_create_variation_value_translations_table', 1),
(19, '2017_08_03_156576_create_product_options_table', 1),
(20, '2017_08_17_170128_create_related_products_table', 1),
(21, '2017_08_17_175236_create_up_sell_products_table', 1),
(22, '2017_08_17_175828_create_cross_sell_products_table', 1),
(23, '2017_11_09_141332910964_create_categories_table', 1),
(24, '2017_11_09_141332931539_create_category_translations_table', 1),
(25, '2017_11_26_083614526622_create_meta_data_table', 1),
(26, '2017_11_26_083614526828_create_meta_data_translations_table', 1),
(27, '2018_01_24_125642_create_product_categories_table', 1),
(28, '2018_02_04_150917488267_create_coupons_table', 1),
(29, '2018_02_04_150917488698_create_coupon_translations_table', 1),
(30, '2018_03_11_181317_create_coupon_products_table', 1),
(31, '2018_03_15_091937_create_coupon_categories_table', 1),
(32, '2018_04_18_154028776225_create_reviews_table', 1),
(33, '2018_05_17_115822452977_create_currency_rates_table', 1),
(34, '2018_07_03_124153537506_create_sliders_table', 1),
(35, '2018_07_03_124153537695_create_slider_translations_table', 1),
(36, '2018_07_03_133107770172_create_slider_slides_table', 1),
(37, '2018_07_03_133107770486_create_slider_slide_translations_table', 1),
(38, '2018_07_28_190524758357_create_attribute_sets_table', 1),
(39, '2018_07_28_190524758497_create_attribute_set_translations_table', 1),
(40, '2018_07_28_190524758646_create_attributes_table', 1),
(41, '2018_07_28_190524758877_create_attribute_translations_table', 1),
(42, '2018_07_28_190524759461_create_product_attributes_table', 1),
(43, '2018_08_01_001919718631_create_tax_classes_table', 1),
(44, '2018_08_01_001919718935_create_tax_class_translations_table', 1),
(45, '2018_08_01_001919723551_create_tax_rates_table', 1),
(46, '2018_08_01_001919723781_create_tax_rate_translations_table', 1),
(47, '2018_08_03_195922206748_create_attribute_values_table', 1),
(48, '2018_08_03_195922207019_create_attribute_value_translations_table', 1),
(49, '2018_08_04_190524764275_create_product_attribute_values_table', 1),
(50, '2018_08_07_135631306565_create_orders_table', 1),
(51, '2018_08_07_135631309451_create_order_products_table', 1),
(52, '2018_08_07_135631309512_create_order_product_options_table', 1),
(53, '2018_08_07_135631309624_create_order_product_option_values_table', 1),
(54, '2018_09_11_213926106353_create_transactions_table', 1),
(55, '2018_09_19_081602135631_create_order_taxes_table', 1),
(56, '2018_09_19_103745_create_setting_translations_table', 1),
(57, '2018_10_01_224852175056_create_wish_lists_table', 1),
(58, '2018_10_04_185608_create_search_terms_table', 1),
(59, '2018_11_03_160015_create_menus_table', 1),
(60, '2018_11_03_160138_create_menu_translations_table', 1),
(61, '2018_11_03_160753_create_menu_items_table', 1),
(62, '2018_11_03_160804_create_menu_item_translation_table', 1),
(63, '2019_02_05_162605_add_position_to_slider_slides_table', 1),
(64, '2019_02_09_164343_remove_file_id_from_slider_slides_table', 1),
(65, '2019_02_09_164434_add_file_id_to_slider_slide_translations_table', 1),
(66, '2019_02_14_103408_create_attribute_categories_table', 1),
(67, '2019_08_09_164759_add_slug_column_to_attributes_table', 1),
(68, '2019_11_01_201511_add_special_price_type_column_to_products_table', 1),
(69, '2019_11_23_193101_add_value_column_to_order_product_options_table', 1),
(70, '2020_01_04_211424_add_icon_column_to_menu_items_table', 1),
(71, '2020_01_05_160502_add_direction_column_to_slider_slide_translations_table', 1),
(72, '2020_01_05_234014_add_speed_column_to_sliders_table', 1),
(73, '2020_01_05_235014_add_fade_column_to_sliders_table', 1),
(74, '2020_01_15_000346259038_create_flash_sales_table', 1),
(75, '2020_01_15_000346259349_create_flash_sale_translations_table', 1),
(76, '2020_01_23_011234_create_flash_sale_products_table', 1),
(77, '2020_01_30_015722_create_flash_sale_product_orders_table', 1),
(78, '2020_02_22_215943_delete_meta_keywords_column_from_meta_data_translations_table', 1),
(79, '2020_03_05_214602901973_create_brands_table', 1),
(80, '2020_03_05_214602902369_create_brand_translations_table', 1),
(81, '2020_03_06_234605_add_brand_id_column_to_products_table', 1),
(82, '2020_04_06_211526_add_note_column_to_orders_table', 1),
(83, '2020_04_28_034118164376_create_tags_table', 1),
(84, '2020_04_28_034118164618_create_tag_translations_table', 1),
(85, '2020_04_28_225657_create_product_tags_table', 1),
(86, '2020_05_10_041616_create_updater_scripts_table', 1),
(87, '2020_10_07_175000_create_addresses_table', 1),
(88, '2020_10_07_175004_create_default_addresses_table', 1),
(89, '2020_11_21_163822_add_downloads_columns_to_products_table', 1),
(156, '2021_01_08_203241_change_shipping_method_column_in_orders_table', 2),
(157, '2021_01_09_172744_add_phone_column_to_users_table', 2),
(158, '2021_01_11_170516_create_order_downloads_table', 2),
(159, '2023_05_04_194556_rename_column_virtual_to_is_virtual', 2),
(160, '2023_05_16_156576_create_product_variations_table', 2),
(161, '2023_05_16_170651_create_product_variants_table', 2),
(162, '2023_06_11_150030_create_order_product_variations_table', 2),
(163, '2023_06_11_150044_create_order_product_variation_values_table', 2),
(164, '2023_06_11_150456_add_product_variant_id_column_to_order_products_table', 2),
(165, '2023_11_06_084429_create_carts_table', 2),
(166, '2023_11_07_113308_add_timestamp_columns_to_related_products_table', 2),
(167, '2023_11_07_113325_add_timestamp_columns_to_up_sell_products_table', 2),
(168, '2023_11_07_113341_add_timestamp_columns_to_cross_sell_products_table', 2),
(169, '2023_11_21_164218_make_price_column_in_the_products_table_nullable', 2),
(170, '2024_02_12_115822452977_increase_currency_rate_decimal_total_digits', 2),
(171, '2024_03_13_100000_create_blog_categories_table', 2),
(172, '2024_03_13_100001_create_blog_category_translations_table', 2),
(173, '2024_03_13_100002_create_blog_tags_table', 2),
(174, '2024_03_13_100003_create_blog_tag_translations_table', 2),
(175, '2024_03_13_100004_create_blog_posts_table', 2),
(176, '2024_03_13_100005_create_blog_post_translations_table', 2),
(177, '2024_03_13_100006_create_blog_post_blog_tag_table', 2),
(178, '2026_11_27_000001_add_wallet_and_credit_score_to_users_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `options`
--

CREATE TABLE `options` (
  `id` int(10) UNSIGNED NOT NULL,
  `type` varchar(191) NOT NULL,
  `is_required` tinyint(1) NOT NULL,
  `is_global` tinyint(1) NOT NULL DEFAULT 1,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `option_translations`
--

CREATE TABLE `option_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `option_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `option_values`
--

CREATE TABLE `option_values` (
  `id` int(10) UNSIGNED NOT NULL,
  `option_id` int(10) UNSIGNED NOT NULL,
  `price` decimal(18,4) UNSIGNED DEFAULT NULL,
  `price_type` varchar(10) NOT NULL,
  `position` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `option_value_translations`
--

CREATE TABLE `option_value_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `option_value_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `label` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(10) UNSIGNED NOT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `customer_email` varchar(191) NOT NULL,
  `customer_phone` varchar(191) DEFAULT NULL,
  `customer_first_name` varchar(191) NOT NULL,
  `customer_last_name` varchar(191) NOT NULL,
  `billing_first_name` varchar(191) NOT NULL,
  `billing_last_name` varchar(191) NOT NULL,
  `billing_address_1` varchar(191) NOT NULL,
  `billing_address_2` varchar(191) DEFAULT NULL,
  `billing_city` varchar(191) NOT NULL,
  `billing_state` varchar(191) NOT NULL,
  `billing_zip` varchar(191) NOT NULL,
  `billing_country` varchar(191) NOT NULL,
  `shipping_first_name` varchar(191) NOT NULL,
  `shipping_last_name` varchar(191) NOT NULL,
  `shipping_address_1` varchar(191) NOT NULL,
  `shipping_address_2` varchar(191) DEFAULT NULL,
  `shipping_city` varchar(191) NOT NULL,
  `shipping_state` varchar(191) NOT NULL,
  `shipping_zip` varchar(191) NOT NULL,
  `shipping_country` varchar(191) NOT NULL,
  `sub_total` decimal(18,4) UNSIGNED NOT NULL,
  `shipping_method` varchar(191) DEFAULT NULL,
  `shipping_cost` decimal(18,4) UNSIGNED NOT NULL,
  `coupon_id` int(11) DEFAULT NULL,
  `discount` decimal(18,4) UNSIGNED NOT NULL,
  `total` decimal(18,4) UNSIGNED NOT NULL,
  `payment_method` varchar(191) NOT NULL,
  `currency` varchar(191) NOT NULL,
  `currency_rate` decimal(18,4) NOT NULL,
  `locale` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL,
  `note` text DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `customer_id`, `customer_email`, `customer_phone`, `customer_first_name`, `customer_last_name`, `billing_first_name`, `billing_last_name`, `billing_address_1`, `billing_address_2`, `billing_city`, `billing_state`, `billing_zip`, `billing_country`, `shipping_first_name`, `shipping_last_name`, `shipping_address_1`, `shipping_address_2`, `shipping_city`, `shipping_state`, `shipping_zip`, `shipping_country`, `sub_total`, `shipping_method`, `shipping_cost`, `coupon_id`, `discount`, `total`, `payment_method`, `currency`, `currency_rate`, `locale`, `status`, `note`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'admin@gmail.com', '09022961144', 'Ajayi', 'Martins', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 110000.0000, 'free_shipping', 0.0000, NULL, 0.0000, 110000.0000, 'creditdirect', 'NGN', 1.0000, 'en', 'pending_payment', NULL, NULL, '2026-11-09 16:38:31', '2026-11-09 16:38:31'),
(2, 1, 'admin@gmail.com', '09022961144', 'Ajayi', 'Martins', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 110000.0000, 'free_shipping', 0.0000, NULL, 0.0000, 110000.0000, 'creditdirect', 'NGN', 1.0000, 'en', 'pending_payment', NULL, NULL, '2026-11-09 16:38:40', '2026-11-09 16:38:40'),
(3, 1, 'admin@gmail.com', '09022961144', 'Ajayi', 'Martins', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 110000.0000, 'free_shipping', 0.0000, NULL, 0.0000, 110000.0000, 'creditdirect', 'NGN', 1.0000, 'en', 'pending_payment', NULL, NULL, '2026-11-09 16:47:10', '2026-11-09 16:47:10'),
(4, 1, 'admin@gmail.com', '09022961144', 'Ajayi', 'Martins', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 'Ajayi', 'Martins', 'magbo estate', NULL, 'Magbo estate, Ogijo', 'OG', '102441', 'NG', 110000.0000, 'free_shipping', 0.0000, NULL, 0.0000, 110000.0000, 'creditdirect', 'NGN', 1.0000, 'en', 'pending', NULL, NULL, '2026-11-09 17:06:22', '2026-11-09 17:06:47');

-- --------------------------------------------------------

--
-- Table structure for table `order_downloads`
--

CREATE TABLE `order_downloads` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `file_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_products`
--

CREATE TABLE `order_products` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `product_variant_id` bigint(20) UNSIGNED DEFAULT NULL,
  `unit_price` decimal(18,4) UNSIGNED NOT NULL,
  `qty` int(11) NOT NULL,
  `line_total` decimal(18,4) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `order_products`
--

INSERT INTO `order_products` (`id`, `order_id`, `product_id`, `product_variant_id`, `unit_price`, `qty`, `line_total`) VALUES
(1, 1, 1, NULL, 110000.0000, 1, 110000.0000),
(2, 2, 1, NULL, 110000.0000, 1, 110000.0000),
(3, 3, 1, NULL, 110000.0000, 1, 110000.0000),
(4, 4, 1, NULL, 110000.0000, 1, 110000.0000);

-- --------------------------------------------------------

--
-- Table structure for table `order_product_options`
--

CREATE TABLE `order_product_options` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_product_id` int(10) UNSIGNED NOT NULL,
  `option_id` int(10) UNSIGNED NOT NULL,
  `value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_product_option_values`
--

CREATE TABLE `order_product_option_values` (
  `order_product_option_id` int(10) UNSIGNED NOT NULL,
  `option_value_id` int(10) UNSIGNED NOT NULL,
  `price` decimal(18,4) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_product_variations`
--

CREATE TABLE `order_product_variations` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_product_id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `type` varchar(191) NOT NULL,
  `value` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_product_variation_values`
--

CREATE TABLE `order_product_variation_values` (
  `order_product_variation_id` int(10) UNSIGNED NOT NULL,
  `variation_value_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `order_taxes`
--

CREATE TABLE `order_taxes` (
  `order_id` int(10) UNSIGNED NOT NULL,
  `tax_rate_id` int(10) UNSIGNED NOT NULL,
  `amount` decimal(15,4) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pages`
--

CREATE TABLE `pages` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pages`
--

INSERT INTO `pages` (`id`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'terms-condition', 1, '2026-11-09 16:25:20', '2026-11-09 16:25:20'),
(2, 'privacy-policy', 1, '2026-11-09 16:25:37', '2026-11-09 16:25:37'),
(3, 'refund-policy', 1, '2026-11-09 16:25:51', '2026-11-09 16:25:51');

-- --------------------------------------------------------

--
-- Table structure for table `page_translations`
--

CREATE TABLE `page_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `page_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `body` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `page_translations`
--

INSERT INTO `page_translations` (`id`, `page_id`, `locale`, `name`, `body`) VALUES
(1, 1, 'en', 'Terms & Condition', '<p>Terms &amp; Condition</p>'),
(2, 2, 'en', 'Privacy Policy', '<p>Privacy Policy</p>'),
(3, 3, 'en', 'Refund Policy', '<p>Refund Policy</p>');

-- --------------------------------------------------------

--
-- Table structure for table `persistences`
--

CREATE TABLE `persistences` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `code` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `persistences`
--

INSERT INTO `persistences` (`id`, `user_id`, `code`, `created_at`, `updated_at`) VALUES
(1, 1, '5rwycPShedDqxsjM5pTAQqHndPyH0lxA', '2026-11-09 13:47:25', '2026-11-09 13:47:25'),
(2, 1, '7BNqiJjygPEfwqMTxQsKax9ECwh0dDRH', '2026-11-09 21:00:10', '2026-11-09 21:00:10'),
(3, 1, 'b54JgSfjxYUHGDwXMJ5NIsJEPM6hFXuE', '2026-11-27 06:56:16', '2026-11-27 06:56:16'),
(4, 1, 'ZhpzRwTD8mQfhW04miExNzuwgXDUm2By', '2026-11-27 06:59:06', '2026-11-27 06:59:06'),
(5, 1, 'BTHmHMALm0qKtlh0Tn3di80uCZnk0h2L', '2026-11-27 07:07:20', '2026-11-27 07:07:20'),
(6, 1, 'YR9k4sk13PDJMFJaVGYQqZcidSyWkdLz', '2026-11-29 20:28:03', '2026-11-29 20:28:03'),
(7, 1, 'L0b6PRwuXuNAbLB4URaTnIr6lOi22YZt', '2026-11-29 20:47:22', '2026-11-29 20:47:22'),
(8, 1, 'ldpIl6qZqX1GHcXVFWKqP5NGEJLH0oJt', '2026-11-29 20:47:48', '2026-11-29 20:47:48'),
(9, 1, 'ukWlfYAfiPUcqgaHDZFxepxR9sAGXbt2', '2026-11-29 20:48:46', '2026-11-29 20:48:46'),
(10, 1, 'F7DhytlzUfXd8y60Et5acjX21FAGafzf', '2026-11-29 20:51:44', '2026-11-29 20:51:44'),
(11, 1, 'YDeQZo7i4baMmJkm7Kth9SZQZqYS5wtE', '2026-11-29 20:53:06', '2026-11-29 20:53:06'),
(12, 1, 'RlEShTzkJLfhLxDQGImuYVozULwMqKb2', '2026-11-30 17:05:16', '2026-11-30 17:05:16'),
(13, 1, '4ZIxUodT64y4SKmcM08EY1Nq1zHn9Ugg', '2026-11-30 17:28:30', '2026-11-30 17:28:30');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `brand_id` int(10) UNSIGNED DEFAULT NULL,
  `tax_class_id` int(10) UNSIGNED DEFAULT NULL,
  `slug` varchar(191) NOT NULL,
  `price` decimal(18,4) DEFAULT NULL,
  `special_price` decimal(18,4) UNSIGNED DEFAULT NULL,
  `special_price_type` varchar(191) DEFAULT NULL,
  `special_price_start` date DEFAULT NULL,
  `special_price_end` date DEFAULT NULL,
  `selling_price` decimal(18,4) UNSIGNED DEFAULT NULL,
  `sku` varchar(191) DEFAULT NULL,
  `manage_stock` tinyint(1) NOT NULL DEFAULT 0,
  `qty` int(11) DEFAULT NULL,
  `in_stock` tinyint(1) NOT NULL DEFAULT 1,
  `viewed` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL,
  `new_from` datetime DEFAULT NULL,
  `new_to` datetime DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `is_virtual` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `brand_id`, `tax_class_id`, `slug`, `price`, `special_price`, `special_price_type`, `special_price_start`, `special_price_end`, `selling_price`, `sku`, `manage_stock`, `qty`, `in_stock`, `viewed`, `is_active`, `new_from`, `new_to`, `deleted_at`, `created_at`, `updated_at`, `is_virtual`) VALUES
(1, 1, NULL, 'itel-power-go-iess-320t', 120000.0000, 110000.0000, 'fixed', NULL, NULL, 110000.0000, NULL, 1, 936, 1, 4, 1, NULL, NULL, NULL, '2026-11-09 16:14:34', '2026-11-09 17:16:19', 0);

-- --------------------------------------------------------

--
-- Table structure for table `product_attributes`
--

CREATE TABLE `product_attributes` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `attribute_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_attribute_values`
--

CREATE TABLE `product_attribute_values` (
  `product_attribute_id` int(10) UNSIGNED NOT NULL,
  `attribute_value_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_categories`
--

CREATE TABLE `product_categories` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `category_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_categories`
--

INSERT INTO `product_categories` (`product_id`, `category_id`) VALUES
(1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `product_options`
--

CREATE TABLE `product_options` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `option_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_tags`
--

CREATE TABLE `product_tags` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `tag_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_translations`
--

CREATE TABLE `product_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL,
  `description` longtext NOT NULL,
  `short_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `product_translations`
--

INSERT INTO `product_translations` (`id`, `product_id`, `locale`, `name`, `description`, `short_description`) VALUES
(1, 1, 'en', 'ITEL POWER GO (IESS-320T)', '<ul>\n<li>IESS-320T</li>\n<li>100,000mah(100Ah) &ndash; 320Wh &ndash; A Grade LFP</li>\n<li>Cell: 3000cycles</li>\n<li>Multi Charge Mode: PV/DC/Type-C</li>\n<li>Max.Charge Power:100W</li>\n<li>8 Outputs Ports: Type-C x2/USBA x4/DC5521 x2.</li>\n<li>Output Power: 130Watts</li>\n<li>65W Fast charging</li>\n<li>Led Light &amp; SOS mode</li>\n</ul>', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_variants`
--

CREATE TABLE `product_variants` (
  `id` int(10) UNSIGNED NOT NULL,
  `uid` varchar(191) NOT NULL,
  `uids` text NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(191) NOT NULL,
  `price` decimal(18,4) UNSIGNED DEFAULT NULL,
  `special_price` decimal(18,4) UNSIGNED DEFAULT NULL,
  `special_price_type` varchar(191) DEFAULT NULL,
  `special_price_start` date DEFAULT NULL,
  `special_price_end` date DEFAULT NULL,
  `selling_price` decimal(18,4) UNSIGNED DEFAULT NULL,
  `sku` varchar(191) DEFAULT NULL,
  `manage_stock` tinyint(1) DEFAULT NULL,
  `qty` int(11) DEFAULT NULL,
  `in_stock` tinyint(1) DEFAULT NULL,
  `is_default` tinyint(1) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT NULL,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `product_variations`
--

CREATE TABLE `product_variations` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `related_products`
--

CREATE TABLE `related_products` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `related_product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reminders`
--

CREATE TABLE `reminders` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `code` varchar(191) NOT NULL,
  `completed` tinyint(1) NOT NULL DEFAULT 0,
  `completed_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `reviews`
--

CREATE TABLE `reviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `reviewer_id` int(10) UNSIGNED DEFAULT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `rating` int(11) NOT NULL,
  `reviewer_name` varchar(191) NOT NULL,
  `comment` text NOT NULL,
  `is_approved` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(10) UNSIGNED NOT NULL,
  `permissions` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `permissions`, `created_at`, `updated_at`) VALUES
(1, '{\"admin.users.index\":true,\"admin.users.create\":true,\"admin.users.edit\":true,\"admin.users.destroy\":true,\"admin.roles.index\":true,\"admin.roles.create\":true,\"admin.roles.edit\":true,\"admin.roles.destroy\":true,\"admin.products.index\":true,\"admin.products.create\":true,\"admin.products.edit\":true,\"admin.products.destroy\":true,\"admin.brands.index\":true,\"admin.brands.create\":true,\"admin.brands.edit\":true,\"admin.brands.destroy\":true,\"admin.attributes.index\":true,\"admin.attributes.create\":true,\"admin.attributes.edit\":true,\"admin.attributes.destroy\":true,\"admin.attribute_sets.index\":true,\"admin.attribute_sets.create\":true,\"admin.attribute_sets.edit\":true,\"admin.attribute_sets.destroy\":true,\"admin.variations.index\":true,\"admin.variations.create\":true,\"admin.variations.edit\":true,\"admin.variations.destroy\":true,\"admin.options.index\":true,\"admin.options.create\":true,\"admin.options.edit\":true,\"admin.options.destroy\":true,\"admin.filters.index\":true,\"admin.filters.create\":true,\"admin.filters.edit\":true,\"admin.filters.destroy\":true,\"admin.reviews.index\":true,\"admin.reviews.create\":true,\"admin.reviews.edit\":true,\"admin.reviews.destroy\":true,\"admin.categories.index\":true,\"admin.categories.create\":true,\"admin.categories.edit\":true,\"admin.categories.destroy\":true,\"admin.tags.index\":true,\"admin.tags.create\":true,\"admin.tags.edit\":true,\"admin.tags.destroy\":true,\"admin.orders.index\":true,\"admin.orders.show\":true,\"admin.orders.edit\":true,\"admin.flash_sales.index\":true,\"admin.flash_sales.create\":true,\"admin.flash_sales.edit\":true,\"admin.flash_sales.destroy\":true,\"admin.transactions.index\":true,\"admin.coupons.index\":true,\"admin.coupons.create\":true,\"admin.coupons.edit\":true,\"admin.coupons.destroy\":true,\"admin.menus.index\":true,\"admin.menus.create\":true,\"admin.menus.edit\":true,\"admin.menus.destroy\":true,\"admin.menu_items.index\":true,\"admin.menu_items.create\":true,\"admin.menu_items.edit\":true,\"admin.menu_items.destroy\":true,\"admin.blog_posts.index\":true,\"admin.blog_posts.create\":true,\"admin.blog_posts.edit\":true,\"admin.blog_posts.destroy\":true,\"admin.blog_categories.index\":true,\"admin.blog_categories.create\":true,\"admin.blog_categories.edit\":true,\"admin.blog_categories.destroy\":true,\"admin.blog_tags.index\":true,\"admin.blog_tags.create\":true,\"admin.blog_tags.edit\":true,\"admin.blog_tags.destroy\":true,\"admin.media.index\":true,\"admin.media.create\":true,\"admin.media.destroy\":true,\"admin.pages.index\":true,\"admin.pages.create\":true,\"admin.pages.edit\":true,\"admin.pages.destroy\":true,\"admin.currency_rates.index\":true,\"admin.currency_rates.edit\":true,\"admin.taxes.index\":true,\"admin.taxes.create\":true,\"admin.taxes.edit\":true,\"admin.taxes.destroy\":true,\"admin.translations.index\":true,\"admin.translations.edit\":true,\"admin.sliders.index\":true,\"admin.sliders.create\":true,\"admin.sliders.edit\":true,\"admin.sliders.destroy\":true,\"admin.reports.index\":true,\"admin.settings.edit\":true,\"admin.storefront.edit\":true}', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(2, NULL, '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(3, '{\"admin.users.index\":true,\"admin.users.create\":true,\"admin.users.edit\":true,\"admin.users.destroy\":true,\"admin.roles.index\":true,\"admin.roles.create\":true,\"admin.roles.edit\":true,\"admin.roles.destroy\":true,\"admin.products.index\":true,\"admin.products.create\":true,\"admin.products.edit\":true,\"admin.products.destroy\":true,\"admin.brands.index\":true,\"admin.brands.create\":true,\"admin.brands.edit\":true,\"admin.brands.destroy\":true,\"admin.attributes.index\":true,\"admin.attributes.create\":true,\"admin.attributes.edit\":true,\"admin.attributes.destroy\":true,\"admin.attribute_sets.index\":true,\"admin.attribute_sets.create\":true,\"admin.attribute_sets.edit\":true,\"admin.attribute_sets.destroy\":true,\"admin.variations.index\":true,\"admin.variations.create\":true,\"admin.variations.edit\":true,\"admin.variations.destroy\":true,\"admin.options.index\":true,\"admin.options.create\":true,\"admin.options.edit\":true,\"admin.options.destroy\":true,\"admin.filters.index\":true,\"admin.filters.create\":true,\"admin.filters.edit\":true,\"admin.filters.destroy\":true,\"admin.reviews.index\":true,\"admin.reviews.create\":true,\"admin.reviews.edit\":true,\"admin.reviews.destroy\":true,\"admin.categories.index\":true,\"admin.categories.create\":true,\"admin.categories.edit\":true,\"admin.categories.destroy\":true,\"admin.tags.index\":true,\"admin.tags.create\":true,\"admin.tags.edit\":true,\"admin.tags.destroy\":true,\"admin.orders.index\":true,\"admin.orders.show\":true,\"admin.orders.edit\":true,\"admin.flash_sales.index\":true,\"admin.flash_sales.create\":true,\"admin.flash_sales.edit\":true,\"admin.flash_sales.destroy\":true,\"admin.transactions.index\":true,\"admin.coupons.index\":true,\"admin.coupons.create\":true,\"admin.coupons.edit\":true,\"admin.coupons.destroy\":true,\"admin.menus.index\":true,\"admin.menus.create\":true,\"admin.menus.edit\":true,\"admin.menus.destroy\":true,\"admin.menu_items.index\":true,\"admin.menu_items.create\":true,\"admin.menu_items.edit\":true,\"admin.menu_items.destroy\":true,\"admin.blog_posts.index\":true,\"admin.blog_posts.create\":true,\"admin.blog_posts.edit\":true,\"admin.blog_posts.destroy\":true,\"admin.blog_categories.index\":true,\"admin.blog_categories.create\":true,\"admin.blog_categories.edit\":true,\"admin.blog_categories.destroy\":true,\"admin.blog_tags.index\":true,\"admin.blog_tags.create\":true,\"admin.blog_tags.edit\":true,\"admin.blog_tags.destroy\":true,\"admin.media.index\":true,\"admin.media.create\":true,\"admin.media.destroy\":true,\"admin.pages.index\":true,\"admin.pages.create\":true,\"admin.pages.edit\":true,\"admin.pages.destroy\":true,\"admin.currency_rates.index\":true,\"admin.currency_rates.edit\":true,\"admin.taxes.index\":true,\"admin.taxes.create\":true,\"admin.taxes.edit\":true,\"admin.taxes.destroy\":true,\"admin.translations.index\":true,\"admin.translations.edit\":true,\"admin.sliders.index\":true,\"admin.sliders.create\":true,\"admin.sliders.edit\":true,\"admin.sliders.destroy\":true,\"admin.reports.index\":true,\"admin.settings.edit\":true,\"admin.storefront.edit\":true}', '2026-11-09 14:48:37', '2026-11-09 14:48:37'),
(4, NULL, '2026-11-09 14:48:37', '2026-11-09 14:48:37');

-- --------------------------------------------------------

--
-- Table structure for table `role_translations`
--

CREATE TABLE `role_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_translations`
--

INSERT INTO `role_translations` (`id`, `role_id`, `locale`, `name`) VALUES
(1, 1, 'en', 'Admin'),
(2, 2, 'en', 'Customer'),
(3, 3, 'en', 'Admin'),
(4, 4, 'en', 'Customer');

-- --------------------------------------------------------

--
-- Table structure for table `search_terms`
--

CREATE TABLE `search_terms` (
  `id` int(10) UNSIGNED NOT NULL,
  `term` varchar(191) NOT NULL,
  `results` int(10) UNSIGNED NOT NULL,
  `hits` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` int(10) UNSIGNED NOT NULL,
  `key` varchar(191) NOT NULL,
  `is_translatable` tinyint(1) NOT NULL DEFAULT 0,
  `plain_value` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`id`, `key`, `is_translatable`, `plain_value`, `created_at`, `updated_at`) VALUES
(1, 'store_name', 1, NULL, '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(2, 'store_email', 0, 's:19:\"admin@edocredit.com\";', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(3, 'store_phone', 0, 's:11:\"07440621654\";', '2026-11-09 07:46:58', '2026-11-09 14:48:37'),
(4, 'search_engine', 0, 's:5:\"mysql\";', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(5, 'algolia_app_id', 0, 'N;', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(6, 'algolia_secret', 0, 'N;', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(7, 'meilisearch_host', 0, 'N;', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(8, 'meilisearch_key', 0, 'N;', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(9, 'supported_countries', 0, 'a:1:{i:0;s:2:\"NG\";}', '2026-11-09 07:46:58', '2026-11-09 21:03:07'),
(10, 'default_country', 0, 's:2:\"NG\";', '2026-11-09 07:46:58', '2026-11-09 21:03:07'),
(11, 'supported_locales', 0, 'a:1:{i:0;s:2:\"en\";}', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(12, 'default_locale', 0, 's:2:\"en\";', '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(13, 'default_timezone', 0, 's:12:\"Africa/Lagos\";', '2026-11-09 07:46:58', '2026-11-09 21:03:07'),
(14, 'customer_role', 0, 's:1:\"2\";', '2026-11-09 07:46:58', '2026-11-09 21:03:07'),
(15, 'reviews_enabled', 0, 's:1:\"1\";', '2026-11-09 07:46:58', '2026-11-09 21:03:07'),
(16, 'auto_approve_reviews', 0, 's:1:\"1\";', '2026-11-09 07:46:58', '2026-11-09 21:03:08'),
(17, 'cookie_bar_enabled', 0, 's:1:\"1\";', '2026-11-09 07:46:58', '2026-11-09 21:03:08'),
(18, 'supported_currencies', 0, 'a:1:{i:0;s:3:\"NGN\";}', '2026-11-09 07:46:59', '2026-11-09 16:04:00'),
(19, 'default_currency', 0, 's:3:\"NGN\";', '2026-11-09 07:46:59', '2026-11-09 16:04:00'),
(20, 'send_order_invoice_email', 0, 'b:0;', '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(21, 'newsletter_enabled', 0, 's:1:\"0\";', '2026-11-09 07:46:59', '2026-11-09 21:03:09'),
(22, 'local_pickup_cost', 0, 's:4:\"2000\";', '2026-11-09 07:46:59', '2026-11-09 16:38:05'),
(23, 'flat_rate_cost', 0, 's:1:\"0\";', '2026-11-09 07:46:59', '2026-11-09 21:03:09'),
(24, 'pwa_direction', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(25, 'free_shipping_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(26, 'local_pickup_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(27, 'flat_rate_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(28, 'paypal_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(29, 'paypal_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(30, 'stripe_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(31, 'stripe_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(32, 'paytm_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(33, 'paytm_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(34, 'razorpay_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(35, 'razorpay_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(36, 'instamojo_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(37, 'instamojo_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(38, 'authorizenet_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(39, 'authorizenet_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(40, 'paystack_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(41, 'paystack_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(42, 'mercadopago_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(43, 'mercadopago_description', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(44, 'flutterwave_label', 1, NULL, '2026-11-09 07:46:59', '2026-11-09 07:46:59'),
(45, 'flutterwave_description', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(46, 'iyzico_label', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(47, 'iyzico_description', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(48, 'payfast_label', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(49, 'payfast_description', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(50, 'cod_label', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(51, 'cod_description', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(52, 'bank_transfer_label', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(53, 'bank_transfer_description', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(54, 'check_payment_label', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(55, 'check_payment_description', 1, NULL, '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(56, 'storefront_copyright_text', 0, 's:92:\"Copyright © <a href=\"{{ store_url }}\">{{ store_name }}</a> {{ year }}. All rights reserved.\";', '2026-11-09 07:47:00', '2026-11-09 07:47:00'),
(57, 'maintenance_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:47', '2026-11-09 13:49:47'),
(58, 'store_tagline', 1, NULL, '2026-11-09 13:49:47', '2026-11-09 13:49:47'),
(59, 'bank_transfer_instructions', 1, NULL, '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(60, 'check_payment_instructions', 1, NULL, '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(61, 'store_address_1', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(62, 'store_address_2', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(63, 'store_city', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(64, 'store_country', 0, 's:2:\"NG\";', '2026-11-09 13:49:48', '2026-11-09 08:50:33'),
(65, 'store_state', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(66, 'store_zip', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(67, 'store_phone_hide', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 16:03:32'),
(68, 'store_email_hide', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 16:03:32'),
(69, 'pwa_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(70, 'pwa_theme_color', 0, 's:7:\"#000000\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(71, 'pwa_background_color', 0, 's:7:\"#000000\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(72, 'pwa_status_bar', 0, 's:7:\"#000000\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(73, 'pwa_display', 0, 's:10:\"fullscreen\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(74, 'pwa_orientation', 0, 's:3:\"any\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(75, 'currency_rate_exchange_service', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(76, 'fixer_access_key', 0, 's:8:\"password\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(77, 'forge_api_key', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(78, 'currency_data_feed_api_key', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(79, 'auto_refresh_currency_rates', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(80, 'auto_refresh_currency_rate_frequency', 0, 's:5:\"daily\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(81, 'sms_from', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(82, 'sms_service', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(83, 'vonage_key', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(84, 'vonage_secret', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(85, 'twilio_sid', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(86, 'twilio_token', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(87, 'welcome_sms', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(88, 'new_order_admin_sms', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(89, 'new_order_sms', 0, 's:1:\"0\";', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(90, 'mail_from_address', 0, 'N;', '2026-11-09 13:49:48', '2026-11-09 13:49:48'),
(91, 'mail_from_name', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(92, 'mail_host', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(93, 'mail_port', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(94, 'mail_username', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(95, 'mail_password', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(96, 'mail_encryption', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(97, 'welcome_email', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(98, 'admin_order_email', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(99, 'invoice_email', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(100, 'mailchimp_api_key', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(101, 'mailchimp_list_id', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(102, 'google_recaptcha_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(103, 'google_recaptcha_site_key', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(104, 'google_recaptcha_secret_key', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(105, 'custom_header_assets', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(106, 'custom_footer_assets', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(107, 'facebook_login_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(108, 'facebook_login_app_id', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(109, 'facebook_login_app_secret', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(110, 'google_login_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(111, 'google_login_client_id', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(112, 'google_login_client_secret', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(113, 'free_shipping_enabled', 0, 's:1:\"1\";', '2026-11-09 13:49:49', '2026-11-09 16:37:51'),
(114, 'free_shipping_min_amount', 0, 's:6:\"100000\";', '2026-11-09 13:49:49', '2026-11-09 16:37:51'),
(115, 'local_pickup_enabled', 0, 's:1:\"1\";', '2026-11-09 13:49:49', '2026-11-09 16:38:05'),
(116, 'flat_rate_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(117, 'paypal_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(118, 'paypal_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(119, 'paypal_client_id', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(120, 'paypal_secret', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(121, 'stripe_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(122, 'stripe_publishable_key', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(123, 'stripe_secret_key', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(124, 'stripe_integration_type', 0, 's:13:\"embedded_form\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(125, 'paytm_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(126, 'paytm_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(127, 'paytm_merchant_id', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(128, 'paytm_merchant_key', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(129, 'razorpay_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(130, 'razorpay_key_id', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(131, 'razorpay_key_secret', 0, 'N;', '2026-11-09 13:49:49', '2026-11-09 13:49:49'),
(132, 'instamojo_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(133, 'instamojo_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(134, 'instamojo_api_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(135, 'instamojo_auth_token', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(136, 'paystack_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(137, 'paystack_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(138, 'paystack_public_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(139, 'paystack_secret_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(140, 'authorizenet_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(141, 'authorizenet_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(142, 'authorizenet_merchant_login_id', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(143, 'authorizenet_merchant_transaction_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(144, 'mercadopago_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(145, 'mercadopago_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(146, 'mercadopago_supported_currency', 0, 's:3:\"UYU\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(147, 'mercadopago_public_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(148, 'mercadopago_access_token', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(149, 'flutterwave_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(150, 'flutterwave_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(151, 'flutterwave_public_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(152, 'flutterwave_secret_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(153, 'flutterwave_encryption_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(154, 'iyzico_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(155, 'iyzico_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(156, 'iyzico_api_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(157, 'iyzico_api_secret', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(158, 'payfast_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(159, 'payfast_test_mode', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(160, 'payfast_merchant_id', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(161, 'payfast_merchant_key', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(162, 'payfast_passphrase', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(163, 'cod_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(164, 'bank_transfer_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(165, 'check_payment_enabled', 0, 's:1:\"0\";', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(166, 'sms_order_statuses', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(167, 'email_order_statuses', 0, 'N;', '2026-11-09 13:49:50', '2026-11-09 13:49:50'),
(168, 'tab', 0, 's:12:\"creditdirect\";', '2026-11-09 13:49:50', '2026-11-27 06:59:21'),
(169, 'creditdirect_label', 1, NULL, '2026-11-09 14:48:37', '2026-11-09 14:48:37'),
(170, 'creditdirect_description', 1, NULL, '2026-11-09 14:48:37', '2026-11-09 14:48:37'),
(171, 'creditdirect_enabled', 0, 's:1:\"0\";', '2026-11-09 21:03:09', '2026-11-30 17:24:37'),
(172, 'creditdirect_test_mode', 0, 's:1:\"0\";', '2026-11-09 21:03:09', '2026-11-09 21:03:09'),
(173, 'creditdirect_public_key', 0, 's:32:\"0efa94de66d4451ab8e397a176c13c12\";', '2026-11-09 21:03:09', '2026-11-09 16:35:47'),
(174, 'creditdirect_private_key', 0, 's:64:\"798f33206e9bd79e8eedc245a2a818c3b74a907facb4f4077ed4675690dbc9fe\";', '2026-11-09 21:03:09', '2026-11-09 16:35:47'),
(175, 'storefront_product_tabs_1_section_enabled', 0, 'b:1;', '2026-11-09 16:29:30', '2026-11-09 16:29:30'),
(176, 'storefront_product_tabs_1_section_tab_1_product_type', 0, 's:15:\"latest_products\";', '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(177, 'storefront_product_tabs_1_section_tab_1_products_limit', 0, 'i:10;', '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(178, 'storefront_product_grid_section_enabled', 0, 'b:1;', '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(179, 'storefront_product_grid_section_tab_1_product_type', 0, 's:15:\"latest_products\";', '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(180, 'storefront_product_grid_section_tab_1_products_limit', 0, 'i:12;', '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(181, 'storefront_product_tabs_1_section_tab_1_title', 1, NULL, '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(182, 'storefront_product_grid_section_tab_1_title', 1, NULL, '2026-11-09 16:29:31', '2026-11-09 16:29:31'),
(183, 'wallet_enabled', 0, 's:1:\"1\";', '2026-11-27 06:43:07', '2026-11-27 06:58:55'),
(184, 'wallet_label', 1, NULL, '2026-11-27 06:43:08', '2026-11-27 06:43:08'),
(185, 'wallet_description', 1, NULL, '2026-11-27 06:43:08', '2026-11-27 06:43:08'),
(186, 'creditdirect_whatsapp_number', 0, 's:11:\"09022961144\";', '2026-11-27 06:58:55', '2026-11-27 06:59:19');

-- --------------------------------------------------------

--
-- Table structure for table `setting_translations`
--

CREATE TABLE `setting_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `setting_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `value` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `setting_translations`
--

INSERT INTO `setting_translations` (`id`, `setting_id`, `locale`, `value`) VALUES
(1, 1, 'en', 's:10:\"EdoCredits\";'),
(2, 24, 'en', 's:4:\"auto\";'),
(3, 25, 'en', 's:13:\"Free Shipping\";'),
(4, 26, 'en', 's:12:\"Local Pickup\";'),
(5, 27, 'en', 's:9:\"Flat Rate\";'),
(6, 28, 'en', 's:6:\"PayPal\";'),
(7, 29, 'en', 's:28:\"Pay via your PayPal account.\";'),
(8, 30, 'en', 's:6:\"Stripe\";'),
(9, 31, 'en', 's:29:\"Pay via credit or debit card.\";'),
(10, 32, 'en', 's:5:\"Paytm\";'),
(11, 33, 'en', 's:103:\"The best payment gateway provider in India for e-payment through credit card, debit card & net banking.\";'),
(12, 34, 'en', 's:8:\"Razorpay\";'),
(13, 35, 'en', 's:74:\"Pay securely by Credit or Debit card or Internet Banking through Razorpay.\";'),
(14, 36, 'en', 's:9:\"Instamojo\";'),
(15, 37, 'en', 's:16:\"CC/DB/NB/Wallets\";'),
(16, 38, 'en', 's:13:\"Authorize.net\";'),
(17, 39, 'en', 's:33:\"Accept payments anytime, anywhere\";'),
(18, 40, 'en', 's:8:\"Paystack\";'),
(19, 41, 'en', 's:45:\"Modern online and offline payments for Africa\";'),
(20, 42, 'en', 's:12:\"Mercado Pago\";'),
(21, 43, 'en', 's:36:\"From now on, do more with your money\";'),
(22, 44, 'en', 's:11:\"Flutterwave\";'),
(23, 45, 'en', 's:40:\"Endless possibilities for every business\";'),
(24, 46, 'en', 's:6:\"Iyzico\";'),
(25, 47, 'en', 's:33:\"Pay for your shopping with iyzico\";'),
(26, 48, 'en', 's:7:\"Payfast\";'),
(27, 49, 'en', 's:31:\"Online Payments In South Africa\";'),
(28, 50, 'en', 's:16:\"Cash On Delivery\";'),
(29, 51, 'en', 's:28:\"Pay with cash upon delivery.\";'),
(30, 52, 'en', 's:13:\"Bank Transfer\";'),
(31, 53, 'en', 's:100:\"Make your payment directly into our bank account. Please use your Order ID as the payment reference.\";'),
(32, 54, 'en', 's:19:\"Check / Money Order\";'),
(33, 55, 'en', 's:33:\"Please send a check to our store.\";'),
(34, 58, 'en', 's:18:\"Buy now, Pay Later\";'),
(35, 59, 'en', 'N;'),
(36, 60, 'en', 'N;'),
(37, 169, 'en', 's:13:\"Credit Direct\";'),
(38, 170, 'en', 's:43:\"Buy Now, Pay Later with Credit Direct BNPL.\";'),
(39, 181, 'en', 's:17:\"Featured Products\";'),
(40, 182, 'en', 's:15:\"Latest Products\";'),
(41, 184, 'en', 's:14:\"Account Wallet\";'),
(42, 185, 'en', 's:50:\"Pay seamlessly with your available wallet balance.\";');

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` int(10) UNSIGNED NOT NULL,
  `speed` int(11) DEFAULT NULL,
  `autoplay` tinyint(1) DEFAULT NULL,
  `autoplay_speed` int(11) DEFAULT NULL,
  `fade` tinyint(1) NOT NULL DEFAULT 0,
  `dots` tinyint(1) DEFAULT NULL,
  `arrows` tinyint(1) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slider_slides`
--

CREATE TABLE `slider_slides` (
  `id` int(10) UNSIGNED NOT NULL,
  `slider_id` int(10) UNSIGNED NOT NULL,
  `options` text DEFAULT NULL,
  `call_to_action_url` varchar(191) DEFAULT NULL,
  `open_in_new_window` tinyint(1) DEFAULT NULL,
  `position` int(11) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slider_slide_translations`
--

CREATE TABLE `slider_slide_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `slider_slide_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `file_id` int(10) UNSIGNED DEFAULT NULL,
  `caption_1` varchar(191) DEFAULT NULL,
  `caption_2` varchar(191) DEFAULT NULL,
  `call_to_action_text` varchar(191) DEFAULT NULL,
  `direction` varchar(191) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `slider_translations`
--

CREATE TABLE `slider_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `slider_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `id` int(10) UNSIGNED NOT NULL,
  `slug` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tag_translations`
--

CREATE TABLE `tag_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `tag_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tax_classes`
--

CREATE TABLE `tax_classes` (
  `id` int(10) UNSIGNED NOT NULL,
  `based_on` varchar(191) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tax_classes`
--

INSERT INTO `tax_classes` (`id`, `based_on`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 'billing_address', NULL, '2026-11-30 17:08:12', '2026-11-30 17:25:47');

-- --------------------------------------------------------

--
-- Table structure for table `tax_class_translations`
--

CREATE TABLE `tax_class_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `tax_class_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `label` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tax_class_translations`
--

INSERT INTO `tax_class_translations` (`id`, `tax_class_id`, `locale`, `label`) VALUES
(1, 1, 'en', 'VAT');

-- --------------------------------------------------------

--
-- Table structure for table `tax_rates`
--

CREATE TABLE `tax_rates` (
  `id` int(10) UNSIGNED NOT NULL,
  `tax_class_id` int(10) UNSIGNED NOT NULL,
  `country` varchar(191) NOT NULL,
  `state` varchar(191) NOT NULL,
  `city` varchar(191) NOT NULL,
  `zip` varchar(191) NOT NULL,
  `rate` decimal(8,4) UNSIGNED NOT NULL,
  `position` int(10) UNSIGNED NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tax_rates`
--

INSERT INTO `tax_rates` (`id`, `tax_class_id`, `country`, `state`, `city`, `zip`, `rate`, `position`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 1, 'NG', '*', '*', '*', 7.5000, 0, NULL, '2026-11-30 17:08:54', '2026-11-30 17:25:47');

-- --------------------------------------------------------

--
-- Table structure for table `tax_rate_translations`
--

CREATE TABLE `tax_rate_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `tax_rate_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tax_rate_translations`
--

INSERT INTO `tax_rate_translations` (`id`, `tax_rate_id`, `locale`, `name`) VALUES
(1, 1, 'en', 'VAT');

-- --------------------------------------------------------

--
-- Table structure for table `throttle`
--

CREATE TABLE `throttle` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `type` varchar(191) NOT NULL,
  `ip` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `order_id` int(10) UNSIGNED NOT NULL,
  `transaction_id` varchar(191) NOT NULL,
  `payment_method` varchar(191) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `order_id`, `transaction_id`, `payment_method`, `deleted_at`, `created_at`, `updated_at`) VALUES
(1, 4, 'c19c0ac3-79c7-4555-98ba-c45064ed4a5d', 'creditdirect', NULL, '2026-11-09 17:06:47', '2026-11-09 17:06:47');

-- --------------------------------------------------------

--
-- Table structure for table `translations`
--

CREATE TABLE `translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `key` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `translation_translations`
--

CREATE TABLE `translation_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `translation_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `updater_scripts`
--

CREATE TABLE `updater_scripts` (
  `id` int(10) UNSIGNED NOT NULL,
  `script` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `updater_scripts`
--

INSERT INTO `updater_scripts` (`id`, `script`) VALUES
(1, 'V2_0_0');

-- --------------------------------------------------------

--
-- Table structure for table `up_sell_products`
--

CREATE TABLE `up_sell_products` (
  `product_id` int(10) UNSIGNED NOT NULL,
  `up_sell_product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `first_name` varchar(191) NOT NULL,
  `last_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) NOT NULL,
  `wallet_balance` decimal(18,4) NOT NULL DEFAULT 0.0000,
  `credit_score` int(11) DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT 0,
  `credit_verified_at` timestamp NULL DEFAULT NULL,
  `credit_verification_data` text DEFAULT NULL,
  `password` varchar(191) NOT NULL,
  `permissions` text DEFAULT NULL,
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `first_name`, `last_name`, `email`, `phone`, `wallet_balance`, `credit_score`, `is_verified`, `credit_verified_at`, `credit_verification_data`, `password`, `permissions`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'Ajayi', 'Martins', 'admin@gmail.com', '09022961144', 1000.0000, 85, 1, '2026-11-29 21:01:06', NULL, '$2y$10$lwv6YDBVQDuYPBHrhZF0A.OcHSqFw0Fdl2erZ.rSvAxofnI4IO39.', '[]', '2026-11-30 18:28:30', '2026-11-09 07:46:57', '2026-11-30 17:28:30'),
(4, 'edo', 'credits', 'admins@gmail.com', '', 0.0000, NULL, 0, NULL, NULL, '$2y$10$e/SCw9B0d/sNkOa/vdG.cuGj0gFJO2kKQEPYcjDjKLbE0iw7z7gI2', NULL, NULL, '2026-11-09 14:48:37', '2026-11-09 14:48:37');

-- --------------------------------------------------------

--
-- Table structure for table `user_roles`
--

CREATE TABLE `user_roles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `role_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `user_roles`
--

INSERT INTO `user_roles` (`user_id`, `role_id`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-11-09 07:46:58', '2026-11-09 07:46:58'),
(4, 3, '2026-11-09 14:48:37', '2026-11-09 14:48:37');

-- --------------------------------------------------------

--
-- Table structure for table `variations`
--

CREATE TABLE `variations` (
  `id` int(10) UNSIGNED NOT NULL,
  `uid` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `is_global` tinyint(1) NOT NULL DEFAULT 1,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `variation_translations`
--

CREATE TABLE `variation_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `name` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `variation_values`
--

CREATE TABLE `variation_values` (
  `id` int(10) UNSIGNED NOT NULL,
  `uid` varchar(191) NOT NULL,
  `variation_id` int(10) UNSIGNED NOT NULL,
  `value` varchar(191) DEFAULT NULL,
  `position` int(10) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `variation_value_translations`
--

CREATE TABLE `variation_value_translations` (
  `id` int(10) UNSIGNED NOT NULL,
  `variation_value_id` int(10) UNSIGNED NOT NULL,
  `locale` varchar(191) NOT NULL,
  `label` varchar(191) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `wallet_transactions`
--

CREATE TABLE `wallet_transactions` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `type` varchar(191) NOT NULL,
  `amount` decimal(18,4) NOT NULL,
  `balance_after` decimal(18,4) NOT NULL,
  `reference` varchar(191) DEFAULT NULL,
  `description` varchar(191) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `wallet_transactions`
--

INSERT INTO `wallet_transactions` (`id`, `user_id`, `type`, `amount`, `balance_after`, `reference`, `description`, `created_at`, `updated_at`) VALUES
(3, 1, 'credit', 1000.0000, 1000.0000, 'ADMIN-ADJUST-1795986066', 'Wallet balance adjustment by Administrator', '2026-11-29 21:01:06', '2026-11-29 21:01:06');

-- --------------------------------------------------------

--
-- Table structure for table `wish_lists`
--

CREATE TABLE `wish_lists` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activations`
--
ALTER TABLE `activations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activations_user_id_index` (`user_id`);

--
-- Indexes for table `addresses`
--
ALTER TABLE `addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `addresses_customer_id_foreign` (`customer_id`);

--
-- Indexes for table `attributes`
--
ALTER TABLE `attributes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attributes_slug_unique` (`slug`),
  ADD KEY `attributes_attribute_set_id_index` (`attribute_set_id`);

--
-- Indexes for table `attribute_categories`
--
ALTER TABLE `attribute_categories`
  ADD PRIMARY KEY (`attribute_id`,`category_id`),
  ADD KEY `attribute_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `attribute_sets`
--
ALTER TABLE `attribute_sets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attribute_set_translations`
--
ALTER TABLE `attribute_set_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attribute_set_translations_attribute_set_id_locale_unique` (`attribute_set_id`,`locale`);

--
-- Indexes for table `attribute_translations`
--
ALTER TABLE `attribute_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attribute_translations_attribute_id_locale_unique` (`attribute_id`,`locale`);

--
-- Indexes for table `attribute_values`
--
ALTER TABLE `attribute_values`
  ADD PRIMARY KEY (`id`),
  ADD KEY `attribute_values_attribute_id_index` (`attribute_id`);

--
-- Indexes for table `attribute_value_translations`
--
ALTER TABLE `attribute_value_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `attribute_value_translations_attribute_value_id_locale_unique` (`attribute_value_id`,`locale`);

--
-- Indexes for table `blog_categories`
--
ALTER TABLE `blog_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_categories_slug_unique` (`slug`);

--
-- Indexes for table `blog_category_translations`
--
ALTER TABLE `blog_category_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_category_translations_blog_category_id_locale_unique` (`blog_category_id`,`locale`);

--
-- Indexes for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_posts_slug_unique` (`slug`),
  ADD KEY `blog_posts_user_id_foreign` (`user_id`),
  ADD KEY `blog_posts_blog_category_id_foreign` (`blog_category_id`);

--
-- Indexes for table `blog_post_blog_tag`
--
ALTER TABLE `blog_post_blog_tag`
  ADD PRIMARY KEY (`blog_post_id`,`blog_tag_id`),
  ADD KEY `blog_post_blog_tag_blog_tag_id_foreign` (`blog_tag_id`);

--
-- Indexes for table `blog_post_translations`
--
ALTER TABLE `blog_post_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_post_translations_blog_post_id_locale_unique` (`blog_post_id`,`locale`);
ALTER TABLE `blog_post_translations` ADD FULLTEXT KEY `title` (`title`);

--
-- Indexes for table `blog_tags`
--
ALTER TABLE `blog_tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tags_slug_unique` (`slug`);

--
-- Indexes for table `blog_tag_translations`
--
ALTER TABLE `blog_tag_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `blog_tag_translations_blog_tag_id_locale_unique` (`blog_tag_id`,`locale`);

--
-- Indexes for table `brands`
--
ALTER TABLE `brands`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brands_slug_unique` (`slug`);

--
-- Indexes for table `brand_translations`
--
ALTER TABLE `brand_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `brand_translations_brand_id_locale_unique` (`brand_id`,`locale`);

--
-- Indexes for table `carts`
--
ALTER TABLE `carts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `carts_id_index` (`id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_slug_unique` (`slug`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `category_translations`
--
ALTER TABLE `category_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category_translations_category_id_locale_unique` (`category_id`,`locale`);

--
-- Indexes for table `coupons`
--
ALTER TABLE `coupons`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coupons_code_index` (`code`);

--
-- Indexes for table `coupon_categories`
--
ALTER TABLE `coupon_categories`
  ADD PRIMARY KEY (`coupon_id`,`category_id`,`exclude`),
  ADD KEY `coupon_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `coupon_products`
--
ALTER TABLE `coupon_products`
  ADD PRIMARY KEY (`coupon_id`,`product_id`),
  ADD KEY `coupon_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `coupon_translations`
--
ALTER TABLE `coupon_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `coupon_translations_coupon_id_locale_unique` (`coupon_id`,`locale`);

--
-- Indexes for table `cross_sell_products`
--
ALTER TABLE `cross_sell_products`
  ADD PRIMARY KEY (`product_id`,`cross_sell_product_id`),
  ADD KEY `cross_sell_products_cross_sell_product_id_foreign` (`cross_sell_product_id`);

--
-- Indexes for table `currency_rates`
--
ALTER TABLE `currency_rates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `currency_rates_currency_unique` (`currency`);

--
-- Indexes for table `default_addresses`
--
ALTER TABLE `default_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `default_addresses_customer_id_foreign` (`customer_id`),
  ADD KEY `default_addresses_address_id_foreign` (`address_id`);

--
-- Indexes for table `entity_files`
--
ALTER TABLE `entity_files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `entity_files_entity_type_entity_id_index` (`entity_type`,`entity_id`),
  ADD KEY `entity_files_file_id_index` (`file_id`),
  ADD KEY `entity_files_zone_index` (`zone`);

--
-- Indexes for table `files`
--
ALTER TABLE `files`
  ADD PRIMARY KEY (`id`),
  ADD KEY `files_user_id_index` (`user_id`),
  ADD KEY `files_filename_index` (`filename`);

--
-- Indexes for table `flash_sales`
--
ALTER TABLE `flash_sales`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `flash_sale_products`
--
ALTER TABLE `flash_sale_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `flash_sale_products_flash_sale_id_foreign` (`flash_sale_id`),
  ADD KEY `flash_sale_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `flash_sale_product_orders`
--
ALTER TABLE `flash_sale_product_orders`
  ADD PRIMARY KEY (`flash_sale_product_id`,`order_id`),
  ADD KEY `flash_sale_product_orders_order_id_foreign` (`order_id`);

--
-- Indexes for table `flash_sale_translations`
--
ALTER TABLE `flash_sale_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `flash_sale_translations_flash_sale_id_locale_unique` (`flash_sale_id`,`locale`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menu_items_parent_id_foreign` (`parent_id`),
  ADD KEY `menu_items_category_id_foreign` (`category_id`),
  ADD KEY `menu_items_page_id_foreign` (`page_id`),
  ADD KEY `menu_items_menu_id_index` (`menu_id`);

--
-- Indexes for table `menu_item_translations`
--
ALTER TABLE `menu_item_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_item_translations_menu_item_id_locale_unique` (`menu_item_id`,`locale`);

--
-- Indexes for table `menu_translations`
--
ALTER TABLE `menu_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `menu_translations_menu_id_locale_unique` (`menu_id`,`locale`);

--
-- Indexes for table `meta_data`
--
ALTER TABLE `meta_data`
  ADD PRIMARY KEY (`id`),
  ADD KEY `meta_data_entity_type_entity_id_index` (`entity_type`,`entity_id`);

--
-- Indexes for table `meta_data_translations`
--
ALTER TABLE `meta_data_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `meta_data_translations_meta_data_id_locale_unique` (`meta_data_id`,`locale`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `options`
--
ALTER TABLE `options`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `option_translations`
--
ALTER TABLE `option_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `option_translations_option_id_locale_unique` (`option_id`,`locale`);

--
-- Indexes for table `option_values`
--
ALTER TABLE `option_values`
  ADD PRIMARY KEY (`id`),
  ADD KEY `option_values_option_id_index` (`option_id`);

--
-- Indexes for table `option_value_translations`
--
ALTER TABLE `option_value_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `option_value_translations_option_value_id_locale_unique` (`option_value_id`,`locale`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `orders_customer_id_index` (`customer_id`),
  ADD KEY `orders_coupon_id_index` (`coupon_id`);

--
-- Indexes for table `order_downloads`
--
ALTER TABLE `order_downloads`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_downloads_order_id_foreign` (`order_id`),
  ADD KEY `order_downloads_file_id_foreign` (`file_id`);

--
-- Indexes for table `order_products`
--
ALTER TABLE `order_products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_products_order_id_foreign` (`order_id`),
  ADD KEY `order_products_product_id_foreign` (`product_id`);

--
-- Indexes for table `order_product_options`
--
ALTER TABLE `order_product_options`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_product_options_order_product_id_option_id_unique` (`order_product_id`,`option_id`),
  ADD KEY `order_product_options_option_id_foreign` (`option_id`);

--
-- Indexes for table `order_product_option_values`
--
ALTER TABLE `order_product_option_values`
  ADD PRIMARY KEY (`order_product_option_id`,`option_value_id`),
  ADD KEY `order_product_option_values_option_value_id_foreign` (`option_value_id`);

--
-- Indexes for table `order_product_variations`
--
ALTER TABLE `order_product_variations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_product_variations_order_product_id_variation_id_unique` (`order_product_id`,`variation_id`),
  ADD KEY `order_product_variations_variation_id_foreign` (`variation_id`);

--
-- Indexes for table `order_product_variation_values`
--
ALTER TABLE `order_product_variation_values`
  ADD PRIMARY KEY (`order_product_variation_id`,`variation_value_id`),
  ADD KEY `order_product_variation_values_variation_value_id_foreign` (`variation_value_id`);

--
-- Indexes for table `order_taxes`
--
ALTER TABLE `order_taxes`
  ADD PRIMARY KEY (`order_id`,`tax_rate_id`),
  ADD KEY `order_taxes_tax_rate_id_foreign` (`tax_rate_id`);

--
-- Indexes for table `pages`
--
ALTER TABLE `pages`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pages_slug_unique` (`slug`);

--
-- Indexes for table `page_translations`
--
ALTER TABLE `page_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `page_translations_page_id_locale_unique` (`page_id`,`locale`);

--
-- Indexes for table `persistences`
--
ALTER TABLE `persistences`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `persistences_code_unique` (`code`),
  ADD KEY `persistences_user_id_foreign` (`user_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_slug_unique` (`slug`),
  ADD KEY `products_brand_id_foreign` (`brand_id`);

--
-- Indexes for table `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_attributes_product_id_index` (`product_id`),
  ADD KEY `product_attributes_attribute_id_index` (`attribute_id`);

--
-- Indexes for table `product_attribute_values`
--
ALTER TABLE `product_attribute_values`
  ADD PRIMARY KEY (`product_attribute_id`,`attribute_value_id`),
  ADD KEY `product_attribute_values_attribute_value_id_foreign` (`attribute_value_id`);

--
-- Indexes for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`product_id`,`category_id`),
  ADD KEY `product_categories_category_id_foreign` (`category_id`);

--
-- Indexes for table `product_options`
--
ALTER TABLE `product_options`
  ADD PRIMARY KEY (`product_id`,`option_id`),
  ADD KEY `product_options_option_id_foreign` (`option_id`);

--
-- Indexes for table `product_tags`
--
ALTER TABLE `product_tags`
  ADD PRIMARY KEY (`product_id`,`tag_id`),
  ADD KEY `product_tags_tag_id_foreign` (`tag_id`);

--
-- Indexes for table `product_translations`
--
ALTER TABLE `product_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `product_translations_product_id_locale_unique` (`product_id`,`locale`);
ALTER TABLE `product_translations` ADD FULLTEXT KEY `name` (`name`);

--
-- Indexes for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_variants_product_id_foreign` (`product_id`);

--
-- Indexes for table `product_variations`
--
ALTER TABLE `product_variations`
  ADD PRIMARY KEY (`product_id`,`variation_id`),
  ADD KEY `product_variations_variation_id_foreign` (`variation_id`);

--
-- Indexes for table `related_products`
--
ALTER TABLE `related_products`
  ADD PRIMARY KEY (`product_id`,`related_product_id`),
  ADD KEY `related_products_related_product_id_foreign` (`related_product_id`);

--
-- Indexes for table `reminders`
--
ALTER TABLE `reminders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reminders_user_id_foreign` (`user_id`);

--
-- Indexes for table `reviews`
--
ALTER TABLE `reviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `reviews_reviewer_id_index` (`reviewer_id`),
  ADD KEY `reviews_product_id_index` (`product_id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role_translations`
--
ALTER TABLE `role_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_translations_role_id_locale_unique` (`role_id`,`locale`);

--
-- Indexes for table `search_terms`
--
ALTER TABLE `search_terms`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `search_terms_term_unique` (`term`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `settings_key_unique` (`key`);

--
-- Indexes for table `setting_translations`
--
ALTER TABLE `setting_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `setting_translations_setting_id_locale_unique` (`setting_id`,`locale`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slider_slides`
--
ALTER TABLE `slider_slides`
  ADD PRIMARY KEY (`id`),
  ADD KEY `slider_slides_slider_id_foreign` (`slider_id`);

--
-- Indexes for table `slider_slide_translations`
--
ALTER TABLE `slider_slide_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slider_slide_translations_slider_slide_id_locale_unique` (`slider_slide_id`,`locale`);

--
-- Indexes for table `slider_translations`
--
ALTER TABLE `slider_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slider_translations_slider_id_locale_unique` (`slider_id`,`locale`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tags_slug_unique` (`slug`);

--
-- Indexes for table `tag_translations`
--
ALTER TABLE `tag_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tag_translations_tag_id_locale_unique` (`tag_id`,`locale`);

--
-- Indexes for table `tax_classes`
--
ALTER TABLE `tax_classes`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tax_class_translations`
--
ALTER TABLE `tax_class_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tax_class_translations_tax_class_id_locale_unique` (`tax_class_id`,`locale`);

--
-- Indexes for table `tax_rates`
--
ALTER TABLE `tax_rates`
  ADD PRIMARY KEY (`id`),
  ADD KEY `tax_rates_tax_class_id_index` (`tax_class_id`);

--
-- Indexes for table `tax_rate_translations`
--
ALTER TABLE `tax_rate_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tax_rate_translations_tax_rate_id_locale_unique` (`tax_rate_id`,`locale`);

--
-- Indexes for table `throttle`
--
ALTER TABLE `throttle`
  ADD PRIMARY KEY (`id`),
  ADD KEY `throttle_user_id_foreign` (`user_id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_order_id_unique` (`order_id`);

--
-- Indexes for table `translations`
--
ALTER TABLE `translations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `translations_key_index` (`key`);

--
-- Indexes for table `translation_translations`
--
ALTER TABLE `translation_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `translation_translations_translation_id_locale_unique` (`translation_id`,`locale`);

--
-- Indexes for table `updater_scripts`
--
ALTER TABLE `updater_scripts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `up_sell_products`
--
ALTER TABLE `up_sell_products`
  ADD PRIMARY KEY (`product_id`,`up_sell_product_id`),
  ADD KEY `up_sell_products_up_sell_product_id_foreign` (`up_sell_product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD PRIMARY KEY (`user_id`,`role_id`),
  ADD KEY `user_roles_role_id_foreign` (`role_id`);

--
-- Indexes for table `variations`
--
ALTER TABLE `variations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `variations_uid_unique` (`uid`);

--
-- Indexes for table `variation_translations`
--
ALTER TABLE `variation_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `variation_translations_variation_id_locale_unique` (`variation_id`,`locale`);

--
-- Indexes for table `variation_values`
--
ALTER TABLE `variation_values`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `variation_values_uid_unique` (`uid`),
  ADD KEY `variation_values_variation_id_index` (`variation_id`);

--
-- Indexes for table `variation_value_translations`
--
ALTER TABLE `variation_value_translations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `variation_value_translations_variation_value_id_locale_unique` (`variation_value_id`,`locale`);

--
-- Indexes for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `wallet_transactions_user_id_foreign` (`user_id`);

--
-- Indexes for table `wish_lists`
--
ALTER TABLE `wish_lists`
  ADD PRIMARY KEY (`user_id`,`product_id`),
  ADD KEY `wish_lists_product_id_foreign` (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activations`
--
ALTER TABLE `activations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `addresses`
--
ALTER TABLE `addresses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `attributes`
--
ALTER TABLE `attributes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_sets`
--
ALTER TABLE `attribute_sets`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_set_translations`
--
ALTER TABLE `attribute_set_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_translations`
--
ALTER TABLE `attribute_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_values`
--
ALTER TABLE `attribute_values`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `attribute_value_translations`
--
ALTER TABLE `attribute_value_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_categories`
--
ALTER TABLE `blog_categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_category_translations`
--
ALTER TABLE `blog_category_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_posts`
--
ALTER TABLE `blog_posts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_post_translations`
--
ALTER TABLE `blog_post_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_tags`
--
ALTER TABLE `blog_tags`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `blog_tag_translations`
--
ALTER TABLE `blog_tag_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `brands`
--
ALTER TABLE `brands`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `brand_translations`
--
ALTER TABLE `brand_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `category_translations`
--
ALTER TABLE `category_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `coupons`
--
ALTER TABLE `coupons`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `coupon_translations`
--
ALTER TABLE `coupon_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `currency_rates`
--
ALTER TABLE `currency_rates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `default_addresses`
--
ALTER TABLE `default_addresses`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `entity_files`
--
ALTER TABLE `entity_files`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `files`
--
ALTER TABLE `files`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `flash_sales`
--
ALTER TABLE `flash_sales`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `flash_sale_products`
--
ALTER TABLE `flash_sale_products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `flash_sale_translations`
--
ALTER TABLE `flash_sale_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menu_items`
--
ALTER TABLE `menu_items`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menu_item_translations`
--
ALTER TABLE `menu_item_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `menu_translations`
--
ALTER TABLE `menu_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `meta_data`
--
ALTER TABLE `meta_data`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `meta_data_translations`
--
ALTER TABLE `meta_data_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=179;

--
-- AUTO_INCREMENT for table `options`
--
ALTER TABLE `options`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `option_translations`
--
ALTER TABLE `option_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `option_values`
--
ALTER TABLE `option_values`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `option_value_translations`
--
ALTER TABLE `option_value_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_downloads`
--
ALTER TABLE `order_downloads`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_products`
--
ALTER TABLE `order_products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_product_options`
--
ALTER TABLE `order_product_options`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `order_product_variations`
--
ALTER TABLE `order_product_variations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pages`
--
ALTER TABLE `pages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `page_translations`
--
ALTER TABLE `page_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `persistences`
--
ALTER TABLE `persistences`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `product_attributes`
--
ALTER TABLE `product_attributes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `product_translations`
--
ALTER TABLE `product_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `product_variants`
--
ALTER TABLE `product_variants`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reminders`
--
ALTER TABLE `reminders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reviews`
--
ALTER TABLE `reviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `role_translations`
--
ALTER TABLE `role_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `search_terms`
--
ALTER TABLE `search_terms`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=187;

--
-- AUTO_INCREMENT for table `setting_translations`
--
ALTER TABLE `setting_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slider_slides`
--
ALTER TABLE `slider_slides`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slider_slide_translations`
--
ALTER TABLE `slider_slide_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `slider_translations`
--
ALTER TABLE `slider_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tag_translations`
--
ALTER TABLE `tag_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tax_classes`
--
ALTER TABLE `tax_classes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tax_class_translations`
--
ALTER TABLE `tax_class_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tax_rates`
--
ALTER TABLE `tax_rates`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `tax_rate_translations`
--
ALTER TABLE `tax_rate_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `throttle`
--
ALTER TABLE `throttle`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `translations`
--
ALTER TABLE `translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `translation_translations`
--
ALTER TABLE `translation_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `updater_scripts`
--
ALTER TABLE `updater_scripts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `variations`
--
ALTER TABLE `variations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `variation_translations`
--
ALTER TABLE `variation_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `variation_values`
--
ALTER TABLE `variation_values`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `variation_value_translations`
--
ALTER TABLE `variation_value_translations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activations`
--
ALTER TABLE `activations`
  ADD CONSTRAINT `activations_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `addresses`
--
ALTER TABLE `addresses`
  ADD CONSTRAINT `addresses_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attributes`
--
ALTER TABLE `attributes`
  ADD CONSTRAINT `attributes_attribute_set_id_foreign` FOREIGN KEY (`attribute_set_id`) REFERENCES `attribute_sets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_categories`
--
ALTER TABLE `attribute_categories`
  ADD CONSTRAINT `attribute_categories_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `attribute_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_set_translations`
--
ALTER TABLE `attribute_set_translations`
  ADD CONSTRAINT `attribute_set_translations_attribute_set_id_foreign` FOREIGN KEY (`attribute_set_id`) REFERENCES `attribute_sets` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_translations`
--
ALTER TABLE `attribute_translations`
  ADD CONSTRAINT `attribute_translations_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_values`
--
ALTER TABLE `attribute_values`
  ADD CONSTRAINT `attribute_values_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `attribute_value_translations`
--
ALTER TABLE `attribute_value_translations`
  ADD CONSTRAINT `attribute_value_translations_attribute_value_id_foreign` FOREIGN KEY (`attribute_value_id`) REFERENCES `attribute_values` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_category_translations`
--
ALTER TABLE `blog_category_translations`
  ADD CONSTRAINT `blog_category_translations_blog_category_id_foreign` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_posts`
--
ALTER TABLE `blog_posts`
  ADD CONSTRAINT `blog_posts_blog_category_id_foreign` FOREIGN KEY (`blog_category_id`) REFERENCES `blog_categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_post_blog_tag`
--
ALTER TABLE `blog_post_blog_tag`
  ADD CONSTRAINT `blog_post_blog_tag_blog_post_id_foreign` FOREIGN KEY (`blog_post_id`) REFERENCES `blog_posts` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `blog_post_blog_tag_blog_tag_id_foreign` FOREIGN KEY (`blog_tag_id`) REFERENCES `blog_tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_post_translations`
--
ALTER TABLE `blog_post_translations`
  ADD CONSTRAINT `blog_post_translations_blog_post_id_foreign` FOREIGN KEY (`blog_post_id`) REFERENCES `blog_posts` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `blog_tag_translations`
--
ALTER TABLE `blog_tag_translations`
  ADD CONSTRAINT `blog_tag_translations_blog_tag_id_foreign` FOREIGN KEY (`blog_tag_id`) REFERENCES `blog_tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `category_translations`
--
ALTER TABLE `category_translations`
  ADD CONSTRAINT `category_translations_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_categories`
--
ALTER TABLE `coupon_categories`
  ADD CONSTRAINT `coupon_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coupon_categories_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_products`
--
ALTER TABLE `coupon_products`
  ADD CONSTRAINT `coupon_products_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `coupon_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `coupon_translations`
--
ALTER TABLE `coupon_translations`
  ADD CONSTRAINT `coupon_translations_coupon_id_foreign` FOREIGN KEY (`coupon_id`) REFERENCES `coupons` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `cross_sell_products`
--
ALTER TABLE `cross_sell_products`
  ADD CONSTRAINT `cross_sell_products_cross_sell_product_id_foreign` FOREIGN KEY (`cross_sell_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `cross_sell_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `default_addresses`
--
ALTER TABLE `default_addresses`
  ADD CONSTRAINT `default_addresses_address_id_foreign` FOREIGN KEY (`address_id`) REFERENCES `addresses` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `default_addresses_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `entity_files`
--
ALTER TABLE `entity_files`
  ADD CONSTRAINT `entity_files_file_id_foreign` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `flash_sale_products`
--
ALTER TABLE `flash_sale_products`
  ADD CONSTRAINT `flash_sale_products_flash_sale_id_foreign` FOREIGN KEY (`flash_sale_id`) REFERENCES `flash_sales` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `flash_sale_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `flash_sale_product_orders`
--
ALTER TABLE `flash_sale_product_orders`
  ADD CONSTRAINT `flash_sale_product_orders_flash_sale_product_id_foreign` FOREIGN KEY (`flash_sale_product_id`) REFERENCES `flash_sale_products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `flash_sale_product_orders_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `flash_sale_translations`
--
ALTER TABLE `flash_sale_translations`
  ADD CONSTRAINT `flash_sale_translations_flash_sale_id_foreign` FOREIGN KEY (`flash_sale_id`) REFERENCES `flash_sales` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_items`
--
ALTER TABLE `menu_items`
  ADD CONSTRAINT `menu_items_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_items_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_items_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `menu_items_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_item_translations`
--
ALTER TABLE `menu_item_translations`
  ADD CONSTRAINT `menu_item_translations_menu_item_id_foreign` FOREIGN KEY (`menu_item_id`) REFERENCES `menu_items` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `menu_translations`
--
ALTER TABLE `menu_translations`
  ADD CONSTRAINT `menu_translations_menu_id_foreign` FOREIGN KEY (`menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `meta_data_translations`
--
ALTER TABLE `meta_data_translations`
  ADD CONSTRAINT `meta_data_translations_meta_data_id_foreign` FOREIGN KEY (`meta_data_id`) REFERENCES `meta_data` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `option_translations`
--
ALTER TABLE `option_translations`
  ADD CONSTRAINT `option_translations_option_id_foreign` FOREIGN KEY (`option_id`) REFERENCES `options` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `option_values`
--
ALTER TABLE `option_values`
  ADD CONSTRAINT `option_values_option_id_foreign` FOREIGN KEY (`option_id`) REFERENCES `options` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `option_value_translations`
--
ALTER TABLE `option_value_translations`
  ADD CONSTRAINT `option_value_translations_option_value_id_foreign` FOREIGN KEY (`option_value_id`) REFERENCES `option_values` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_downloads`
--
ALTER TABLE `order_downloads`
  ADD CONSTRAINT `order_downloads_file_id_foreign` FOREIGN KEY (`file_id`) REFERENCES `files` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_downloads_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_products`
--
ALTER TABLE `order_products`
  ADD CONSTRAINT `order_products_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_product_options`
--
ALTER TABLE `order_product_options`
  ADD CONSTRAINT `order_product_options_option_id_foreign` FOREIGN KEY (`option_id`) REFERENCES `options` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_product_options_order_product_id_foreign` FOREIGN KEY (`order_product_id`) REFERENCES `order_products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_product_option_values`
--
ALTER TABLE `order_product_option_values`
  ADD CONSTRAINT `order_product_option_values_option_value_id_foreign` FOREIGN KEY (`option_value_id`) REFERENCES `option_values` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_product_option_values_order_product_option_id_foreign` FOREIGN KEY (`order_product_option_id`) REFERENCES `order_product_options` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_product_variations`
--
ALTER TABLE `order_product_variations`
  ADD CONSTRAINT `order_product_variations_order_product_id_foreign` FOREIGN KEY (`order_product_id`) REFERENCES `order_products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_product_variations_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_product_variation_values`
--
ALTER TABLE `order_product_variation_values`
  ADD CONSTRAINT `order_product_variation_values_order_product_variation_id` FOREIGN KEY (`order_product_variation_id`) REFERENCES `order_product_variations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_product_variation_values_variation_value_id_foreign` FOREIGN KEY (`variation_value_id`) REFERENCES `variation_values` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `order_taxes`
--
ALTER TABLE `order_taxes`
  ADD CONSTRAINT `order_taxes_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `order_taxes_tax_rate_id_foreign` FOREIGN KEY (`tax_rate_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `page_translations`
--
ALTER TABLE `page_translations`
  ADD CONSTRAINT `page_translations_page_id_foreign` FOREIGN KEY (`page_id`) REFERENCES `pages` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `persistences`
--
ALTER TABLE `persistences`
  ADD CONSTRAINT `persistences_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `product_attributes`
--
ALTER TABLE `product_attributes`
  ADD CONSTRAINT `product_attributes_attribute_id_foreign` FOREIGN KEY (`attribute_id`) REFERENCES `attributes` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_attributes_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_attribute_values`
--
ALTER TABLE `product_attribute_values`
  ADD CONSTRAINT `product_attribute_values_attribute_value_id_foreign` FOREIGN KEY (`attribute_value_id`) REFERENCES `attribute_values` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_attribute_values_product_attribute_id_foreign` FOREIGN KEY (`product_attribute_id`) REFERENCES `product_attributes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_categories`
--
ALTER TABLE `product_categories`
  ADD CONSTRAINT `product_categories_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_categories_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_options`
--
ALTER TABLE `product_options`
  ADD CONSTRAINT `product_options_option_id_foreign` FOREIGN KEY (`option_id`) REFERENCES `options` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_options_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_tags`
--
ALTER TABLE `product_tags`
  ADD CONSTRAINT `product_tags_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_tags_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_translations`
--
ALTER TABLE `product_translations`
  ADD CONSTRAINT `product_translations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variants`
--
ALTER TABLE `product_variants`
  ADD CONSTRAINT `product_variants_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `product_variations`
--
ALTER TABLE `product_variations`
  ADD CONSTRAINT `product_variations_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `product_variations_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `related_products`
--
ALTER TABLE `related_products`
  ADD CONSTRAINT `related_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `related_products_related_product_id_foreign` FOREIGN KEY (`related_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reminders`
--
ALTER TABLE `reminders`
  ADD CONSTRAINT `reminders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `reviews`
--
ALTER TABLE `reviews`
  ADD CONSTRAINT `reviews_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `role_translations`
--
ALTER TABLE `role_translations`
  ADD CONSTRAINT `role_translations_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `setting_translations`
--
ALTER TABLE `setting_translations`
  ADD CONSTRAINT `setting_translations_setting_id_foreign` FOREIGN KEY (`setting_id`) REFERENCES `settings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `slider_slides`
--
ALTER TABLE `slider_slides`
  ADD CONSTRAINT `slider_slides_slider_id_foreign` FOREIGN KEY (`slider_id`) REFERENCES `sliders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `slider_slide_translations`
--
ALTER TABLE `slider_slide_translations`
  ADD CONSTRAINT `slider_slide_translations_slider_slide_id_foreign` FOREIGN KEY (`slider_slide_id`) REFERENCES `slider_slides` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `slider_translations`
--
ALTER TABLE `slider_translations`
  ADD CONSTRAINT `slider_translations_slider_id_foreign` FOREIGN KEY (`slider_id`) REFERENCES `sliders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tag_translations`
--
ALTER TABLE `tag_translations`
  ADD CONSTRAINT `tag_translations_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tax_class_translations`
--
ALTER TABLE `tax_class_translations`
  ADD CONSTRAINT `tax_class_translations_tax_class_id_foreign` FOREIGN KEY (`tax_class_id`) REFERENCES `tax_classes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tax_rates`
--
ALTER TABLE `tax_rates`
  ADD CONSTRAINT `tax_rates_tax_class_id_foreign` FOREIGN KEY (`tax_class_id`) REFERENCES `tax_classes` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `tax_rate_translations`
--
ALTER TABLE `tax_rate_translations`
  ADD CONSTRAINT `tax_rate_translations_tax_rate_id_foreign` FOREIGN KEY (`tax_rate_id`) REFERENCES `tax_rates` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `throttle`
--
ALTER TABLE `throttle`
  ADD CONSTRAINT `throttle_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `translation_translations`
--
ALTER TABLE `translation_translations`
  ADD CONSTRAINT `translation_translations_translation_id_foreign` FOREIGN KEY (`translation_id`) REFERENCES `translations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `up_sell_products`
--
ALTER TABLE `up_sell_products`
  ADD CONSTRAINT `up_sell_products_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `up_sell_products_up_sell_product_id_foreign` FOREIGN KEY (`up_sell_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `user_roles`
--
ALTER TABLE `user_roles`
  ADD CONSTRAINT `user_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `user_roles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `variation_translations`
--
ALTER TABLE `variation_translations`
  ADD CONSTRAINT `variation_translations_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `variation_values`
--
ALTER TABLE `variation_values`
  ADD CONSTRAINT `variation_values_variation_id_foreign` FOREIGN KEY (`variation_id`) REFERENCES `variations` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `variation_value_translations`
--
ALTER TABLE `variation_value_translations`
  ADD CONSTRAINT `variation_value_translations_variation_value_id_foreign` FOREIGN KEY (`variation_value_id`) REFERENCES `variation_values` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wallet_transactions`
--
ALTER TABLE `wallet_transactions`
  ADD CONSTRAINT `wallet_transactions_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `wish_lists`
--
ALTER TABLE `wish_lists`
  ADD CONSTRAINT `wish_lists_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `wish_lists_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
