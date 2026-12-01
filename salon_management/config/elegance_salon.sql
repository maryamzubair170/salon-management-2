-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 01, 2026 at 06:40 PM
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
-- Database: `elegance_salon`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `appointment_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `stylist_id` int(11) DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'Booked',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`appointment_id`, `client_id`, `service_id`, `stylist_id`, `appointment_date`, `appointment_time`, `status`, `created_at`) VALUES
(1, 2, 3, NULL, '2026-11-26', '14:30:00', 'Confirmed', '2026-11-26 12:31:38'),
(2, 3, 11, NULL, '2026-11-30', '16:30:00', 'Confirmed', '2026-11-26 12:32:32'),
(3, 3, 11, NULL, '2026-11-30', '16:30:00', 'Cancelled', '2026-11-26 12:33:23'),
(4, 4, 8, NULL, '2026-11-28', '13:30:00', 'Confirmed', '2026-11-27 07:24:18'),
(5, 5, 15, NULL, '2026-12-06', '15:00:00', 'Confirmed', '2026-11-27 13:53:19'),
(6, 7, 1, NULL, '2026-12-01', '15:30:00', 'Confirmed', '2026-12-01 04:58:48'),
(7, 8, 3, NULL, '2027-07-19', '15:00:00', 'Confirmed', '2026-12-01 05:01:16'),
(8, 9, 8, 1, '2026-12-20', '16:00:00', 'Confirmed', '2026-12-01 15:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `billings`
--

CREATE TABLE `billings` (
  `client_id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `service_name` varchar(100) NOT NULL,
  `service_amount` int(11) NOT NULL,
  `status` varchar(30) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `billings`
--

INSERT INTO `billings` (`client_id`, `client_name`, `service_name`, `service_amount`, `status`, `created_at`) VALUES
(1, 'Nimra Khan', 'Haircut', 4000, 'Pending', '2026-11-23 09:51:32');

-- --------------------------------------------------------

--
-- Table structure for table `clients`
--

CREATE TABLE `clients` (
  `client_id` int(11) NOT NULL,
  `client_name` varchar(100) NOT NULL,
  `client_phone` varchar(40) NOT NULL,
  `client_email` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `clients`
--

INSERT INTO `clients` (`client_id`, `client_name`, `client_phone`, `client_email`, `created_at`) VALUES
(1, 'Nimra Khan', '0123456789', 'Nimra@gmail.com', '2026-11-23 09:36:34'),
(2, 'Rabia Farooq', '', '', '2026-11-26 12:31:38'),
(3, 'Warda khan', '', '', '2026-11-26 12:32:32'),
(4, 'Aiman Saleem', '', '', '2026-11-27 07:24:18'),
(5, 'Zara Shah', '', '', '2026-11-27 13:53:19'),
(6, 'Rabia Farooq', '3332226555', 'rabiafarooq@gmail.com', '2026-11-27 13:56:40'),
(7, 'Maryam', '', '', '2026-12-01 04:58:48'),
(8, 'hadia', '', '', '2026-12-01 05:01:16'),
(9, 'Saba Atiq', '', '', '2026-12-01 15:06:49');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `id` int(11) NOT NULL,
  `item` varchar(100) NOT NULL,
  `quantity` int(11) NOT NULL,
  `price` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`id`, `item`, `quantity`, `price`) VALUES
(1, 'Hair Shampoo', 20, 1200),
(2, 'Hair Conditioner', 15, 950),
(3, 'Hair Color', 10, 800),
(4, 'Face Cream', 12, 1500),
(5, 'Hair Serum', 8, 1100),
(6, 'Shampoo', 25, 1200),
(7, 'Hair Conditioner', 20, 1500),
(8, 'Hair Color', 15, 2500),
(9, 'Hair Serum', 18, 2000),
(10, 'Hair Spray', 15, 1300),
(11, 'Hair Mask', 12, 2200),
(12, 'Face Cleanser', 20, 1100),
(13, 'Facial Scrub', 15, 1000),
(14, 'Facial Cream', 18, 1800),
(15, 'Wax Beans', 20, 1500),
(16, 'Nail Polish', 35, 500),
(17, 'Nail Polish Remover', 15, 400),
(18, 'Cuticle Oil', 12, 800),
(19, 'Cuticle Remover', 10, 700),
(20, 'Nail Buffer', 20, 300),
(21, 'Manicure Cream', 15, 900),
(22, 'Foot Scrub', 15, 1000),
(23, 'Foot Cream', 18, 1200),
(24, 'Pedicure Salt', 12, 850),
(25, 'Heel Repair Cream', 10, 1100);

-- --------------------------------------------------------

--
-- Table structure for table `services`
--

