-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 01:17 AM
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
-- Database: `fullstack`
--
CREATE DATABASE IF NOT EXISTS `fullstack` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `fullstack`;

-- --------------------------------------------------------

--
-- Table structure for table `jawaban`
--

DROP TABLE IF EXISTS `jawaban`;
CREATE TABLE `jawaban` (
  `idjawaban` int(11) NOT NULL,
  `idsoal` int(11) NOT NULL,
  `isi_jawaban` text DEFAULT NULL,
  `benarkah` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `jawaban`
--

INSERT INTO `jawaban` (`idjawaban`, `idsoal`, `isi_jawaban`, `benarkah`) VALUES
(1, 1, 'Gary', 1),
(2, 1, 'Larry', 0),
(3, 1, 'Jerry', 0),
(4, 1, 'Rocky', 0),
(5, 2, 'Chum Bucket', 0),
(6, 2, 'Krusty Krab', 1),
(7, 2, 'Barg\'N-Mart', 0),
(8, 2, 'Weenie Hut Jr.', 0),
(9, 3, 'Squidward Tentacles', 0),
(10, 3, 'Mrs. Puff', 0),
(11, 3, 'Sheldon J. Plankton', 1),
(12, 3, 'Flying Dutchman', 0),
(13, 5, 'Patrick Star', 1),
(14, 5, 'Sandy Cheeks', 0),
(15, 5, 'Larry the Lobster', 0),
(16, 5, 'Mrs. Puff', 0),
(17, 8, 'Gitar', 0),
(18, 8, 'Klarinet', 1),
(19, 8, 'Drum', 0),
(20, 8, 'Biola', 0),
(21, 11, 'Di dalam Nanas', 0),
(22, 11, 'Di bawah Batu', 0),
(23, 11, 'Kubah Kaca (Treedome)', 1),
(24, 11, 'Di dalam Jangkar Kapal', 0),
(25, 15, 'Mermaid Man', 1),
(26, 15, 'Batman', 0),
(27, 15, 'Sponge Tron', 0),
(28, 15, 'Super Ray', 0),
(29, 23, 'Kelp City', 0),
(30, 23, 'Rock Bottom', 0),
(31, 23, 'Shell City', 0),
(32, 23, 'Bikini Bottom', 1),
(33, 34, 'Pearl', 1),
(34, 34, 'Karen', 0),
(35, 34, 'Sandy', 0),
(36, 34, 'Mindy', 0),
(37, 42, 'Mrs. Puff', 0),
(38, 42, 'Pearl', 0),
(39, 42, 'Karen', 1),
(40, 42, 'Betsy', 0),
(41, 55, 'Kuda Laut', 0),
(42, 55, 'Ubur-ubur', 1),
(43, 55, 'Cacing Tanah', 0),
(44, 55, 'Kerang', 0),
(45, 61, 'Uang', 1),
(46, 61, 'Krabby Patty', 0),
(47, 61, 'Resep Rahasia', 0),
(48, 61, 'Mutiara', 0),
(49, 77, 'Mrs. Puff', 1),
(50, 77, 'Mr. Krabs', 0),
(51, 77, 'Plankton', 0),
(52, 77, 'Squidward', 0),
(53, 88, 'Nanas', 0),
(54, 88, 'Jangkar Kapal', 0),
(55, 88, 'Patung Moai (Kepala Paskah)', 0),
(56, 88, 'Batu', 1),
(57, 89, 'Barnacle Boy', 1),
(58, 89, 'Man Ray', 0),
(59, 89, 'Dirty Bubble', 0),
(60, 89, 'Krabby Boy', 0),
(61, 99, 'Krusty Krab', 0),
(62, 99, 'Chum Bucket', 1),
(63, 99, 'Weenie Hut Jr.', 0),
(64, 99, 'Salty Spitoon', 0),
(65, 105, 'Di sebelah kanan rumah Patrick', 0),
(66, 105, 'Di antara rumah SpongeBob dan Patrick', 1),
(67, 105, 'Di atas pohon di Treedome', 0),
(68, 105, 'Di belakang Krusty Krab', 0),
(69, 108, 'Biru', 0),
(70, 108, 'Merah', 0),
(71, 108, 'Cokelat', 1),
(72, 108, 'Hijau', 0),
(73, 114, 'Larry the Lobster', 1),
(74, 114, 'Bubble Bass', 0),
(75, 114, 'Kevin C. Cucumber', 0),
(76, 114, 'Squilliam Fancyson', 0),
(77, 120, 'Bikini Beach', 0),
(78, 120, 'Goo Lagoon', 1),
(79, 120, 'Shell Lagoon', 0),
(80, 120, 'Coral Bay', 0);

-- --------------------------------------------------------

--
-- Table structure for table `soal`
--

DROP TABLE IF EXISTS `soal`;
CREATE TABLE `soal` (
  `idsoal` int(11) NOT NULL,
  `nomor` int(11) DEFAULT NULL,
  `pertanyaan` text DEFAULT NULL,
  `halaman_ke` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

--
-- Dumping data for table `soal`
--

INSERT INTO `soal` (`idsoal`, `nomor`, `pertanyaan`, `halaman_ke`) VALUES
(1, 1, 'Siapa nama siput peliharaan SpongeBob?', 1),
(2, 2, 'Di mana SpongeBob SquarePants bekerja?', 1),
(3, 3, 'Siapa musuh bebuyutan Tuan Krabs yang selalu berusaha mencuri resep rahasia Krabby Patty?', 1),
(5, 4, 'Siapa nama sahabat terbaik SpongeBob?', 1),
(8, 5, 'Instrumen musik apa yang sering dimainkan oleh Squidward?', 2),
(11, 6, 'Di mana tempat tinggal Sandy Cheeks di Bikini Bottom?', 2),
(15, 7, 'Siapa pahlawan super idola SpongeBob dan Patrick?', 2),
(23, 8, 'Apa nama kota tempat SpongeBob dan teman-temannya tinggal?', 2),
(34, 9, 'Siapa nama anak perempuan Tuan Krabs yang berwujud paus?', 3),
(42, 10, 'Siapa nama istri komputer pintar milik Plankton?', 3),
(55, 11, 'Hewan apa yang sangat suka ditangkap SpongeBob menggunakan jaring?', 3),
(61, 12, 'Benda apa yang paling disukai dan dicintai oleh Tuan Krabs di dunia ini?', 3),
(77, 13, 'Siapa nama guru sekolah mengemudi kapal milik SpongeBob?', 4),
(88, 14, 'Berbentuk apakah rumah tempat Patrick Star tinggal?', 4),
(89, 15, 'Siapa nama pahlawan super pendamping (sidekick) dari Mermaid Man?', 4),
(99, 16, 'Apa nama restoran milik Plankton yang berseberangan dengan Krusty Krab?', 4),
(105, 17, 'Di mana letak rumah Squidward Tentacles?', 5),
(108, 18, 'Apa warna celana yang selalu dipakai oleh SpongeBob?', 5),
(114, 19, 'Siapa nama lobster berotot yang sering menjaga Pantai Goo Lagoon?', 5),
(120, 20, 'Apa nama pantai tempat warga Bikini Bottom sering berjemur?', 5);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `jawaban`
--
ALTER TABLE `jawaban`
  ADD PRIMARY KEY (`idjawaban`),
  ADD KEY `fk_jawaban_soal_idx` (`idsoal`);

--
-- Indexes for table `soal`
--
ALTER TABLE `soal`
  ADD PRIMARY KEY (`idsoal`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `jawaban`
--
ALTER TABLE `jawaban`
  MODIFY `idjawaban` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=81;

--
-- AUTO_INCREMENT for table `soal`
--
ALTER TABLE `soal`
  MODIFY `idsoal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=121;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `jawaban`
--
ALTER TABLE `jawaban`
  ADD CONSTRAINT `fk_jawaban_soal` FOREIGN KEY (`idsoal`) REFERENCES `soal` (`idsoal`) ON DELETE NO ACTION ON UPDATE NO ACTION;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
