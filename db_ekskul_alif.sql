-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 11, 2026 at 11:28 AM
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
-- Database: `db_ekskul_alif`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_ekskul_alif`
--

CREATE TABLE `tbl_ekskul_alif` (
  `id_ekskul_alif` int(11) NOT NULL,
  `nama_ekskul_alif` varchar(100) NOT NULL,
  `jadwal_alif` varchar(100) DEFAULT NULL,
  `id_pembina_alif` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_kehadiran_alif`
--

CREATE TABLE `tbl_kehadiran_alif` (
  `id_kehadiran_alif` int(11) NOT NULL,
  `id_pendaftaran_alif` int(11) NOT NULL,
  `tanggal_alif` date DEFAULT NULL,
  `status_hadir_alif` enum('hadir','izin','sakit','alpha') DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_nilai_alif`
--

CREATE TABLE `tbl_nilai_alif` (
  `id_nilai_alif` int(11) NOT NULL,
  `id_pendaftaran_alif` int(11) NOT NULL,
  `nilai_alif` int(11) DEFAULT NULL,
  `keterangan_alif` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pegawai_alif`
--

CREATE TABLE `tbl_pegawai_alif` (
  `nip_alif` varchar(30) NOT NULL,
  `nama_alif` varchar(100) NOT NULL,
  `password_alif` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pembina_alif`
--

CREATE TABLE `tbl_pembina_alif` (
  `id_pembina_alif` int(11) NOT NULL,
  `nip_alif` varchar(30) DEFAULT NULL,
  `id_ekskul_alif` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_pendaftaran_alif`
--

CREATE TABLE `tbl_pendaftaran_alif` (
  `id_pendaftaran_alif` int(11) NOT NULL,
  `id_user_alif` int(11) NOT NULL,
  `id_ekskul_alif` int(11) NOT NULL,
  `tanggal_daftar_alif` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_user_alif`
--

CREATE TABLE `tbl_user_alif` (
  `id_user_alif` int(11) NOT NULL,
  `nama_alif` varchar(50) NOT NULL,
  `username_alif` varchar(50) NOT NULL,
  `password_alif` varchar(225) NOT NULL,
  `role_alif` enum('admin','siswa','','') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_user_alif`
--

INSERT INTO `tbl_user_alif` (`id_user_alif`, `nama_alif`, `username_alif`, `password_alif`, `role_alif`) VALUES
(4, 'alif', 'alif', 'scrypt:32768:8:1$yHTBtK9Umn4EONAL$c5f6568e7adb12a71b37724a5dbccfdd4349dfebd43cb88f4cf3ff490e060f9b6e8df3325e4eb0e9a7d9a37d8e921aa17e3b27ed8d7696e8f7f2d43472ef7057', 'siswa');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_ekskul_alif`
--
ALTER TABLE `tbl_ekskul_alif`
  ADD PRIMARY KEY (`id_ekskul_alif`),
  ADD KEY `id_pembina_alif` (`id_pembina_alif`);

--
-- Indexes for table `tbl_kehadiran_alif`
--
ALTER TABLE `tbl_kehadiran_alif`
  ADD PRIMARY KEY (`id_kehadiran_alif`),
  ADD KEY `id_pendaftaran_alif` (`id_pendaftaran_alif`);

--
-- Indexes for table `tbl_nilai_alif`
--
ALTER TABLE `tbl_nilai_alif`
  ADD PRIMARY KEY (`id_nilai_alif`),
  ADD KEY `id_pendaftaran_alif` (`id_pendaftaran_alif`);

--
-- Indexes for table `tbl_pegawai_alif`
--
ALTER TABLE `tbl_pegawai_alif`
  ADD PRIMARY KEY (`nip_alif`);

--
-- Indexes for table `tbl_pembina_alif`
--
ALTER TABLE `tbl_pembina_alif`
  ADD PRIMARY KEY (`id_pembina_alif`),
  ADD KEY `nip_alif` (`nip_alif`);

--
-- Indexes for table `tbl_pendaftaran_alif`
--
ALTER TABLE `tbl_pendaftaran_alif`
  ADD PRIMARY KEY (`id_pendaftaran_alif`),
  ADD KEY `id_user_alif` (`id_user_alif`),
  ADD KEY `id_ekskul_alif` (`id_ekskul_alif`);

--
-- Indexes for table `tbl_user_alif`
--
ALTER TABLE `tbl_user_alif`
  ADD PRIMARY KEY (`id_user_alif`),
  ADD UNIQUE KEY `username` (`username_alif`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_ekskul_alif`
--
ALTER TABLE `tbl_ekskul_alif`
  MODIFY `id_ekskul_alif` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_kehadiran_alif`
--
ALTER TABLE `tbl_kehadiran_alif`
  MODIFY `id_kehadiran_alif` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_nilai_alif`
--
ALTER TABLE `tbl_nilai_alif`
  MODIFY `id_nilai_alif` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_pembina_alif`
--
ALTER TABLE `tbl_pembina_alif`
  MODIFY `id_pembina_alif` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_pendaftaran_alif`
--
ALTER TABLE `tbl_pendaftaran_alif`
  MODIFY `id_pendaftaran_alif` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tbl_user_alif`
--
ALTER TABLE `tbl_user_alif`
  MODIFY `id_user_alif` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_ekskul_alif`
--
ALTER TABLE `tbl_ekskul_alif`
  ADD CONSTRAINT `tbl_ekskul_alif_ibfk_1` FOREIGN KEY (`id_pembina_alif`) REFERENCES `tbl_pembina_alif` (`id_pembina_alif`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `tbl_kehadiran_alif`
--
ALTER TABLE `tbl_kehadiran_alif`
  ADD CONSTRAINT `tbl_kehadiran_alif_ibfk_1` FOREIGN KEY (`id_pendaftaran_alif`) REFERENCES `tbl_pendaftaran_alif` (`id_pendaftaran_alif`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_nilai_alif`
--
ALTER TABLE `tbl_nilai_alif`
  ADD CONSTRAINT `tbl_nilai_alif_ibfk_1` FOREIGN KEY (`id_pendaftaran_alif`) REFERENCES `tbl_pendaftaran_alif` (`id_pendaftaran_alif`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `tbl_pembina_alif`
--
ALTER TABLE `tbl_pembina_alif`
  ADD CONSTRAINT `tbl_pembina_alif_ibfk_1` FOREIGN KEY (`nip_alif`) REFERENCES `tbl_pegawai_alif` (`nip_alif`);

--
-- Constraints for table `tbl_pendaftaran_alif`
--
ALTER TABLE `tbl_pendaftaran_alif`
  ADD CONSTRAINT `tbl_pendaftaran_alif_ibfk_1` FOREIGN KEY (`id_user_alif`) REFERENCES `tbl_user_alif` (`id_user_alif`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `tbl_pendaftaran_alif_ibfk_2` FOREIGN KEY (`id_ekskul_alif`) REFERENCES `tbl_ekskul_alif` (`id_ekskul_alif`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
