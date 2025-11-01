-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 31, 2025 at 05:50 AM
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
-- Database: `dragonstone_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `admin_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL DEFAULT 'staff'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`admin_id`, `username`, `password`, `role`) VALUES
(1, 'kymmie', '123', 'super_admin'),
(2, 'tilly cain', '1234', 'product_manager'),
(3, 'samaira ', '12345', 'community_manager'),
(4, 'isreal ', '123456', 'sales_manager'),
(5, 'chase', '1234567', 'traffic_manager');

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int(11) NOT NULL,
  `category_name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`, `description`) VALUES
(1, 'Cleaning & Household Supplies', 'Compostable cleaning pods (multi-surface, bathroom, kitchen),\r\n Refillable glass spray bottles,\r\n Plant-based laundry detergent sheets,\r\n Wool dryer balls (reusable alternative to dryer sheets),\r\n Biodegradable trash bags,\r\n Natural air purifying charcoal bags'),
(2, 'Kitchen & Dining', 'Bamboo kitchen utensils and cutting boards,\r\n Reusable silicone food storage bags,\r\n Beeswax food wraps,\r\n Compostable dish sponges,\r\n Stainless steel straws and straw cleaners,\r\n Recycled glass storage jars,\r\n Organic cotton dish towels'),
(3, 'Home Decor & Living', 'Recycled glass vases and candle holders,\r\n Upcycled wood wall art and shelving,\r\n Organic cotton throw blankets and cushion covers,\r\n Soy wax candles with natural essential oils,\r\n Indoor plants with biodegradable pots,\r\n Eco-friendly paint and finishes (partnered with sustainable brands)'),
(4, 'Bathroom & Personal Care', 'Refillable shampoo and conditioner bottles, Bamboo toothbrushes and holders,\r\n Compostable floss and packaging,\r\n Organic cotton towels and bathrobes,\r\n Natural loofahs and exfoliating mitts,\r\n Plastic-free deodorant and skincare products'),
(5, 'Lifestyle & Wellness', 'Reusable water bottles made from recycled materials, Eco-friendly yoga mats and accessories,\r\n Sustainable journals and stationery,\r\n Solar-powered lanterns and chargers,\r\n Organic herbal teas in compostable packaging,\r\n Mindfulness kits with sustainably sourced incense and guides'),
(6, 'Kids & Pets', 'Wooden toys made from FSC-certified wood,\r\n Organic cotton baby clothes and blankets,\r\n Reusable cloth diapers,\r\n Natural pet grooming products, Eco-friendly pet toys and biodegradable waste bags'),
(7, 'Outdoor & Garden', 'Compost bins and worm farms,\r\n Rainwater harvesting kits,\r\n Seed starter kits with heirloom seeds,\r\n Solar-powered garden lights,\r\n Recycled plastic planters,\r\n Organic fertilizers and pest repellents');

-- --------------------------------------------------------

--
-- Table structure for table `community_comments`
--

