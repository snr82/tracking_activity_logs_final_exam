-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 17, 2026 at 10:07 AM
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
-- Database: `booktrack_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `action_performed` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `username`, `action_performed`, `created_at`) VALUES
(17, 'DELEON', 'Added a new book', '2026-05-17 07:41:12'),
(18, 'DELEON', 'Updated a book', '2026-05-17 07:45:16'),
(19, 'DELEON', 'Deleted a book', '2026-05-17 07:47:32'),
(20, 'DELEON', 'Added a new book', '2026-05-17 07:51:09'),
(21, 'hello', 'Added a new book', '2026-05-17 07:53:14'),
(22, 'hello', 'Added a new book', '2026-05-17 07:53:44'),
(23, 'hello', 'Updated a book', '2026-05-17 07:54:37'),
(24, 'hello', 'Deleted a book', '2026-05-17 07:57:49');

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int(11) NOT NULL,
  `book_title` varchar(100) DEFAULT NULL,
  `added_by` int(11) DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `book_title`, `added_by`, `last_updated`) VALUES
(9, 'Song of the Hollow Citadel 3', 6, '2026-05-17 07:25:06'),
(11, 'Ark Retaliating', 6, '2026-05-17 07:29:35'),
(12, 'The Sun of the Lodestar', 6, '2026-05-17 07:29:43'),
(14, 'Song of the Hollow Citadel ', 6, '2026-05-17 07:30:01'),
(15, 'Hollow Citadel ', 7, '2026-05-17 07:34:00'),
(16, 'DL- 1', 7, '2026-05-17 07:45:16'),
(17, 'Update 1', 7, '2026-05-17 07:54:37'),
(18, 'Insert 2', 6, '2026-05-17 07:53:14'),
(19, 'Insert 3', 6, '2026-05-17 07:53:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`) VALUES
(1, 'TDL', 'tdl@gmail.com', '$2y$10$nHPdtXYZfQkbDu.ghkHDeuoVzH45f5b8j0kDNk6TYmG0DBUMoiBGa'),
(6, 'hello', 'hello@gmail.com', '$2y$10$DMQuuNjyxi2WEki3hrs0jOqdIx79cmDupkEq8TlriDD3TYyerhHti'),
(7, 'DELEON', 'deleon@gmail.com', '$2y$10$SiQGLI0P0SctyAFnHPpDAOm54uGDcGtD.4UDDh6AVligN1/fbgy16');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
