-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 25, 2026 at 04:43 AM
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
-- Database: `db_mahasiswa`
--

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id` int(11) NOT NULL,
  `nim` varchar(20) NOT NULL COMMENT 'Nomor Induk Mahasiswa',
  `nama` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `no_hp` varchar(15) DEFAULT NULL,
  `jurusan` enum('Teknik Informatika','Sistem Informasi','Teknik Komputer','Manajemen Informatika','Teknik Elektro') NOT NULL,
  `angkatan` year(4) NOT NULL,
  `ipk` decimal(3,2) DEFAULT 0.00 COMMENT 'Range 0.00 - 4.00',
  `status` enum('Aktif','Cuti','Lulus','DO') DEFAULT 'Aktif',
  `foto_url` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id`, `nim`, `nama`, `email`, `no_hp`, `jurusan`, `angkatan`, `ipk`, `status`, `foto_url`, `created_at`, `updated_at`) VALUES
(1, '2021001001', 'Andi Pratama', 'andi@email.com', '081234567890', 'Teknik Informatika', '2021', 3.75, 'Aktif', NULL, '2026-04-22 06:45:21', '2026-04-24 08:57:14'),
(2, '2021001002', 'Bunga Lestari', 'bunga@email.com', '081234567891', 'Sistem Informasi', '2021', 3.50, 'Aktif', NULL, '2026-04-22 06:45:21', '2026-04-22 06:45:21'),
(3, '2020001003', 'Candra Wijaya', 'candra@email.com', '081234567892', 'Teknik Komputer', '2020', 3.20, 'Aktif', NULL, '2026-04-22 06:45:21', '2026-04-22 06:45:21'),
(4, '2020001004', 'Dina Maharani', 'dina@email.com', '081234567893', 'Manajemen Informatika', '2020', 2.90, 'Cuti', NULL, '2026-04-22 06:45:21', '2026-04-22 06:45:21'),
(5, '2019001005', 'Eko Saputra', 'eko@email.com', '081234567894', 'Teknik Informatika', '2019', 3.80, 'Lulus', NULL, '2026-04-22 06:45:21', '2026-04-22 06:45:21'),
(6, '2022001006', 'Fitri Handayani', 'fitri@email.com', '081234567895', 'Sistem Informasi', '2022', 3.60, 'Aktif', NULL, '2026-04-22 06:45:21', '2026-04-22 06:45:21'),
(8, '2021001008', 'Hana Permatasari', 'hana@email.com', '081234567897', 'Teknik Informatika', '2021', 3.90, 'Aktif', NULL, '2026-04-22 06:45:21', '2026-04-22 06:45:21'),
(14, '2021001009', 'Putri Saraswati', 'putri009@gmail.com', '098654376989', 'Teknik Informatika', '2022', 3.75, 'Lulus', NULL, '2026-04-25 02:18:04', '2026-04-25 02:18:40');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL COMMENT 'bcrypt hashed',
  `nama_lengkap` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `nama_lengkap`, `created_at`) VALUES
(1, 'admin', '$2b$12$wtm94.DnhRsRnrVfb/B/re7Q1k5/BwJtMjozgjEO9welAkXEZcddy', 'Administrator', '2026-04-22 06:45:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nim` (`nim`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
