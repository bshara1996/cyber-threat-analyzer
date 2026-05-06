-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 26, 2025 at 01:48 AM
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
-- Database: `cyber_threats`
--
CREATE DATABASE IF NOT EXISTS `cyber_threats` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `cyber_threats`;

-- --------------------------------------------------------

--
-- Table structure for table `attacks`
--

CREATE TABLE `attacks` (
  `id` int(11) NOT NULL,
  `attack_type` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `attacker_ip` varchar(15) NOT NULL,
  `country` varchar(50) NOT NULL,
  `duration_sec` int(11) NOT NULL,
  `data_leaked_mb` int(11) NOT NULL,
  `is_investigated` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attacks`
--

INSERT INTO `attacks` (`id`, `attack_type`, `date`, `attacker_ip`, `country`, `duration_sec`, `data_leaked_mb`, `is_investigated`) VALUES
(1, 'DDoS', '2025-06-08', '192.168.45.22', 'Russia', 9300, 80, 1),
(2, 'Phishing', '2025-06-08', '185.34.76.110', 'Nigeria', 10800, 200, 1),
(3, 'SQL Injection', '2025-06-08', '203.0.113.77', 'China', 10200, 310, 0),
(4, 'Ransomware', '2025-06-08', '45.67.89.12', 'Iran', 12300, 18, 0),
(5, 'Malware', '2025-06-08', '102.54.32.11', 'North Korea', 6000, 500, 0),
(6, 'Brute Force', '2025-06-08', '156.22.44.55', 'Brazil', 15000, 330, 0),
(7, 'MITM', '2025-06-08', '172.16.254.1', 'Germany', 7200, 115, 0),
(8, 'XSS', '2025-06-08', '198.51.100.23', 'USA', 4800, 90, 0),
(9, 'DDoS', '2025-06-07', '203.0.113.77', 'China', 5400, 75, 0),
(10, 'Phishing', '2025-06-07', '192.168.45.22', 'Russia', 3600, 160, 1),
(11, 'Ransomware', '2025-06-07', '45.67.89.12', 'Iran', 7800, 22, 0),
(12, 'Malware', '2025-06-07', '185.34.76.110', 'Nigeria', 11700, 470, 1),
(13, 'Brute Force', '2025-06-07', '172.16.254.1', 'Germany', 10200, 310, 0),
(14, 'MITM', '2025-06-07', '156.22.44.55', 'Brazil', 6000, 120, 0),
(15, 'XSS', '2025-06-07', '198.51.100.23', 'USA', 7200, 85, 0),
(16, 'DDoS', '2025-06-06', '102.54.32.11', 'North Korea', 10800, 65, 0),
(17, 'Phishing', '2025-06-06', '203.0.113.77', 'China', 6600, 195, 0),
(18, 'SQL Injection', '2025-06-06', '192.168.45.22', 'Russia', 5400, 285, 1),
(19, 'Ransomware', '2025-06-06', '185.34.76.110', 'Nigeria', 7500, 20, 1),
(20, 'Malware', '2025-06-06', '45.67.89.12', 'Iran', 3000, 495, 0),
(21, 'Brute Force', '2025-06-06', '172.16.254.1', 'Germany', 16200, 300, 0),
(22, 'MITM', '2025-06-06', '156.22.44.55', 'Brazil', 7800, 130, 0),
(23, 'XSS', '2025-06-06', '198.51.100.23', 'USA', 5400, 92, 0),
(24, 'DDoS', '2025-06-05', '203.0.113.77', 'China', 12000, 70, 0),
(25, 'Phishing', '2025-06-05', '102.54.32.11', 'North Korea', 2700, 180, 0),
(26, 'SQL Injection', '2025-06-05', '185.34.76.110', 'Nigeria', 6000, 270, 1),
(27, 'Ransomware', '2025-06-05', '192.168.45.22', 'Russia', 12600, 19, 1),
(28, 'Malware', '2025-06-05', '198.51.100.23', 'USA', 4200, 465, 0),
(29, 'Brute Force', '2025-06-05', '156.22.44.55', 'Brazil', 15600, 315, 0),
(30, 'MITM', '2025-06-05', '45.67.89.12', 'Iran', 3300, 125, 0),
(31, 'XSS', '2025-06-05', '172.16.254.1', 'Germany', 7800, 87, 0),
(32, 'DDoS', '2025-06-04', '192.168.45.22', 'Russia', 9900, 85, 1),
(33, 'Phishing', '2025-06-04', '203.0.113.77', 'China', 11100, 165, 0),
(34, 'SQL Injection', '2025-06-04', '102.54.32.11', 'North Korea', 4800, 260, 0),
(35, 'Ransomware', '2025-06-04', '185.34.76.110', 'Nigeria', 9300, 25, 1),
(36, 'Malware', '2025-06-04', '45.67.89.12', 'Iran', 2400, 480, 0),
(37, 'Brute Force', '2025-06-04', '172.16.254.1', 'Germany', 14400, 305, 0),
(38, 'MITM', '2025-06-04', '156.22.44.55', 'Brazil', 7200, 135, 0),
(39, 'XSS', '2025-06-04', '198.51.100.23', 'USA', 6000, 89, 0),
(40, 'DDoS', '2025-06-03', '45.67.89.12', 'Iran', 11700, 77, 0),
(41, 'Phishing', '2025-06-03', '192.168.45.22', 'Russia', 7200, 155, 1),
(42, 'SQL Injection', '2025-06-03', '203.0.113.77', 'China', 5400, 275, 0),
(43, 'Ransomware', '2025-06-03', '185.34.76.110', 'Nigeria', 9900, 17, 1),
(44, 'Malware', '2025-06-03', '102.54.32.11', 'North Korea', 3300, 455, 0),
(45, 'Brute Force', '2025-06-03', '198.51.100.23', 'USA', 11400, 325, 0),
(46, 'MITM', '2025-06-03', '172.16.254.1', 'Germany', 8400, 118, 0),
(47, 'XSS', '2025-06-03', '156.22.44.55', 'Brazil', 4200, 95, 0),
(48, 'DDoS', '2025-06-02', '203.0.113.77', 'China', 7800, 68, 0),
(49, 'Phishing', '2025-06-02', '45.67.89.12', 'Iran', 6600, 210, 0),
(50, 'SQL Injection', '2025-06-02', '192.168.45.22', 'Russia', 9000, 280, 1),
(51, 'Ransomware', '2025-06-02', '185.34.76.110', 'Nigeria', 10800, 21, 1),
(52, 'Malware', '2025-06-02', '156.22.44.55', 'Brazil', 5400, 490, 0),
(53, 'Brute Force', '2025-06-02', '172.16.254.1', 'Germany', 15900, 308, 0),
(54, 'MITM', '2025-06-02', '198.51.100.23', 'USA', 2400, 112, 0),
(55, 'XSS', '2025-06-02', '102.54.32.11', 'North Korea', 4200, 81, 0),
(56, 'DDoS', '2025-06-01', '185.34.76.110', 'Nigeria', 7800, 73, 1),
(57, 'Phishing', '2025-06-01', '102.54.32.11', 'North Korea', 1500, 170, 0),
(58, 'SQL Injection', '2025-06-01', '198.51.100.23', 'USA', 6600, 295, 0),
(59, 'Ransomware', '2025-06-01', '203.0.113.77', 'China', 11100, 23, 0),
(60, 'Malware', '2025-06-01', '192.168.45.22', 'Russia', 4500, 440, 1),
(61, 'Brute Force', '2025-06-01', '156.22.44.55', 'Brazil', 14400, 310, 0),
(62, 'MITM', '2025-06-01', '45.67.89.12', 'Iran', 3600, 117, 0),
(63, 'XSS', '2025-06-01', '172.16.254.1', 'Germany', 5400, 84, 0),
(64, 'DDoS', '2025-05-31', '203.0.113.77', 'China', 9600, 95, 0),
(65, 'Phishing', '2025-05-31', '192.168.45.22', 'Russia', 10800, 205, 1),
(66, 'SQL Injection', '2025-05-31', '185.34.76.110', 'Nigeria', 6300, 255, 1),
(67, 'Ransomware', '2025-05-31', '102.54.32.11', 'North Korea', 9000, 26, 0),
(68, 'Malware', '2025-05-31', '172.16.254.1', 'Germany', 3000, 475, 0),
(69, 'Brute Force', '2025-05-31', '45.67.89.12', 'Iran', 15300, 318, 0),
(70, 'MITM', '2025-05-31', '156.22.44.55', 'Brazil', 9000, 140, 0),
(71, 'XSS', '2025-05-31', '198.51.100.23', 'USA', 4200, 98, 0);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attacks`
--
ALTER TABLE `attacks`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attacks`
--
ALTER TABLE `attacks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