CREATE TABLE `services` (
  `service_id` int(11) NOT NULL,
  `service_title` varchar(50) NOT NULL,
  `service_detail` varchar(50) NOT NULL,
  `service_price` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `services`
--

INSERT INTO `services` (`service_id`, `service_title`, `service_detail`, `service_price`) VALUES
(1, 'Haircut', 'Professional haircut designed to suit your face sh', 0),
(2, 'Hair Styling', 'Beautiful hair styling for casual outings, parties', 0),
(3, 'Hair Coloring', 'Full hair coloring service using professional qual', 0),
(4, 'Hair Highlights', 'Adding highlights to hair for a natural and attrac', 0),
(5, 'Hair Straightening', 'Smoothing and straightening hair for a sleek, stra', 0),
(6, 'Hair Keratin Treatment', 'Keratin treatment to reduce frizz and make hair sm', 0),
(7, 'Hair Wash', 'Refreshing hair wash with shampoo and conditioner.', 0),
(8, 'Blow Dry', 'Professional blow drying for volume, smoothness, a', 0),
(9, 'Bridal Makeup', 'Complete bridal makeup for weddings and special ev', 0),
(10, 'Party Makeup', 'Elegant makeup for parties, celebrations, and even', 0),
(11, 'Facial', 'Deep cleansing facial to refresh and improve skin ', 0),
(12, 'Skin Cleanup', 'Basic skin cleansing to remove dirt, oil, and impu', 0),
(13, 'Manicure', 'Hand and nail care including shaping, cleaning, an', 0),
(14, 'Pedicure', 'Foot care treatment including cleaning, exfoliatio', 0),
(15, 'Nail Art', 'Creative nail designs using colors, patterns, and ', 0),
(16, 'Gel Nails', 'Long-lasting gel nail polish with a glossy finish.', 0),
(17, 'Eyebrow Threading', 'Eyebrow shaping using threading for a clean and de', 0),
(18, 'Upper Lip Threading', 'Removal of unwanted upper lip hair using threading', 0),
(19, 'Waxing', 'Hair removal service for smooth and clean skin.', 0),
(20, 'Eyelash Extensions', 'Enhancing eyelashes with extensions for a fuller a', 0),
(21, 'Mehndi', 'Beautiful henna designs for weddings, festivals, a', 0),
(22, 'Body Massage', 'Relaxing massage to help relieve tension and promo', 0),
(23, 'Hair Spa', 'Deep conditioning hair treatment to nourish and re', 0),
(24, 'Anti-Aging Facial', 'Facial treatment designed to improve skin texture ', 0),
(25, 'Bridal Hairstyling', 'Special bridal hair styling with curls, buns, brai', 0),
(26, 'Haircut', 'Professional haircut and styling', 1500),
(27, 'Hair Wash', 'Hair washing with shampoo and conditioner', 800),
(28, 'Hair Styling', 'Professional hair styling for occasions', 2000),
(29, 'Hair Straightening', 'Temporary hair straightening service', 2500),
(30, 'Hair Coloring', 'Full hair coloring service', 5000),
(31, 'Hair Highlights', 'Hair highlighting and color treatment', 6000),
(32, 'Hair Spa', 'Deep conditioning and hair nourishment', 3000),
(33, 'Keratin Treatment', 'Hair smoothing and keratin treatment', 8000),
(34, 'Facial', 'Deep cleansing and refreshing facial treatment', 2500),
(35, 'Gold Facial', 'Gold facial for skin cleansing and glow', 3500),
(36, 'Hydra Facial', 'Deep hydration and skin cleansing treatment', 5000),
(37, 'Face Cleanup', 'Basic face cleansing and exfoliation', 1500),
(38, 'Full Body Wax', 'Full body hair removal service', 4000),
(39, 'Eyebrow Threading', 'Eyebrow shaping through threading', 300),
(40, 'Party Makeup', 'Professional makeup for parties and events', 5000),
(41, 'Bridal Makeup', 'Complete professional bridal makeup', 25000),
(42, 'Manicure', 'Nail cleaning, shaping, cuticle care and polish', 1200),
(43, 'Pedicure', 'Foot soaking, exfoliation, nail care and polish', 1500),
(44, 'Manicure and Pedicure', 'Complete hand and foot care treatment', 2500),
(45, 'Nail Art', 'Creative nail designs and decoration', 1000),
(46, 'Haircut', 'Professional haircut and styling', 1500),
(47, 'Hair Wash', 'Hair washing with shampoo and conditioner', 800),
(48, 'Hair Styling', 'Professional hair styling for occasions', 2000),
(49, 'Hair Straightening', 'Temporary hair straightening service', 2500),
(50, 'Hair Coloring', 'Full hair coloring service', 5000),
(51, 'Hair Highlights', 'Hair highlighting and color treatment', 6000),
(52, 'Hair Spa', 'Deep conditioning and hair nourishment', 3000),
(53, 'Keratin Treatment', 'Hair smoothing and keratin treatment', 8000),
(54, 'Facial', 'Deep cleansing and refreshing facial treatment', 2500),
(55, 'Gold Facial', 'Gold facial for skin cleansing and glow', 3500),
(56, 'Hydra Facial', 'Deep hydration and skin cleansing treatment', 5000),
(57, 'Face Cleanup', 'Basic face cleansing and exfoliation', 1500),
(58, 'Full Body Wax', 'Full body hair removal service', 4000),
(59, 'Eyebrow Threading', 'Eyebrow shaping through threading', 300),
(60, 'Party Makeup', 'Professional makeup for parties and events', 5000),
(61, 'Bridal Makeup', 'Complete professional bridal makeup', 25000),
(62, 'Manicure', 'Nail cleaning, shaping, cuticle care and polish', 1200),
(63, 'Pedicure', 'Foot soaking, exfoliation, nail care and polish', 1500),
(64, 'Manicure and Pedicure', 'Complete hand and foot care treatment', 2500),
(65, 'Nail Art', 'Creative nail designs and decoration', 1000),
(66, 'Haircut', 'Professional haircut and styling', 1500),
(67, 'Hair Wash', 'Hair washing with shampoo and conditioner', 800),
(68, 'Hair Styling', 'Professional hair styling for occasions', 2000),
(69, 'Hair Straightening', 'Temporary hair straightening service', 2500),
(70, 'Hair Coloring', 'Full hair coloring service', 5000),
(71, 'Hair Highlights', 'Hair highlighting and color treatment', 6000),
(72, 'Hair Spa', 'Deep conditioning and hair nourishment', 3000),
(73, 'Keratin Treatment', 'Hair smoothing and keratin treatment', 8000),
(74, 'Facial', 'Deep cleansing and refreshing facial treatment', 2500),
(75, 'Gold Facial', 'Gold facial for skin cleansing and glow', 3500),
(76, 'Hydra Facial', 'Deep hydration and skin cleansing treatment', 5000),
(77, 'Face Cleanup', 'Basic face cleansing and exfoliation', 1500),
(78, 'Full Body Wax', 'Full body hair removal service', 4000),
(79, 'Eyebrow Threading', 'Eyebrow shaping through threading', 300),
(80, 'Party Makeup', 'Professional makeup for parties and events', 5000),
(81, 'Bridal Makeup', 'Complete professional bridal makeup', 25000),
(82, 'Manicure', 'Nail cleaning, shaping, cuticle care and polish', 1200),
(83, 'Pedicure', 'Foot soaking, exfoliation, nail care and polish', 1500),
(84, 'Manicure and Pedicure', 'Complete hand and foot care treatment', 2500),
(85, 'Nail Art', 'Creative nail designs and decoration', 1000);

-- --------------------------------------------------------

--
-- Table structure for table `stylists`
--

CREATE TABLE `stylists` (
  `stylist_id` int(11) NOT NULL,
  `stylist_name` varchar(50) NOT NULL,
  `stylist_speciality` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stylists`
--

INSERT INTO `stylists` (`stylist_id`, `stylist_name`, `stylist_speciality`) VALUES
(1, 'Ayesha Khan', 'Hair Styling'),
(2, 'Sana Ali', 'Bridal Makeup'),
(3, 'Hira Ahmed', 'Hair Coloring'),
(4, 'Maham Sheikh', 'Nail Art'),
(5, 'Zoya Malik', 'Facial Treatments');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `user_firstname` varchar(60) NOT NULL,
  `user_lastname` varchar(60) NOT NULL,
  `user_email` varchar(120) NOT NULL,
  `user_password` varchar(255) NOT NULL,
  `user_role` varchar(30) NOT NULL DEFAULT 'customers'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `user_firstname`, `user_lastname`, `user_email`, `user_password`, `user_role`) VALUES
(1, 'Maryam', 'Admin', 'admin@elegance.com', '8cb2237d0679ca88db6464eac60da96345513964', 'admin'),
(2, 'Ayesha', 'Reception', 'reception@elegance.com', '8cb2237d0679ca88db6464eac60da96345513964', 'receptionist'),
(3, 'Zoya', 'Stylist', 'stylish@elegance.com', '8cb2237d0679ca88db6464eac60da96345513964', 'stylist'),
(5, 'Maham ', 'Tariq', 'mahamtariq222@gmail.com', '1a9b9508b6003b68ddfe03a9c8cbc4bd4388339b', 'customers'),
(6, 'Fatima', 'Abbas', 'fatimaabbas777@gmail.com', 'd559965849921585c1849af03b7a51638700d979', 'customers'),
(7, 'Zara', 'Shah', 'zarashah888@gmail.com', '9eab102e8f9431bb23016851d11e658e0b20b730', 'customers'),
(8, 'MARYAM', 'ZUBAIR', 'maryamzubair170@gmail.com', '8cb2237d0679ca88db6464eac60da96345513964', 'customers'),
(9, 'Maryam', 'Moosa', 'maryam000@gmail.com', '6934105ad50010b814c933314b1da6841431bc8b', 'customer');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`appointment_id`);

--
-- Indexes for table `billings`
--
ALTER TABLE `billings`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`client_id`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`service_id`);

--
-- Indexes for table `stylists`
--
ALTER TABLE `stylists`
  ADD PRIMARY KEY (`stylist_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `appointment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `billings`
--
ALTER TABLE `billings`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `clients`
--
ALTER TABLE `clients`
  MODIFY `client_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `services`
--
ALTER TABLE `services`
  MODIFY `service_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `stylists`
--
ALTER TABLE `stylists`
  MODIFY `stylist_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
