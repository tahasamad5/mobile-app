-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3307
-- Generation Time: Jan 02, 2026 at 03:51 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `salon_booking`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `booking_date` date NOT NULL,
  `booking_time` time NOT NULL,
  `status` varchar(20) DEFAULT 'pending' COMMENT 'pending, confirmed, cancelled, completed',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `user_id`, `service_id`, `booking_date`, `booking_time`, `status`, `notes`, `created_at`) VALUES
(1, 1, 3, '2025-12-29', '12:20:00', 'confirmed', 'hello', '2025-12-29 18:06:07'),
(2, 1, 3, '2025-12-31', '09:53:00', 'completed', 'sdfgrsdg', '2025-12-30 07:53:30');

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration` int(11) NOT NULL COMMENT 'Duration in minutes',
  `image_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`id`, `name`, `description`, `price`, `duration`, `image_url`, `created_at`) VALUES
(1, 'Haircut', 'Professional haircut for men', 15.00, 30, 'https://images.unsplash.com/photo-1599351431202-1e0f0137899a?w=400', '2025-12-29 17:31:35'),
(2, 'Hair Coloring', 'Full hair coloring service', 50.00, 90, 'https://images.unsplash.com/photo-1622286342621-4bd786c2447c?w=400', '2025-12-29 17:31:35'),
(3, 'Beard Trim', 'Beard trimming and styling', 10.00, 20, 'https://images.unsplash.com/photo-1585747860715-2ba37e788b70?w=400', '2025-12-29 17:31:35'),
(4, 'Shave', 'Classic shave with hot towel', 12.00, 25, 'https://images.unsplash.com/photo-1633681926022-84c23e8cb2d6?w=400', '2025-12-29 17:31:35'),
(5, 'Hair Treatment', 'Deep conditioning treatment', 30.00, 45, 'https://images.unsplash.com/photo-1621605815971-fbc98d665033?w=400', '2025-12-29 17:31:35'),
(6, 'Facial', 'Refreshing facial treatment', 40.00, 60, 'https://images.unsplash.com/photo-1503951914875-452162b0f3f1?w=400', '2025-12-29 17:31:35');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `is_admin` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `is_admin`, `created_at`) VALUES
(1, 'Hussein', 'husseindhaybi8@gmail.com', '$2y$10$6vqXA/JxAGbVd1OY5fzzXuYgSVQgvaKEysoKkslXAS2qGxIE8DvrW', '71874503', 0, '2025-12-29 18:04:03'),
(3, 'taha', 'taha@gmail.com', '$2y$10$lMq3FfyHXDjlFx/MjlWQZOSHYJhberF7DssbQMH0vlBtRJmjFisUi', '71874503', 1, '2025-12-30 07:28:49');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `service_id` (`service_id`),
  ADD KEY `idx_user_bookings` (`user_id`,`booking_date`),
  ADD KEY `idx_booking_status` (`status`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