CREATE TABLE `community_comments` (
  `comment_id` int(11) NOT NULL,
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `comment_text` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `community_comments`
--

INSERT INTO `community_comments` (`comment_id`, `post_id`, `user_id`, `comment_text`, `created_at`, `updated_at`) VALUES
(3, 2, 1, 'Beautiful indeed', '2025-10-21 11:20:07', '2025-10-21 11:45:33'),
(4, 1, 3, 'It really is Kim', '2025-10-29 19:45:00', NULL),
(5, 4, 3, 'Hey Jeremy nice to meet ya', '2025-10-30 20:55:52', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `community_posts`
--

CREATE TABLE `community_posts` (
  `post_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `status` varchar(20) NOT NULL DEFAULT 'Pending',
  `likes` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `community_posts`
--

INSERT INTO `community_posts` (`post_id`, `user_id`, `title`, `content`, `created_at`, `status`, `likes`) VALUES
(1, 1, 'Seeds', 'This is the best place to buy seeds ', '2025-10-20 23:54:56', 'Approved', 2),
(2, 1, 'The Sky', 'The Sky is beautiful', '2025-10-21 00:26:21', 'Approved', 2),
(3, 1, 'Dragonstone', 'This store is awesome', '2025-10-22 00:27:54', 'Approved', 1),
(4, 3, 'New Member', 'Hello everyone I\'m new my name is Jeremy hope to make many new friends.', '2025-10-30 18:20:06', 'Approved', 1);

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `message_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`message_id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'Kimberly', 'kim29@gmail.com', 'Thank you!', '2025-10-22 08:40:22'),
(2, 'Kimberly', 'kim29@gmail.com', 'I love these new products!', '2025-10-22 08:48:51'),
(3, 'Kimberly', 'kim29@gmail.com', 'Dragonstone what type of store is this', '2025-10-24 08:59:29');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `customer_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `total` decimal(10,2) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` varchar(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `user_id`, `customer_name`, `email`, `phone`, `address`, `total`, `order_date`, `status`) VALUES
(1, NULL, 'Kimberly', 'kim29@gmail.com', '098 876 7865', '90 gearge road, sandton', 119.99, '2025-10-18 16:33:10', 'Pending'),
(2, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', '56 sanders road', 539.97, '2025-10-18 16:53:35', 'Completed'),
(3, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', 'gh', 419.97, '2025-10-19 18:53:22', 'Completed'),
(4, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', 'nn', 119.99, '2025-10-19 19:29:06', 'Completed'),
(5, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', 'gghj', 389.98, '2025-10-19 19:29:56', 'Completed'),
(6, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', 'gate', 279.98, '2025-10-19 20:54:34', 'Completed'),
(7, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', '67 tiger road', 589.98, '2025-10-21 22:26:46', 'Completed'),
(8, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', '67 tiger road', 349.99, '2025-10-21 22:28:43', 'Completed'),
(9, 1, 'Kimberly', 'kim29@gmail.com', '098 876 7865', '56 tr', 129.99, '2025-10-21 22:35:56', 'Completed'),
(10, 3, 'jeremy', 'admin29@gmail.com', '098 876 7865', '45 ale pine street', 4499.83, '2025-10-28 21:14:30', 'Completed'),
(11, 3, 'jeremy', 'admin29@gmail.com', '098 876 7865', 'gyjbjb', 149.99, '2025-10-31 15:59:02', 'Pending'),
(12, 3, 'Guest', '', '', '', 149.99, '2025-10-31 16:39:21', 'Completed'),
(13, 3, 'jeremy', 'admin29@gmail.com', '098 876 7865', '27 boxwood road', 139.99, '2025-10-31 16:52:33', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL,
  `order_id` int(11) DEFAULT NULL,
  `product_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`item_id`, `order_id`, `product_id`, `quantity`, `price`) VALUES
(1, 1, NULL, 1, 119.99),
(2, 2, NULL, 3, 179.99),
(3, 3, NULL, 3, 139.99),
(4, 4, 1, 1, 119.99),
(5, 5, 3, 1, 139.99),
(6, 5, 7, 1, 249.99),
(7, 6, 3, 2, 139.99),
(8, 7, 3, 1, 139.99),
(9, 7, 23, 1, 449.99),
(10, 8, 41, 1, 349.99),
(11, 9, 3, 1, 139.99),
(12, 10, 38, 7, 499.99),
(13, 10, 5, 10, 99.99),
(14, 11, 2, 1, 149.99),
(15, 12, 2, 1, 149.99),
(16, 13, 3, 1, 139.99);

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `carbon_footprint` decimal(10,2) NOT NULL DEFAULT 0.00,
  `image` varchar(255) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `stock` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `name`, `description`, `price`, `carbon_footprint`, `image`, `category_id`, `created_at`, `stock`) VALUES
(1, 'Compostable Cleaning Pods', 'Eco-friendly cleaning pods for multi-surface, bathroom, and kitchen use.', 119.99, 1.29, 'image_cleaning_pods.jpg', 1, '2025-10-18 10:07:09', 26),
(2, 'Refillable Glass Spray Bottles', 'Durable, reusable spray bottles designed for sustainable cleaning solutions.', 149.99, 0.81, 'image_glass_spray_bottles.jpg', 1, '2025-10-18 10:07:09', 19),
(3, 'Plant-Based Laundry Detergent Sheets', 'Compact, biodegradable sheets for a gentle and eco-safe wash.', 139.99, 0.17, 'image_laundry_sheets.jpg', 1, '2025-10-18 10:07:09', 16),
(4, 'Wool Dryer Balls', 'Reusable alternative to dryer sheets that reduce static and drying time.', 159.99, 3.42, 'image_wool_dryer_balls.jpg', 1, '2025-10-18 10:07:09', 22),
(5, 'Biodegradable Trash Bags', 'Strong, compostable bags that reduce plastic waste.', 99.99, 1.58, 'image_biodegradable_bags.jpg', 1, '2025-10-18 10:07:09', 13),
(6, 'Natural Air Purifying Charcoal Bags', 'Chemical-free air fresheners that absorb odors naturally.', 129.99, 2.65, 'image_charcoal_bags.jpg', 1, '2025-10-18 10:07:09', 46),
(7, 'Bamboo Kitchen Utensils & Cutting Boards', 'Sustainable utensils and boards made from responsibly sourced bamboo.', 249.99, 3.49, 'image_bamboo_utensils.jpg', 2, '2025-10-18 10:07:09', 42),
(8, 'Reusable Silicone Food Storage Bags', 'Leakproof and washable bags perfect for storing snacks or leftovers.', 199.99, 4.53, 'image_silicone_bags.jpg', 2, '2025-10-18 10:07:09', 23),
(9, 'Beeswax Food Wraps', 'Natural alternative to plastic wrap, keeps food fresh longer.', 179.99, 2.17, 'image_beeswax_wraps.jpg', 2, '2025-10-18 10:07:09', 38),
(10, 'Compostable Dish Sponges', 'Plant-based sponges that biodegrade after use.', 89.99, 2.28, 'image_dish_sponges.jpg', 2, '2025-10-18 10:07:09', 19),
(11, 'Stainless Steel Straws & Cleaners', 'Durable reusable straws with cleaning brushes.', 149.99, 4.86, 'image_steel_straws.jpg', 2, '2025-10-18 10:07:09', 31),
(12, 'Recycled Glass Storage Jars', 'Airtight jars made from 100% recycled glass.', 159.99, 2.45, 'image_glass_jars.jpg', 2, '2025-10-18 10:07:09', 46),
(13, 'Organic Cotton Dish Towels', 'Soft, durable towels made from organic cotton fibers.', 129.99, 2.68, 'image_dish_towels.jpg', 2, '2025-10-18 10:07:09', 39),
(14, 'Recycled Glass Vases & Candle Holders', 'Beautiful decorative items made from repurposed glass.', 219.99, 1.06, 'image_glass_vases.jpg', 3, '2025-10-18 10:07:09', 7),
(15, 'Upcycled Wood Wall Art & Shelving', 'Handcrafted home decor made from reclaimed wood.', 349.99, 2.24, 'image_wood_art.jpg', 3, '2025-10-18 10:07:09', 18),
(16, 'Organic Cotton Throw Blankets & Cushion Covers', 'Cozy and breathable fabrics for a sustainable living space.', 399.99, 3.03, 'image_cotton_throws.jpg', 3, '2025-10-18 10:07:09', 16),
(17, 'Soy Wax Candles with Essential Oils', 'Non-toxic candles made from soy wax and natural scents.', 189.99, 3.44, 'image_soy_candles.jpg', 3, '2025-10-18 10:07:09', 27),
(18, 'Indoor Plants with Biodegradable Pots', 'Air-purifying plants with eco-friendly pots.', 179.99, 3.10, 'image_plants_pots.jpg', 3, '2025-10-18 10:07:09', 37),
(19, 'Eco-friendly Paint & Finishes', 'Safe and sustainable paints partnered with eco-brands.', 299.99, 0.17, 'image_eco_paint.jpg', 3, '2025-10-18 10:07:09', 3),
(20, 'Refillable Shampoo & Conditioner Bottles', 'Zero-waste refillable containers for haircare.', 169.99, 1.55, 'image_refillable_bottles.jpg', 4, '2025-10-18 10:07:09', 4),
(21, 'Bamboo Toothbrushes & Holders', 'Biodegradable toothbrushes with matching eco-holders.', 79.99, 2.25, 'image_bamboo_toothbrushes.jpg', 4, '2025-10-18 10:07:09', 9),
(22, 'Compostable Floss & Packaging', 'Sustainable dental floss with plastic-free packaging.', 59.99, 1.60, 'image_compostable_floss.jpg', 4, '2025-10-18 10:07:09', 35),
(23, 'Organic Cotton Towels & Bathrobes', 'Luxurious bath essentials made from certified organic cotton.', 449.99, 1.24, 'image_bath_towels.jpg', 4, '2025-10-18 10:07:09', 46),
(24, 'Natural Loofahs & Exfoliating Mitts', 'Gentle, biodegradable body exfoliators.', 99.99, 1.38, 'image_loofahs.jpg', 4, '2025-10-18 10:07:09', 25),
(25, 'Plastic-Free Deodorant & Skincare', 'Clean, eco-conscious personal care essentials.', 179.99, 3.22, 'image_skincare.jpg', 4, '2025-10-18 10:07:09', 37),
(26, 'Reusable Water Bottles', 'Bottles made from recycled stainless steel or glass.', 199.99, 1.93, 'image_water_bottles.jpg', 5, '2025-10-18 10:07:09', 10),
(27, 'Eco-friendly Yoga Mats & Accessories', 'Non-toxic, biodegradable yoga mats and straps.', 449.99, 0.01, 'image_yoga_mats.jpg', 5, '2025-10-18 10:07:09', 36),
(28, 'Sustainable Journals & Stationery', 'Recycled paper notebooks and pens.', 159.99, 4.24, 'image_stationery.jpg', 5, '2025-10-18 10:07:09', 2),
(29, 'Solar-powered Lanterns & Chargers', 'Renewable energy lighting and charging solutions.', 379.99, 1.17, 'image_solar_lanterns.jpg', 5, '2025-10-18 10:07:09', 49),
(30, 'Organic Herbal Teas', 'Eco-packaged blends sourced from organic farms.', 129.99, 3.12, 'image_herbal_tea.jpg', 5, '2025-10-18 10:07:09', 41),
(31, 'Mindfulness Kits', 'Relaxation sets with incense, candles, and journals.', 299.99, 2.10, 'image_mindfulness_kits.jpg', 5, '2025-10-18 10:07:09', 7),
(32, 'Wooden Toys', 'Non-toxic, handcrafted toys from FSC-certified wood.', 249.99, 1.14, 'image_wooden_toys.jpg', 6, '2025-10-18 10:07:09', 11),
(33, 'Organic Cotton Baby Clothes & Blankets', 'Soft, chemical-free baby essentials.', 329.99, 4.42, 'image_baby_clothes.jpg', 6, '2025-10-18 10:07:09', 32),
(34, 'Reusable Cloth Diapers', 'Washable, eco-friendly diaper options.', 279.99, 3.65, 'image_cloth_diapers.jpg', 6, '2025-10-18 10:07:09', 28),
(35, 'Natural Pet Grooming Products', 'Gentle and chemical-free care for pets.', 159.99, 4.99, 'image_pet_grooming.jpg', 6, '2025-10-18 10:07:09', 45),
(36, 'Eco-friendly Pet Toys', 'Durable toys made from recycled or natural materials.', 139.99, 4.00, 'image_pet_toys.jpg', 6, '2025-10-18 10:07:09', 38),
(37, 'Biodegradable Waste Bags', 'Compostable waste bags for easy and clean pet care.', 99.99, 0.05, 'image_waste_bags.jpg', 6, '2025-10-18 10:07:09', 6),
(38, 'Compost Bins & Worm Farms', 'Efficient home composting systems for organic waste.', 499.99, 3.25, 'image_compost_bins.jpg', 7, '2025-10-18 10:07:09', 14),
(39, 'Rainwater Harvesting Kits', 'Collect and reuse rainwater for garden irrigation.', 899.99, 1.07, 'image_rainwater_kits.jpg', 7, '2025-10-18 10:07:09', 3),
(40, 'Seed Starter Kits (Heirloom Seeds)', 'Eco seed kits for herbs, vegetables, and flowers.', 199.99, 0.64, 'image_seed_kits.jpg', 7, '2025-10-18 10:07:09', 20),
(41, 'Solar-powered Garden Lights', 'Energy-efficient lighting powered by sunlight.', 349.99, 4.96, 'image_garden_lights.jpg', 7, '2025-10-18 10:07:09', 42),
(42, 'Recycled Plastic Planters', 'Durable planters made from upcycled plastic.', 229.99, 2.88, 'image_recycled_planters.jpg', 7, '2025-10-18 10:07:09', 50),
(43, 'Organic Fertilizers & Pest Repellents', 'Natural plant boosters and safe pest control solutions.', 189.99, 4.54, 'image_fertilizers_repellents.jpg', 7, '2025-10-18 10:07:09', 23);

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `subscription_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `start_date` datetime DEFAULT current_timestamp(),
  `next_delivery_date` datetime DEFAULT NULL,
  `frequency` enum('weekly','biweekly','monthly') DEFAULT 'monthly',
  `quantity` int(11) DEFAULT 1,
  `status` enum('active','paused','cancelled') DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`subscription_id`, `user_id`, `product_id`, `start_date`, `next_delivery_date`, `frequency`, `quantity`, `status`) VALUES
(6, 1, 2, '2025-10-23 17:28:57', '2025-11-23 17:28:57', 'monthly', 1, 'cancelled'),
(7, 1, 11, '2025-10-23 17:47:40', '2025-11-23 17:47:40', 'monthly', 1, 'cancelled'),
(8, 1, 1, '2025-10-23 18:01:43', '2025-11-23 18:01:43', 'monthly', 1, 'cancelled'),
(9, 1, 2, '2025-10-23 22:17:51', '2025-11-23 22:17:51', 'monthly', 1, 'cancelled'),
(10, 3, 1, '2025-10-28 23:23:39', '2025-11-28 22:23:39', 'monthly', 1, 'cancelled'),
(11, 3, 2, '2025-10-29 20:34:08', '2025-11-29 19:34:08', 'monthly', 1, 'cancelled'),
(12, 3, 1, '2025-10-31 00:16:04', '2025-11-30 23:16:04', 'monthly', 1, 'active');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `eco_points` int(11) DEFAULT 0,
  `date_created` timestamp NOT NULL DEFAULT current_timestamp(),
  `role` enum('admin','user') NOT NULL DEFAULT 'user'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `password`, `eco_points`, `date_created`, `role`) VALUES
(1, 'Kimmy M', 'kim29@gmail.com', '$2y$10$OpZkAsM6X0VwW1uhbVum8.LSu723htbJSeio.pODSCOZtEf.4QVWe', 85, '2025-10-18 16:52:39', 'user'),
(3, 'Jeremy P', 'admin29@gmail.com', '$2y$10$hhExo7dz/ot4PIS.WEqb4OvdeyeKtOX8Wtv4MY8Fe8UNwrVzIsB.O', 190, '2025-10-23 21:33:13', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `vouchers`
--

CREATE TABLE `vouchers` (
  `voucher_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `is_used` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `vouchers`
--

INSERT INTO `vouchers` (`voucher_id`, `user_id`, `code`, `amount`, `is_used`, `created_at`) VALUES
(1, 1, '3A885BE5', 10.00, 1, '2025-10-21 22:28:54'),
(2, 1, 'AE0A86D4', 10.00, 0, '2025-10-23 15:20:59'),
(3, 3, 'E8764C98', 40.00, 0, '2025-10-28 21:23:22');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`admin_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `community_comments`
--
ALTER TABLE `community_comments`
  ADD PRIMARY KEY (`comment_id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `community_posts`
--
ALTER TABLE `community_posts`
  ADD PRIMARY KEY (`post_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`message_id`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`),
  ADD KEY `fk_products_category` (`category_id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`subscription_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD PRIMARY KEY (`voucher_id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `admin_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `community_comments`
--
ALTER TABLE `community_comments`
  MODIFY `comment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `community_posts`
--
ALTER TABLE `community_posts`
  MODIFY `post_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `message_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `subscription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `vouchers`
--
ALTER TABLE `vouchers`
  MODIFY `voucher_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `community_comments`
--
ALTER TABLE `community_comments`
  ADD CONSTRAINT `community_comments_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `community_posts` (`post_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `community_comments_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `community_posts`
--
ALTER TABLE `community_posts`
  ADD CONSTRAINT `community_posts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  ADD CONSTRAINT `subscriptions_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `vouchers`
--
ALTER TABLE `vouchers`
  ADD CONSTRAINT `vouchers_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
