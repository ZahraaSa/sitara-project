-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jan 01, 2027 at 08:13 PM
-- Server version: 10.11.20-MariaDB
-- PHP Version: 8.6.1

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `twentyfive_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `hall_id` int(10) UNSIGNED NOT NULL,
  `event_date` date NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `status` enum('pending','confirmed','rejected','cancelled') NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `gallery`
--

CREATE TABLE `gallery` (
  `id` int(10) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `caption` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `halls`
--

CREATE TABLE `halls` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `capacity` int(10) UNSIGNED NOT NULL,
  `private_price` decimal(10,2) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `news`
--

CREATE TABLE `news` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `news`
--

INSERT INTO `news` (`id`, `title`, `content`, `image`, `created_at`) VALUES
(1, 'bnn', 'jkl', 'https://www.pinterest.com/pin/1034420608155658064/', '2027-01-01 13:03:39'),
(2, 'fghjk', 'dfghjk', 'https://www.pinterest.com/pin/1034420608155658064', '2027-01-01 13:04:19'),
(3, 'bbhh', 'dxcfgvbhnjkml,', 'https://i.pinimg.com/736x/15/d9/f6/15d9f6bf22058af717aed4929f67545e.jpg', '2027-01-01 13:12:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `created_at`) VALUES
(4, 'admin', 'admin@2500.local', '$2y$12$XhNrcmLtzalSD79DenZQkevNBvxTQXf6SS214Fl4RZ29yX7ZTFF8W', 'admin', '2026-12-30 19:19:21'),
(5, 'zahraa', 'zahraa@2500.local', '$2y$12$qo4St7w/.9nVEOFCF3T0eeqOMklcFAmpDUDT4IYPDU6h5dK27coPC', 'user', '2027-01-01 15:22:20'),
(7, 'Sara Haddad', 'sara@2500.local', '$2y$12$VYwT3f3z1Zkf.cz8bs8iwupDazEol8Og/BfX6uASCmX.GcJlfwAiC', 'user', '2027-01-01 15:22:21'),
(8, 'Karim Nasser', 'karim@2500.local', '$2y$12$IhYZsF77w9qOPueji3eu.uclNhCREZJHq9thJr2ntjJMUReDjXWbq', 'user', '2027-01-01 15:22:22'),
(9, 'Lina Mansour', 'lina@2500.local', '$2y$12$qrpwbiRj3kJ119tFFQUvVuxumJOFI9tstUbrqR6laOp4toAukNasu', 'user', '2027-01-01 15:22:23'),
(10, 'Omar Khalil', 'omar@2500.local', '$2y$12$yTxDZIo1Sgt3NGDGqSXk1uWc9vaTyvm9hwy83l8CFA7V/rC5.ECnq', 'user', '2027-01-01 15:22:23'),
(11, 'Maya Darwish', 'maya@2500.local', '$2y$12$us/MYu3bRImpJa5GrDJVqe6T9gJrELBvgor4cane6uj14ur9KvS1G', 'user', '2027-01-01 15:22:24'),
(12, 'Noor Salem', 'noor@2500.local', '$2y$12$CmY1KZpaVTyvLB1h54cl.uFDkJsgoZak0UuPi9rqrwmnOm0udOwUi', 'admin', '2027-01-01 15:22:25'),
(13, 'Rami Khoury', 'rami@2500.local', '$2y$12$mkhXuY91k7rn2NrmlnoLCebi4A6TP2gcV3c6ARKgHqSEcNeX6qXKO', 'user', '2027-01-01 15:24:25'),
(14, 'Hana Saleh', 'hana@2500.local', '$2y$12$F82ZHlsoWmouG9aQYuWjYO/AoWd9y9/5py7AjFoqENCZsh/B408Qi', 'user', '2027-01-01 15:24:25'),
(15, 'Tarek Jaber', 'tarek@2500.local', '$2y$12$UUV2j2geecKWeC37VmZ9q.tA8v9ky/khcHQQ06iVv1z/gbs8Rdgo2', 'user', '2027-01-01 15:24:26'),
(16, 'Yara Abboud', 'yara@2500.local', '$2y$12$OzCGhideZ.MDc.Ags3nINOPHn6tF/zhEXM9rNid3rKR9VagBeF8n6', 'user', '2027-01-01 15:24:26'),
(17, 'Fadi Barakat', 'fadi@2500.local', '$2y$12$kG5IgwNkHgsLOj5XYqCh8Oe.GTDqh6M7Pzw/rddUjlfQL4jPiSvti', 'user', '2027-01-01 15:24:27'),
(18, 'Dina Farouk', 'dina@2500.local', '$2y$12$9xLNWC1CBFE9d2YA3c2a0OwR2Bb5SCgoZomJpX88B./dFhvkvZxN6', 'user', '2027-01-01 15:24:28'),
(19, 'Ziad Harb', 'ziad@2500.local', '$2y$12$kh65QUd0P2X.hTtQzdm1sucSE3YIjOoehonBH.eZEYo6tifsYxtgy', 'admin', '2027-01-01 15:24:28'),
(20, 'Mona Hamdan', 'mona@2500.local', '$2y$12$4C.12NYoEzOv53kC2oKUeO0EpZpTFAS7QPOfl6I6FFXznQDWgbDlm', 'user', '2027-01-01 15:24:29'),
(21, 'Bilal Awad', 'bilal@2500.local', '$2y$12$1x6sIpQqq9uOseQJ1DJqreyaSgO/QxIMl.b1/CQ5BRtn3BNbcEZgO', 'user', '2027-01-01 15:24:30'),
(22, 'Salma Touma', 'salma@2500.local', '$2y$12$RoOMc1rkGxmPXbH1/zViveEps5DFkcSPeZTQc/wsZQEHqqpUhSz3S', 'user', '2027-01-01 15:24:30'),
(23, 'Adel Najjar', 'adel@2500.local', '$2y$12$c.6RR26bcbwQKr1Q6NdFx.2u9Op71NNIQipDNsF8ENQPHd4Ycu9zu', 'user', '2027-01-01 15:24:31'),
(24, 'Reem Kassab', 'reem@2500.local', '$2y$12$x83nyZl3U.i6W3vuxklbZ.SHgFcB9Ap3dh0EEMmD0d0Y1Ql7rvEDy', 'user', '2027-01-01 15:24:32'),
(25, 'Jad Moussa', 'jad@2500.local', '$2y$12$3P.GtihW/091fGoSHj3qse4XmFJU8Sfo7TkQPGvAIwuLzPZeb2zDC', 'user', '2027-01-01 15:24:32'),
(26, 'Layla Daher', 'layla@2500.local', '$2y$12$R5YxS4VoZSR.Q78eeE0Mhejejt/MD4kl2/Rsp6nxD2zvw.do3EXbu', 'user', '2027-01-01 15:24:33'),
(28, 'Nada Rizk', 'nada@2500.local', '$2y$12$Q0tDDNkvFlooGvw864aD9OZABJhOmBsnQHHP3DQVHSYWWZvF0DQeq', 'admin', '2027-01-01 15:24:34'),
(29, 'Walid Ghosn', 'walid@2500.local', '$2y$12$.ENzp2/eOLNb1Rw6.cxaNOy5n1gp7jRaH5zKl7KnY5cZkuR0C1Fr2', 'user', '2027-01-01 15:24:35'),
(30, 'Jana Chahine', 'jana@2500.local', '$2y$12$lT5Ga.//b.KXttCJ00zrc.l4eKxVLsW.2JeonHOWfn1QxpuTr/EtG', 'user', '2027-01-01 15:24:36'),
(31, 'Nabil Karam', 'nabil@2500.local', '$2y$12$4BDuU1GPO72Lj32MMSAYdeET.tpeW5DU0/zBBD0yosNH17hw8z0IO', 'user', '2027-01-01 15:24:37'),
(32, 'Rana Maalouf', 'rana@2500.local', '$2y$12$2Tn69mR33hTwbJj2GdQA4.M7cZzSNXUseeB.DG.OFBhK80Ykh5Wwq', 'user', '2027-01-01 15:24:37');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_booking_date` (`event_date`),
  ADD KEY `idx_booking_user` (`user_id`),
  ADD KEY `idx_booking_hall` (`hall_id`);

--
-- Indexes for table `gallery`
--
ALTER TABLE `gallery`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `halls`
--
ALTER TABLE `halls`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `news`
--
ALTER TABLE `news`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `gallery`
--
ALTER TABLE `gallery`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `halls`
--
ALTER TABLE `halls`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `news`
--
ALTER TABLE `news`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_booking_hall` FOREIGN KEY (`hall_id`) REFERENCES `halls` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_booking_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
