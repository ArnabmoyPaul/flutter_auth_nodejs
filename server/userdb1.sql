-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 21, 2025 at 09:13 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `userdb1`
--

-- --------------------------------------------------------

--
-- Table structure for table `designation`
--

CREATE TABLE `designation` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `designation`
--

INSERT INTO `designation` (`id`, `name`) VALUES
(1, 'MIS Specialist');

-- --------------------------------------------------------

--
-- Table structure for table `flood_shelters`
--

CREATE TABLE `flood_shelters` (
  `id` int(11) NOT NULL,
  `sl_no` int(11) NOT NULL,
  `unique_db_id` varchar(20) NOT NULL,
  `district` varchar(50) NOT NULL,
  `upazila` varchar(50) NOT NULL,
  `union_council` varchar(50) NOT NULL,
  `mouza` varchar(100) NOT NULL,
  `village` varchar(100) NOT NULL,
  `latitude` decimal(10,8) NOT NULL,
  `longitude` decimal(11,8) NOT NULL,
  `education_id` varchar(20) DEFAULT NULL,
  `shelter_name` varchar(255) NOT NULL,
  `distance_closest_shelter_km` decimal(6,2) DEFAULT NULL,
  `current_population` int(11) DEFAULT NULL,
  `projected_population` decimal(12,2) GENERATED ALWAYS AS (`current_population` * pow(1.01,14)) STORED,
  `highest_flood_level_m` decimal(5,2) DEFAULT NULL,
  `pucca_building` int(11) DEFAULT NULL,
  `semi_pucca_building` int(11) DEFAULT NULL,
  `tin_shed_wooden` int(11) DEFAULT NULL,
  `tin_shed_bamboo` int(11) DEFAULT NULL,
  `thatched_house` int(11) DEFAULT NULL,
  `shanty` int(11) DEFAULT NULL,
  `affected_housings` int(11) GENERATED ALWAYS AS (`pucca_building` + `semi_pucca_building` + `tin_shed_wooden` + `tin_shed_bamboo` + `thatched_house` + `shanty`) STORED,
  `land_ownership` varchar(50) DEFAULT NULL,
  `land_quantity` decimal(10,2) DEFAULT NULL,
  `access_road_available` enum('Yes','No') DEFAULT NULL,
  `nearby_river` varchar(100) DEFAULT NULL,
  `river_distance_km` decimal(5,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `flood_shelters`
--

INSERT INTO `flood_shelters` (`id`, `sl_no`, `unique_db_id`, `district`, `upazila`, `union_council`, `mouza`, `village`, `latitude`, `longitude`, `education_id`, `shelter_name`, `distance_closest_shelter_km`, `current_population`, `highest_flood_level_m`, `pucca_building`, `semi_pucca_building`, `tin_shed_wooden`, `tin_shed_bamboo`, `thatched_house`, `shanty`, `land_ownership`, `land_quantity`, `access_road_available`, `nearby_river`, `river_distance_km`, `created_at`) VALUES
(1, 1, 'BOG-001', 'Bogura', 'Gabtali', 'Dakshinpara', 'Uzgram', 'Uzgram', 24.98825300, 89.42881300, '91110030101', 'Uzgram Gps', NULL, 9000, 1.00, 10, 50, 1200, 1400, 200, 100, 'Govt.', 64.76, 'Yes', 'gazaria', 1.50, '2025-09-01 08:39:09'),
(2, 2, 'BOG-002', 'Bogura', 'Gabtali', 'Durgahata', 'Bhandara', 'Bhandara', 24.84414300, 89.51107400, '91110031008', 'Bhandara Ponipara GPS', NULL, 13200, 2.50, 34, 1100, 2000, 200, 0, 0, 'Govt.', 100.00, 'Yes', 'Jamuna Brance river', 1.25, '2025-09-01 08:39:09'),
(3, 3, 'BOG-003', 'Bogura', 'Gabtali', 'Mahishaban', 'Mahishaban', 'Mahishaban', 24.82756900, 89.47360200, '91110030708', 'Poschim Mahishaban GPS', 15.00, 14200, 1.25, 110, 600, 2220, 700, 0, 0, 'Govt.', 49.00, 'Yes', 'Jamuna Brance river', 0.72, '2025-09-01 08:39:09'),
(4, 4, 'BOG-004', 'Bogura', 'Gabtali', 'Mahishaban', 'Ranir Para', 'Par Ranir Para', 24.84858300, 89.49133200, '91110030704', 'Par Ranir Para GPS', NULL, 5400, 0.91, 10, 215, 1450, 10, 0, 0, 'Govt.', 56.00, 'Yes', 'Jamuna Brance river', 3.20, '2025-09-01 08:39:09'),
(5, 5, 'BOG-005', 'Bogura', 'Gabtali', 'Nasipur', 'Itali', 'Bara Itali', 24.76509700, 89.47386600, '99110030902', 'Bara Itali GPS', 5.00, 7000, 2.44, 20, 50, 920, 620, 10, 0, 'Govt.', 35.00, 'Yes', 'Bangali River', 2.00, '2025-09-01 08:39:09'),
(6, 6, 'BOG-006', 'Bogura', 'Gabtali', 'Nasipur', 'Nasipur', 'Harrerdighi', 24.79699900, 89.47894200, '91110030201', 'Horrerdighi GPS', 1.50, 5200, 0.50, 23, 100, 1150, 20, 0, 0, 'Govt.', 46.00, 'Yes', 'Jamuna Brance river', 0.50, '2025-09-01 08:39:09'),
(7, 7, 'BOG-007', 'Bogura', 'Gabtali', 'Nepaltali', 'Dhananjoy', 'Bil Sarolia', 24.89731700, 89.49102800, '91110031101', 'Bil Sorolia GPS', 4.00, 5300, 1.00, 55, 300, 71100, 400, 0, 0, 'Govt.', 44.39, 'Yes', 'Jamuna Brance river', 1.80, '2025-09-01 08:39:09'),
(8, 8, 'BOG-008', 'Bogura', 'Gabtali', 'Nepaltali', 'Dhananjoy', 'Dhananjoy', 24.89218200, 89.49675400, '91110031107', 'Dhananjoy GPS', 15.00, 3000, 1.00, 15, 25, 600, 250, 0, 0, 'Govt.', 86.00, 'Yes', 'Jamuna Brance river', 2.20, '2025-09-01 08:39:09'),
(9, 9, 'BOG-009', 'Bogura', 'Gabtali', 'Nepaltali', 'Dhananjoy', 'Uttar Kaludanga', 24.88880200, 89.51354500, '99110030502', 'Uttar Kaludanga GPS', NULL, 8500, 1.00, 180, 650, 1450, 225, 0, 0, 'Govt.', 33.00, 'Yes', 'Jamuna Brance river', 1.90, '2025-09-01 08:39:09'),
(10, 10, 'BOG-010', 'Bogura', 'Gabtali', 'Ramshanpur', 'Hosenpur', 'Hosenpur', 24.92853900, 89.44575700, '91110030504', '26 No. Hosenpur Gps', NULL, 8500, 0.90, 10, 50, 1000, 1200, 100, 100, 'Govt.', 43.00, 'Yes', 'Khal', 0.22, '2025-09-01 08:39:09'),
(11, 11, 'BOG-011', 'Bogura', 'Gabtali', 'Sonarai', 'Jamirbaria', 'Jamirbaria', 24.97101900, 89.44574800, '99110030208', 'Jamirbaria Burital GPS', NULL, 7800, 3.28, 10, 40, 800, 1200, 100, 100, 'Govt.', 34.50, 'Yes', 'Gojaria khan', 0.30, '2025-09-01 08:39:09'),
(12, 12, 'BOG-012', 'Bogura', 'Gabtali', 'Sukhan Pukur', 'Nij Kakra', 'Kajlapara', 24.91365000, 89.49921100, '91110031114', '53 No. Kajlapara GPS', NULL, 7000, 0.70, 2, 30, 900, 1300, 200, 200, 'Govt.', 33.01, 'Yes', 'Bagali River', 4.00, '2025-09-01 08:39:09'),
(13, 13, 'BOG-013', 'Bogura', 'Sariakandi', 'Fulbari', 'Domkandi', 'Char Domkandi', 24.82861100, 89.56305600, '91110100508', 'Char Domkandi Gps', NULL, 6500, 0.90, 5, 70, 600, 800, 200, 100, 'Govt.', 45.05, 'Yes', 'bangali river', 0.20, '2025-09-01 08:39:09'),
(14, 14, 'BOG-014', 'Bogura', 'Sariakandi', 'Fulbari', 'Domkandi', 'Domkandi', 24.83686400, 89.56509800, '91110100507', 'Domkandi Gps', NULL, 8000, 1.00, 5, 50, 700, 1000, 200, 100, 'Govt.', 77.82, 'Yes', 'Bangali branch river', 0.50, '2025-09-01 08:39:09'),
(15, 15, 'BOG-015', 'Bogura', 'Sariakandi', 'Fulbari', 'Fulbari', 'Ramnagar', 24.88755200, 89.55458200, '91110100501', 'Ramnagar GPS', NULL, 7000, 1.00, 20, 200, 800, 2500, 100, 50, 'Govt.', 46.81, 'Yes', 'bangali', 1.00, '2025-09-01 08:39:09'),
(16, 16, 'BOG-016', 'Bogura', 'Sariakandi', 'Fulbari', 'Ramchandapur', 'Harina', 24.87113300, 89.52907700, '91110100503', 'Harina Gps', NULL, 6500, 1.00, 10, 50, 800, 900, 100, 80, 'Govt.', 58.31, 'Yes', 'jamuna', 2.50, '2025-09-01 08:39:09'),
(17, 17, 'BOG-017', 'Bogura', 'Sariakandi', 'Kutubpur', 'Kutubpur', 'Kajla', 24.82072600, 89.57035400, '91110100610', 'Kajla New Gps', NULL, 8500, 1.20, 5, 70, 800, 1200, 100, 100, 'Govt.', 47.30, 'Yes', 'jamuna', 1.90, '2025-09-01 08:39:09'),
(18, 18, 'BOG-018', 'Bogura', 'Sariakandi', 'Kutubpur', 'Kutubpur', 'Solartair', 24.81231400, 89.57554900, '91110100605', 'Solartair Gps', NULL, 8000, 1.00, 2, 50, 900, 1200, 0, 0, 'Govt.', 119.00, 'Yes', 'bangali river', 1.50, '2025-09-01 08:39:09'),
(19, 19, 'BOG-019', 'Bogura', 'Sariakandi', 'Narchi', 'Banchgari', 'Banchgari', 24.91543200, 89.53151900, '91110100402', 'Banchgari Gps', NULL, 7500, 1.00, 5, 15, 600, 1000, 200, 100, 'Govt.', 48.00, 'Yes', 'jamuna', 1.04, '2025-09-01 08:39:09'),
(20, 20, 'BOG-020', 'Bogura', 'Sariakandi', 'Narchi', 'Narchi', 'Narchi', 24.90998400, 89.54189700, '91110100405', 'Narchi Gps', NULL, 6800, 0.90, 3, 10, 700, 800, 100, 200, 'Govt.', 53.00, 'Yes', 'bangali', 1.00, '2025-09-01 08:39:09'),
(21, 21, 'BOG-021', 'Bogura', 'Sariakandi', 'Sariakandi', 'Dakshin Dighalkandi', 'Dighalkandi', 24.87522800, 89.57225500, '91110100705', 'Dighalkandi Gps', NULL, 7500, 0.90, 10, 50, 500, 1000, 200, 100, 'Govt.', 65.00, 'Yes', 'jamuna', 2.00, '2025-09-01 08:39:09'),
(22, 22, 'FAR-001', 'Faridpur', 'Alfadanga', 'Bana', 'Belbana', 'Belbana', 23.31357000, 89.63649300, '91314070505', 'Belbayna GPS', NULL, 12000, 0.46, 65, 150, 1600, 600, 200, 20, 'Govt.', 40.00, 'Yes', 'Madhumati River', 1.50, '2025-09-01 08:39:09'),
(23, 23, 'FAR-002', 'Faridpur', 'Alfadanga', 'Buraich', 'Phalia', 'Phalia', 23.31872700, 89.70359600, '91314070108', 'Mirganj GPS', NULL, 3500, 0.91, 95, 200, 525, 100, 50, 50, 'Govt.', 65.00, 'Yes', 'Barasia', 0.20, '2025-09-01 08:39:09'),
(24, 24, 'FAR-003', 'Faridpur', 'Alfadanga', 'Buraich', 'Sialdi', 'Sialdi', 23.32382000, 89.67129100, '91314070103', 'Sialdi GPS', NULL, 3000, 0.91, 30, 100, 300, 200, 0, 0, 'Govt.', 47.00, 'Yes', 'Madhumati River', 1.90, '2025-09-01 08:39:09'),
(25, 25, 'FAR-004', 'Faridpur', 'Alfadanga', 'Gopalpur', 'Bajra', 'Bajra', 23.26343300, 89.66665800, '91314070207', 'Bajra GPS', NULL, 15000, 0.30, 100, 150, 1500, 2000, 0, 0, 'Govt.', 42.00, 'Yes', 'Madhumati River', 1.00, '2025-09-01 08:39:09'),
(26, 26, 'FAR-005', 'Faridpur', 'Alfadanga', 'Gopalpur', 'Kuchiagram', 'Char Katlashur', 23.29026500, 89.66453800, '91314071583', 'Char Katlashur GPS', NULL, 8000, 0.76, 25, 100, 1000, 1300, 0, 50, 'Govt.', 34.00, 'Yes', 'Madhumati River', 1.00, '2025-09-01 08:39:09'),
(27, 27, 'FAR-006', 'Faridpur', 'Alfadanga', 'Panchuria', 'Dakshin Char Narayandia', 'Char Narayandia', 23.35055600, 89.62166700, '91314070602', 'Char Narayandia GPS', NULL, 5000, 0.46, 10, 30, 900, 250, 20, 0, 'Govt.', 33.00, 'Yes', 'Madhumati River', 1.00, '2025-09-01 08:39:09'),
(28, 28, 'FAR-007', 'Faridpur', 'Alfadanga', 'Tagarbanda', 'Parsiarbar', 'Char Danga', 23.25386700, 89.64598800, '91314070404', 'Char Danga GPS', NULL, 5000, 0.61, 10, 100, 700, 800, 0, 0, 'Govt.', 79.50, 'Yes', 'Madhumati River', 1.10, '2025-09-01 08:39:09'),
(29, 29, 'FAR-008', 'Faridpur', 'Bhanga', 'Algi', 'Algi', 'Algi', 23.35654200, 89.92966900, '91314041104', '15 No. Algi GPS', NULL, 6000, 0.61, 5, 50, 700, 900, 0, 0, 'Govt.', 56.00, 'Yes', 'Kumar River', 2.00, '2025-09-01 08:39:09'),
(30, 30, 'FAR-009', 'Faridpur', 'Bhanga', 'Azimnagar', 'Brahmmonpara', 'Brammonpara', 23.36070300, 90.07660000, '91314040203', '34 No. Brahmanpara GPS', NULL, 10000, 0.30, 40, 200, 1500, 1000, 50, 0, 'Govt.', 63.00, 'Yes', 'Padma River', 4.10, '2025-09-01 08:39:09'),
(31, 31, 'FAR-010', 'Faridpur', 'Bhanga', 'Azimnagar', 'Tarail', 'Tarail', 23.36572100, 90.06269200, '91314040201', 'Isshwardi GPS', NULL, 12000, 0.46, 100, 500, 2500, 1000, 0, 0, 'Govt.', 41.00, 'Yes', 'Padma River', 5.40, '2025-09-01 08:39:09'),
(32, 32, 'FAR-011', 'Faridpur', 'Bhanga', 'Gharua', 'Hazarakanda', 'Hazarakanda', 23.30888900, 90.01444400, '91314041401', '26 No. Hazarakanda GPS', NULL, 6000, 0.46, 50, 400, 425, 1000, 0, 0, 'Govt.', 38.00, 'Yes', 'Shitalakshya River', 1.50, '2025-09-01 08:39:09'),
(33, 33, 'FAR-012', 'Faridpur', 'Bhanga', 'Kalamridha', 'Roynagar', 'Miapara', 23.34939900, 90.06525000, '91314040902', '40 No. Miapara GPS', NULL, 10000, 0.46, 40, 300, 1600, 700, 60, 0, 'Govt.', 41.00, 'Yes', 'Padma River', 5.40, '2025-09-01 08:39:09'),
(34, 34, 'FAR-013', 'Faridpur', 'Bhanga', 'Manikdaha', 'Rajapur', 'Rajapur', 23.46250500, 89.99503600, '91314040606', 'Manikdaha GPS', NULL, 8000, 0.61, 250, 200, 500, 1000, 300, 600, 'Govt.', 60.00, 'Yes', 'katakhali local khal', 0.75, '2025-09-01 08:39:09'),
(35, 35, 'FAR-014', 'Faridpur', 'Bhanga', 'Nasirabad', 'Sikdarkanda', 'Sikdarkanda', 23.43987000, 90.06967200, '91314040404', '56 No. Sikder Kanda GPS', NULL, 11000, 0.30, 150, 300, 1500, 100, 0, 0, 'Govt.', 94.35, 'Yes', 'Khal', 2.00, '2025-09-01 08:39:09'),
(36, 36, 'FAR-015', 'Faridpur', 'Bhanga', 'Nurullaganj', 'Gangadhardi', 'Gangadhardi', 23.43277800, 90.00277800, '91314040702', '65 No. Mk Gangadhardi GPS', NULL, 10000, 0.30, 7, 200, 1500, 1000, 0, 0, 'Govt.', 33.00, 'Yes', 'Khal', 0.76, '2025-09-01 08:39:09'),
(37, 37, 'FAR-016', 'Faridpur', 'Boalmari', 'Gunbaha', 'Chandani', 'Chandani', 23.38784000, 89.64018300, '91314031104', '60 No. Nader Chand GPS', NULL, 6000, 0.30, 50, 100, 700, 800, 0, 0, 'Govt.', 75.00, 'Yes', 'Madhumati River', 2.40, '2025-09-01 08:39:09'),
(38, 38, 'FAR-017', 'Faridpur', 'Boalmari', 'Gunbaha', 'Chandani', 'Reninagor', 23.39787400, 89.65128800, '91314031584', '101 No. Alhaz Mozibar Rahman Amin Reni Nagor GPS', NULL, 13000, 0.30, 20, 50, 1400, 1200, 180, 100, 'Govt.', 34.00, 'Yes', 'Barashiya river', 2.00, '2025-09-01 08:39:09'),
(39, 39, 'FAR-018', 'Faridpur', 'Boalmari', 'Moyna', 'Kandakul', 'Isakhali', 23.42944400, 89.65055600, '91314030404', '56 No. Kandakul GPS', NULL, 5000, 0.30, 5, 50, 700, 800, 0, 0, 'Govt.', 44.00, 'Yes', 'Kumar river', 2.70, '2025-09-01 08:39:09'),
(40, 40, 'FAR-019', 'Faridpur', 'Boalmari', 'Satair', 'Kadirdi', 'Kadirdi', 23.49745900, 89.68660500, '99314030206', '93 No. Paschim Kadirdi GPS', NULL, 9000, 0.46, 50, 150, 1400, 200, 50, 0, 'Govt.', 33.00, 'Yes', 'Khal', 0.98, '2025-09-01 08:39:09'),
(41, 41, 'FAR-020', 'Faridpur', 'Boalmari', 'Shekhar', 'Shekhar', 'Dighirpar', 23.33773800, 89.70111100, '99314030808', '72 No. Digirpar GPS', NULL, 10000, 0.61, 30, 50, 1000, 1500, 0, 0, 'Govt.', 33.00, 'Yes', 'Baramiya river', 1.20, '2025-09-01 08:39:09'),
(42, 42, 'FAR-021', 'Faridpur', 'Char Bhadrasan', 'Char Bhadrasan', 'Char Bhadrasan', 'Abdul Karim Mirdha Dangi', 23.56526200, 89.97534400, '99314020602', '51 No. Karim Mridhar Dangi GPS', NULL, 4000, 0.61, 100, 200, 1200, 700, 0, 0, 'Govt.', 34.00, 'Yes', 'Bhubaneswar River', 0.38, '2025-09-01 08:39:09'),
(43, 43, 'FAR-022', 'Faridpur', 'Char Bhadrasan', 'Char Bhadrasan', 'Char Bhadrasan', 'Purbo Bs Dangi', 23.55548500, 90.00660100, '99314010503', 'Purba B.S Dangi GPS', NULL, 5000, 0.30, 50, 200, 700, 200, 0, 0, 'Govt.', 33.00, 'Yes', 'Bhubaneswar River', 0.20, '2025-09-01 08:39:09'),
(44, 44, 'FAR-023', 'Faridpur', 'Char Bhadrasan', 'Char Harirampur', 'Harirampur', 'Bishi Matubbar Dangi', 23.57728400, 89.94920400, '99314010402', 'Bishai Matubbarer Dangi GPS', NULL, 4000, 0.61, 5, 25, 700, 200, 0, 200, 'Govt.', 33.00, 'Yes', 'Padma River', 1.00, '2025-09-01 08:39:09'),
(45, 45, 'FAR-025', 'Faridpur', 'Faridpur Sadar', 'Aliabad', 'Aliabad', 'Aliabad', 23.56305600, 89.89916700, '91314010404', '23 No. Aliabad GPS', NULL, 4000, 1.50, 0, 0, 0, 800, 150, 0, 'Govt.', 33.00, 'Yes', 'Padma River', 3.00, '2025-09-01 08:39:09'),
(46, 46, 'FAR-024', 'Faridpur', 'Char Bhadrasan', 'Gazirtek', 'Char Sultanpur', 'Dakshin Char Sultanpur', 23.55270900, 89.94209200, '91314060101', 'Dokkhin Char Sultanpur GPS', NULL, 15000, 0.61, 5, 300, 500, 3000, 0, 0, 'Govt.', 39.00, 'Yes', 'Gazirtek khal', 1.40, '2025-09-01 08:39:09'),
(47, 47, 'FAR-026', 'Faridpur', 'Faridpur Sadar', 'Char Madhabdia', 'Baludhum', 'Usmanmirer Dandi', 23.65184000, 89.82940800, '99314010442', '143 No. Baghertila GPS', 3.00, 6000, 0.30, 20, 45, 1100, 25, 20, 30, 'Govt.', 34.00, 'Yes', 'Padma River', 2.30, '2025-09-01 08:39:09'),
(48, 48, 'FAR-027', 'Faridpur', 'Madhukhali', 'ARPARA', 'Kaliakanda Ujandia', 'Purbo Arpara', 23.53291000, 89.56312500, '91314050307', 'Purba Arpara GPS', NULL, 10000, 0.91, 50, 100, 1200, 1500, 0, 0, 'Govt.', 55.00, 'Yes', 'Madhumati River', 2.50, '2025-09-01 08:39:09'),
(49, 49, 'FAR-028', 'Faridpur', 'Madhukhali', 'Bagat', 'Raizadapur', 'Kashinathpur', 23.50723900, 89.57919800, '99314080904', 'Kashinathpur Gps', NULL, 10000, 0.61, 60, 150, 1200, 1500, 0, 60, 'Govt.', 43.47, 'Yes', 'Madhumati River', 1.00, '2025-09-01 08:39:09'),
(50, 50, 'FAR-029', 'Faridpur', 'Madhukhali', 'KOROKDI', 'Korakdi', 'Pach Korakdi', 23.55563100, 89.57597300, '91314050201', 'Panch Korakdi GPS', NULL, 3000, 1.22, 0, 100, 200, 1000, 0, 0, 'Govt.', 47.00, 'Yes', 'Vatia khal', 0.79, '2025-09-01 08:39:09'),
(51, 51, 'FAR-030', 'Faridpur', 'Madhukhali', 'Megchami', 'Teghar Para', 'Bamundi', 23.57564200, 89.58114700, '91314050202', 'Bamundi Kalagachi GPS', NULL, 5000, 0.61, 40, 60, 900, 250, 60, 0, 'Govt.', 53.00, 'Yes', 'Chandana River', 2.50, '2025-09-01 08:39:09'),
(52, 52, 'FAR-031', 'Faridpur', 'Madhukhali', 'Noapara', 'Kadirpara', 'Kadirpara', 23.49337700, 89.60971200, '99314080203', '77 No. Kadirpara GPS', NULL, 8000, 1.22, 100, 500, 1500, 200, 0, 0, 'Govt.', 33.00, 'Yes', 'Madhumati River', 1.50, '2025-09-01 08:39:09'),
(53, 53, 'FAR-032', 'Faridpur', 'Nagarkanda', 'Char Jasordi', 'Bara Sreebardi', 'Bara Sreebardi', 23.36714100, 89.89348700, '99314030205', 'Char Sreebardi GPS', NULL, 4000, 0.91, 50, 300, 900, 100, 0, 0, 'Govt.', 33.00, 'Yes', 'Khal', 0.34, '2025-09-01 08:39:09'),
(54, 54, 'FAR-033', 'Faridpur', 'Nagarkanda', 'Pura Para', 'Dulali', 'Dulali', 23.36444400, 89.90722200, '91314020104', 'Dulali GPS', NULL, 5000, 0.30, 30, 20, 550, 400, 0, 0, 'Govt.', 33.00, 'Yes', 'Padma River', 2.40, '2025-09-01 08:39:09'),
(55, 55, 'FAR-034', 'Faridpur', 'Nagarkanda', 'Pura Para', 'Patpasar Bagat', 'Bagat', 23.36767600, 89.88512600, '91314020105', '43 No. Bagat GPS', NULL, 4000, 1.52, 10, 280, 500, 350, 50, 150, 'Govt.', 71.00, 'Yes', 'Khal', 0.50, '2025-09-01 08:39:09'),
(56, 56, 'FAR-035', 'Faridpur', 'Sadarpur', 'Bhashanchar', 'Char Chandpur', 'Mokbul Hossen Dangi', 23.54085800, 89.94936100, '99314089010', '82 No. Char Chandpur Kolchuri GPS', NULL, 10000, 0.30, 25, 50, 1500, 1000, 0, 0, 'Govt.', 33.00, 'Yes', 'Padma River', 4.50, '2025-09-01 08:39:09'),
(57, 57, 'FAR-036', 'Faridpur', 'Sadarpur', 'Bhashanchar', 'Char Durgapur', 'Gafur matubbarer Dangi', 23.48343000, 90.00636000, '91314080507', '36 No. Purba Bhashanchar Gps', NULL, 4500, 0.30, 25, 50, 700, 800, 0, 0, 'Govt.', 41.00, 'Yes', 'Bhubaneswar River', 0.81, '2025-09-01 08:39:09'),
(58, 58, 'FAR-037', 'Faridpur', 'Sadarpur', 'Bhashanchar', 'Char Gopalpur', 'Howlader Dangi', 23.49831900, 89.95872900, '99314089011', '83 No. Howlader Dangi GPS', NULL, 15000, 0.30, 0, 100, 200, 100, 0, 0, 'Govt.', 33.00, 'Yes', 'Bhabenshar', 0.73, '2025-09-01 08:39:09'),
(59, 59, 'FAR-038', 'Faridpur', 'Sadarpur', 'Char Bishnupur', '', 'Ali Hosen er Dangi', 23.51008700, 89.98384600, '91314080101', '45 No. Char Bishnupur Gps', NULL, 6000, 0.46, 15, 150, 900, 250, 50, 0, 'Govt.', 39.00, 'Yes', 'Ali hosen jahngir kh al', 0.20, '2025-09-01 08:39:09'),
(60, 60, 'FAR-039', 'Faridpur', 'Sadarpur', 'Char Bishnupur', 'Char Chandpur', 'Bala Dangi', 23.53172900, 89.97274400, '99314089044', '117 No. Baladangi GPS', 1.50, 4000, 0.61, 50, 150, 800, 250, 60, 0, 'Govt.', 33.00, 'Yes', 'Bhubaneswar River', 2.80, '2025-09-01 08:39:09'),
(61, 61, 'FAR-040', 'Faridpur', 'Sadarpur', 'Char Bishnupur', 'Krishna Mangalerdangi', 'Mangalerdangi', 23.52266500, 90.02559500, '91314080108', 'Mulamertek GPS', NULL, 10000, 0.46, 30, 100, 1500, 600, 250, 70, 'Govt.', 40.90, 'Yes', 'Padma River', 3.70, '2025-09-01 08:39:09'),
(62, 62, 'FAR-041', 'Faridpur', 'Sadarpur', 'Krishnapur', 'Krishnapur', 'Char Krishnapur', 23.51233300, 89.94396400, '91314080603', '27 No. Char Thengamari GPS', NULL, 7000, 0.46, 300, 300, 1700, 200, 50, 50, 'Govt.', 39.00, 'Yes', 'Bhubaneswar River', 0.83, '2025-09-01 08:39:09'),
(63, 63, 'FAR-042', 'Faridpur', 'Sadarpur', 'Sadarpur', 'Sat Rashi', 'Sat Rashi', 23.44937000, 90.02754700, '99314089003', '75 No. Bisshyo Zaker Manjil GPS', NULL, 5000, 0.61, 10, 100, 800, 140, 30, 0, 'Govt.', 52.00, 'Yes', 'Khal', 1.00, '2025-09-01 08:39:09'),
(64, 64, 'FAR-043', 'Faridpur', 'Sadarpur', 'Sadarpur', 'Shyampur', 'Shyampur', 23.46583300, 90.01861100, '99314089019', '92 No.Shyampur GPS', NULL, 5000, 0.61, 20, 30, 200, 800, 0, 300, 'Govt.', 70.00, 'Yes', 'Padma River', 5.50, '2025-09-01 08:39:09'),
(65, 65, 'FAR-044', 'Faridpur', 'Saltha', 'Bhawal', 'Daraja Purura', 'Purura Sadhurpara', 23.43041600, 89.80751000, '99314021001', 'Purura Sdhur Para GPS', NULL, 4000, 0.61, 5, 100, 700, 250, 0, 0, 'Govt.', 45.00, 'Yes', 'Bhawal Khal', 2.00, '2025-09-01 08:39:09'),
(66, 66, 'FAR-045', 'Faridpur', 'Saltha', 'Majhardia', 'Majhardia', 'Majherdia', 23.41770600, 89.84412900, '91314021701', 'Majherdia Gps', NULL, 7000, 0.61, 10, 200, 800, 600, 0, 250, 'Govt.', 40.00, 'Yes', 'Khal', 0.54, '2025-09-01 08:39:09'),
(67, 67, 'FAR-046', 'Faridpur', 'Saltha', 'Ramkantapur', 'Khalishadubi', 'Nidhi Patti', 23.44011600, 89.76894800, '91314021204', 'Nidhi Patti GPS', NULL, 9000, 0.76, 5, 25, 1000, 1500, 0, 0, 'Govt.', 47.00, 'Yes', 'Matiya Deho small River', 0.68, '2025-09-01 08:39:09'),
(68, 68, 'GAI-001', 'Gaibandha', 'Fulchhari', 'Kanchi Para', 'Dhanar Para', 'Dhanar Para', 25.31694400, 89.58305600, '99108040103', 'Dhanar Para GPS', NULL, 10150, 1.00, 105, 305, 770, 50, 70, 0, 'Govt.', 46.12, 'Yes', 'Jamuna River', 2.70, '2025-09-01 08:39:09'),
(69, 69, 'GAI-002', 'Gaibandha', 'Fulchhari', 'Kanchi Para', 'Madaner Para', 'Madaner Para', 25.32583300, 89.58666700, '91108040113', 'Madaner Para GPS', NULL, 5500, 1.00, 25, 370, 900, 170, 10, 0, 'Govt.', 88.19, 'Yes', 'Jamuna River', 2.00, '2025-09-01 08:39:09'),
(70, 70, 'GAI-003', 'Gaibandha', 'Fulchhari', 'Udakhali', 'Chhalua', 'Purba Chhalua', 25.26527900, 89.58867200, '91108040206', 'Kathur GPS', NULL, 8200, 1.22, 25, 485, 370, 205, 5, 10, 'Govt.', 39.54, 'Yes', 'Jamuna River', 2.30, '2025-09-01 08:39:09'),
(71, 71, 'GAI-004', 'Gaibandha', 'Fulchhari', 'Udakhali', 'Kathur', 'Dakshin Kathur', 25.26586500, 89.59900400, '99108040307', 'Dakshin Kathur GPS', NULL, 5500, 1.00, 7, 390, 340, 255, 25, 10, 'Govt.', 40.20, 'Yes', 'Jamuna River', 1.30, '2025-09-01 08:39:09'),
(72, 72, 'GAI-005', 'Gaibandha', 'Gobindaganj', 'Horirampur', 'Ramchandapur', 'Ramchandapur', 25.19415300, 89.49007100, '91108020901', 'Ramchandapur Gps', NULL, 10000, 1.00, 30, 200, 900, 1500, 70, 80, 'Govt.', 43.04, 'Yes', 'alay river', 1.02, '2025-09-01 08:39:09'),
(73, 73, 'GAI-006', 'Gaibandha', 'Gobindaganj', 'Katabari', 'Fulhar', 'Fulhar', 25.22169000, 89.31021900, '91108020202', 'Fulhar Gps', NULL, 15000, 1.22, 5, 100, 1500, 2000, 500, 300, 'Govt.', 57.37, 'Yes', 'korotoa', 1.50, '2025-09-01 08:39:09'),
(74, 74, 'GAI-007', 'Gaibandha', 'Gobindaganj', 'Mohimaganj', 'khordogopalpur', 'Gopalpur', 25.10792200, 89.46969600, '91108021603', 'Gopalpur-02 Gps', NULL, 13000, 0.91, 70, 150, 1700, 1800, 200, 100, 'Govt.', 45.54, 'Yes', 'bangali River', 1.50, '2025-09-01 08:39:09'),
(75, 75, 'GAI-008', 'Gaibandha', 'Gobindaganj', 'Rakhal Buruz', 'Chhotoari Rampur', 'Chhotoari Rampur', 25.15745900, 89.43941000, '91108021008', 'Avi Rampur GPS', NULL, 8000, 1.00, 7, 150, 700, 1500, 200, 100, 'Govt.', 53.48, 'Yes', 'Khal', 0.50, '2025-09-01 08:39:09'),
(76, 76, 'GAI-009', 'Gaibandha', 'Gobindaganj', 'Rakhal Buruz', 'Rakhal Buruz', 'Rakhal Buruz', 25.15879400, 89.46138900, '91108021009', 'Rakhal Buruz 1 No. Gps', NULL, 9000, 1.00, 40, 350, 1500, 2000, 150, 120, 'Govt.', 54.73, 'Yes', 'bangali branch river', 0.60, '2025-09-01 08:39:09'),
(77, 77, 'GAI-010', 'Gaibandha', 'Gobindaganj', 'Shakhahar', 'Banihali', 'Banihali', 25.16627900, 89.27393000, '91108020310', 'Banihali Gps', NULL, 10000, 1.00, 2, 50, 400, 1000, 1000, 500, 'Govt.', 42.87, 'Yes', 'kortoya', 1.00, '2025-09-01 08:39:09'),
(78, 78, 'GAI-011', 'Gaibandha', 'Gobindaganj', 'Shalmara', 'Pocharia', 'Pocharia', 25.09291900, 89.46366800, '91108021701', 'Pocharia Gps', NULL, 9000, 1.00, 15, 100, 1500, 1700, 200, 100, 'Govt.', 56.00, 'Yes', 'banggali', 6.00, '2025-09-01 08:39:09'),
(79, 79, 'GAI-012', 'Gaibandha', 'Gobindaganj', 'Shibpur', 'Rudra Nagar', 'Rudra Nagar', 25.13770600, 89.41989500, '99108021503', 'Rudra Nagar GPS', NULL, 10000, 1.00, 5, 30, 2000, 2500, 100, 150, 'Govt.', 34.53, 'Yes', 'kotokhali river', 8.00, '2025-09-01 08:39:09'),
(80, 80, 'GAI-013', 'Gaibandha', 'Gobindaganj', 'Shibpur', 'Khiribari', 'Khiribari', 25.11043200, 89.44005000, '99108021502', 'Khiribari GPS', NULL, 8000, 1.00, 50, 450, 1500, 2000, 100, 120, 'Govt.', 43.93, 'Yes', 'bangali', 5.00, '2025-09-01 08:39:09'),
(81, 81, 'GAI-014', 'Gaibandha', 'Gobindaganj', 'Taluk Kanupur', 'Taluk Kanupur', 'Taluk Kanupur', 25.20462000, 89.40297200, '91108020701', 'Taluk Kanupur Model Gps', NULL, 7000, 1.00, 20, 500, 1500, 2000, 100, 150, 'Govt.', 43.00, 'Yes', 'bangali', 1.86, '2025-09-01 08:39:09'),
(82, 82, 'GAI-015', 'Gaibandha', 'Sadullapur', 'Damodarpur', 'Bhangamor', 'Uttar Bhangamor', 25.46501100, 89.44274900, '91108050306', 'Bhangamor GPS', NULL, 3300, 0.61, 10, 35, 220, 170, 50, 15, 'Govt.', 77.58, 'Yes', 'Khal', 0.20, '2025-09-01 08:39:09'),
(83, 83, 'GAI-016', 'Gaibandha', 'Sadullapur', 'Damodarpur', 'Damodarpur', 'Uttar Damodarpur', 25.45627200, 89.47241300, '91108050304', 'Uttar Damodarpur Gps', NULL, 10000, 0.61, 3, 150, 1000, 22000, 100, 100, 'Govt.', 36.00, 'Yes', '', 1.50, '2025-09-01 08:39:09'),
(84, 84, 'GAI-017', 'Gaibandha', 'Sadullapur', 'Naldanga', 'Khamar Dasalia', 'Khamar Dasalia', 25.48195200, 89.49398800, '91108050204', 'Khamar Dasalia GPS', NULL, 9000, 0.61, 10, 500, 1000, 1500, 100, 100, 'Govt.', 78.48, 'Yes', 'vakadari canel', 1.50, '2025-09-01 08:39:09'),
(85, 85, 'GAI-018', 'Gaibandha', 'Sadullapur', 'Naldanga', 'Manduar', 'Manduar', 25.46627800, 89.47055400, '91108050203', 'Manduar Para GPS', NULL, 20000, 0.61, 0, 200, 2000, 3500, 100, 150, 'Govt.', 55.92, 'Yes', 'ghagot river', 1.50, '2025-09-01 08:39:09'),
(86, 86, 'GAI-019', 'Gaibandha', 'Sadullapur', 'Naldanga', 'Sreerampur', 'Purba Sreerampur', 25.48522600, 89.45040600, '91108050205', 'Purba Sreerampur GPS', NULL, 8000, 0.91, 10, 100, 800, 900, 100, 200, 'Govt.', 78.00, 'Yes', 'ghagot river', 2.00, '2025-09-01 08:39:09'),
(87, 87, 'GAI-020', 'Gaibandha', 'Sadullapur', 'Rasulpur', 'Bara Daudpur', 'Uttar Bara Daudpur', 25.44234200, 89.40480400, '91108050109', 'Uttar Bara Daudpur GPS', NULL, 14000, 0.91, 10, 600, 2000, 1500, 100, 200, 'Govt.', 50.00, 'Yes', 'bhatir chhara', 3.00, '2025-09-01 08:39:09'),
(88, 88, 'GAI-021', 'Gaibandha', 'Saghata', 'Ghuridaha', 'Ghuridha', 'Ghuridha', 25.10770300, 89.57025600, '99108060604', 'Ghuridha Gps', NULL, 13000, 0.91, 50, 300, 1500, 2000, 200, 200, 'Govt.', 39.00, 'Yes', 'khal', 0.50, '2025-09-01 08:39:09'),
(89, 89, 'GAI-022', 'Gaibandha', 'Saghata', 'Ghuridaha', 'Matharpara', 'Matharpara', 25.11947800, 89.54333400, '91108060602', 'Kamalpur Gps', NULL, 19000, 1.22, 100, 500, 1900, 2200, 300, 200, 'Govt.', 44.98, 'Yes', 'jamuna river', 4.13, '2025-09-01 08:39:09'),
(90, 90, 'GAI-023', 'Gaibandha', 'Saghata', 'Jamurbari', 'Basanterpara', 'Basanterpara', 25.04731600, 89.56226400, '91108060804', 'Basanterpara Gps', NULL, 15000, 0.91, 0, 150, 1900, 2500, 200, 100, 'Govt.', 43.61, 'Yes', 'jamuna river', 2.00, '2025-09-01 08:39:09'),
(91, 91, 'GAI-024', 'Gaibandha', 'Saghata', 'Kochua', 'Osmanerpara', 'Osmanerpara', 25.11570900, 89.51602000, '91108060502', 'Osmanerpara Gps', NULL, 1200, 1.22, 5, 200, 1800, 2000, 100, 50, 'Govt.', 43.27, 'Yes', 'bangali river', 2.00, '2025-09-01 08:39:09'),
(92, 92, 'GAI-025', 'Gaibandha', 'Saghata', 'Kochua', 'Sotitola', 'Sotitola', 25.09704200, 89.51471400, '91108060503', 'Sotitola Gps', NULL, 7000, 0.91, 2, 200, 700, 800, 100, 50, 'Govt.', 33.00, 'Yes', 'bangali river', 1.50, '2025-09-01 08:39:09'),
(93, 93, 'GAI-026', 'Gaibandha', 'Saghata', 'Muktinagar', 'Dhanaruha', 'Dhanaruha', 25.16135500, 89.56853900, '91108060401', 'Dhanaruha Gps', NULL, 10000, 0.61, 0, 300, 1500, 1000, 100, 200, 'Govt.', 47.96, 'Yes', 'ghagot', 3.00, '2025-09-01 08:39:09'),
(94, 94, 'GAI-027', 'Gaibandha', 'Saghata', 'Muktinagar', 'Putimary', 'Putimary', 25.15555600, 89.57611100, '99108060402', 'Putimary Gps', NULL, 18000, 0.91, 5, 200, 1300, 2500, 100, 200, 'Govt.', 36.77, 'Yes', 'char sathalia', 1.40, '2025-09-01 08:39:09'),
(95, 95, 'GAI-028', 'Gaibandha', 'Saghata', 'Muktinagar', 'Shyampur', 'Shyampur', 25.15952400, 89.55160600, '91108060404', 'Shyampur Gps', NULL, 11000, 0.91, 5, 100, 1700, 1800, 200, 200, 'Govt.', 33.57, 'Yes', 'kalpani canel', 1.50, '2025-09-01 08:39:09'),
(96, 96, 'GAI-029', 'Gaibandha', 'Sundarganj', 'Chandipur', 'Chandipur', 'Chandipur', 25.49365500, 89.63155800, '91108070101', 'Chandipur Gps', NULL, 12000, 0.91, 5, 150, 1000, 1800, 200, 200, 'Govt.', 45.17, 'Yes', 'Tista River', 1.67, '2025-09-01 08:39:09'),
(97, 97, 'GAI-030', 'Gaibandha', 'Sundarganj', 'Chandipur', 'Sicha', 'Sicha', 25.47521100, 89.63521700, '91108070102', 'Sicha 1 No. GPS', NULL, 4000, 0.61, 0, 100, 800, 700, 200, 100, 'Govt.', 36.21, 'Yes', 'Tista', 1.07, '2025-09-01 08:39:09'),
(98, 98, 'GAI-031', 'Gaibandha', 'Sundarganj', 'Chandipur', 'Sicha', 'Sicha', 25.32928600, 89.53493600, '91108070103', 'Sicha 2 No.  GPS', NULL, 10000, 0.91, 5, 200, 700, 1500, 200, 100, 'Govt.', 65.00, 'Yes', 'sarai', 1.00, '2025-09-01 08:39:09'),
(99, 99, 'GAI-032', 'Gaibandha', 'Sundarganj', 'Kapashiya', 'Bhati Kapashiya', 'Bhati Kapashiya', 25.45762600, 89.63101900, '91108071404', 'Putimary Gps', NULL, 11000, 0.61, 1, 100, 900, 1500, 200, 100, 'Govt.', 38.49, 'Yes', 'tista', 1.05, '2025-09-01 08:39:09'),
(100, 100, 'GAI-033', 'Gaibandha', 'Sundarganj', 'Sreepur', 'South sreepur', 'South sreepur', 25.42907300, 89.61071300, '91108070201', 'Sreepur Chengmary Gps', NULL, 11000, 0.61, 0, 200, 900, 2100, 200, 100, 'Govt.', 60.00, 'Yes', 'Teesta', 1.84, '2025-09-01 08:39:09'),
(101, 101, 'GOP-001', 'Gopalganj', 'Gopalganj Sadar', 'Baultali', 'Krishnapur', 'Krishnapur', 23.09572000, 89.89901000, '91317031306', '63 No. Krishnapur GPS', 2.50, 3000, 0.50, 3, 5, 150, 700, 10, 15, 'Govt.', 64.00, 'Yes', 'Khal', 1.50, '2025-09-01 08:39:09'),
(102, 102, 'GOP-002', 'Gopalganj', 'Gopalganj Sadar', 'Borasi', 'Borasi', 'Bhennabari', 22.97154500, 89.84187800, '99317032109', '173 No. Purbo Vennabari GPS', 2.00, 4000, 3.00, 30, 90, 800, 100, 5, 10, 'Govt.', 33.00, 'Yes', 'Khal', 1.00, '2025-09-01 08:39:09'),
(103, 103, 'GOP-003', 'Gopalganj', 'Gopalganj Sadar', 'Borasi', 'Tegharia', 'Sanakur', 22.98194600, 89.81995800, '91317031904', '112 No. Sonakur Balika GPS', 5.00, 4000, 1.00, 30, 60, 400, 110, 0, 0, 'Govt.', 33.00, 'Yes', 'Kaliganga River', 1.30, '2025-09-01 08:39:09'),
(104, 104, 'GOP-004', 'Gopalganj', 'Gopalganj Sadar', 'Chandra Dighalia', 'Bhuiya Para', 'Chandra Dighalia', 23.06321400, 89.77589900, '91317030402', '14 No. Chandra Digholia Bhuiya Para GPS', NULL, 10000, 0.50, 40, 80, 500, 200, 0, 0, 'Govt.', 33.00, 'Yes', 'Khal', 1.50, '2025-09-01 08:39:09'),
(105, 105, 'GOP-005', 'Gopalganj', 'Gopalganj Sadar', 'Chandra Dighalia', 'Chandra Dighalia', 'Chandra Dighalia', 23.07218200, 89.76627100, '99317031107', '152 No. Chandra Digholia High School Sanglagno GPS', 3.50, 9000, 1.22, 150, 200, 300, 100, 0, 0, 'Govt.', 33.00, 'Yes', 'Kaliganga River', 2.20, '2025-09-01 08:39:09'),
(106, 106, 'GOP-006', 'Gopalganj', 'Gopalganj Sadar', 'Chandra Dighalia', 'Chandra Dighalia', 'Chandra Dighalia', 23.08640300, 89.76845200, '91317030306', '213 No. Rabeya Ali GPS', 4.00, 4000, 1.22, 50, 150, 250, 100, 0, 0, 'Govt.', 33.00, 'Yes', 'Khal', 0.20, '2025-09-01 08:39:09'),
(107, 107, 'GOP-007', 'Gopalganj', 'Gopalganj Sadar', 'Gobra', 'Ghona Para', 'Ghona Para', 22.94774400, 89.82740400, '91317032003', '115 No. Cb Ghonapara GPS', 2.50, 4500, 1.50, 55, 130, 500, 0, 40, 0, 'Govt.', 65.00, 'Yes', 'Kaliganga River', 1.30, '2025-09-01 08:39:09'),
(108, 108, 'GOP-008', 'Gopalganj', 'Gopalganj Sadar', 'Gopinathpur', 'Bara Gopinathpur', 'Gopinathpur', 23.12700500, 89.76751900, '91317030305', '15 No. Uttar Gopinathpur GPS', 2.50, 3200, 0.50, 50, 130, 450, 100, 8, 10, 'Govt.', 45.00, 'Yes', 'Madhumati River', 3.00, '2025-09-01 08:39:09'),
(109, 109, 'GOP-009', 'Gopalganj', 'Gopalganj Sadar', 'Gopinathpur', 'Bara Gopinathpur', 'Gopinathpur Shorifpara', 23.11180000, 89.76863600, '91317030301', '18 No. Gopinathpur Shorifpara GPS', 4.00, 3000, 1.50, 50, 80, 400, 250, 5, 2, 'Govt.', 33.00, 'Yes', 'Madhumati River', 4.00, '2025-09-01 08:39:09'),
(110, 110, 'GOP-010', 'Gopalganj', 'Gopalganj Sadar', 'Gopinathpur', 'Mary Gopinathpur', 'Charpara', 23.10155900, 89.76953000, '91317031590', 'Gopinathpur Charpara GPS', 5.00, 3500, 1.00, 10, 15, 400, 350, 5, 10, 'Govt.', 45.00, 'Yes', 'Kaliganga River', 2.46, '2025-09-01 08:39:09'),
(111, 111, 'GOP-011', 'Gopalganj', 'Gopalganj Sadar', 'Latifpur', 'Ghoser Char', 'Ghoser Char', 23.01718700, 89.81042100, '91317030803', '39 No. Ghosher Char GPS', 2.00, 5000, 0.61, 100, 250, 400, 300, 0, 0, 'Govt.', 62.00, 'Yes', 'Kaliganga River', 1.00, '2025-09-01 08:39:09'),
(112, 112, 'GOP-012', 'Gopalganj', 'Gopalganj Sadar', 'Majhigati', 'Bhabanipur', 'Bhabanipur', 23.02305600, 89.88388900, '91317031803', '89 No. Bhobanipur GPS', NULL, 4500, 1.00, 50, 150, 250, 200, 20, 30, 'Govt.', 76.00, 'Yes', 'Khal', 1.20, '2025-09-01 08:39:09'),
(113, 113, 'GOP-013', 'Gopalganj', 'Gopalganj Sadar', 'Majhigati', 'Dalina', 'Dalina', 23.03610600, 89.87103000, '91317031801', '90 No. Dalnia GPS', NULL, 10000, 1.00, 7, 65, 400, 300, 0, 0, 'Govt.', 40.00, 'Yes', 'Khal', 0.52, '2025-09-01 08:39:09'),
(114, 114, 'GOP-014', 'Gopalganj', 'Gopalganj Sadar', 'Paikkandi', 'Paikkandi', 'Pukhuriya', 23.02332200, 89.76567800, '91317030506', '22 No. Pukhoria GPS', 4.00, 4500, 1.00, 20, 80, 550, 100, 0, 0, 'Govt.', 39.00, 'Yes', 'Kaliganga River', 1.20, '2025-09-01 08:39:09'),
(115, 115, 'GOP-015', 'Gopalganj', 'Gopalganj Sadar', 'Paikkandi', 'Sonasur', 'Paikkandi', 23.04823800, 89.78721800, '91317030504', '24 No. Sonasur GPS', NULL, 3000, 1.50, 20, 30, 200, 300, 0, 0, 'Govt.', 58.00, 'Yes', 'Kaliganga River', 2.60, '2025-09-01 08:39:09'),
(116, 116, 'GOP-016', 'Gopalganj', 'Gopalganj Sadar', 'Sahapur', 'Bara Domrasur', 'Boeragitol', 23.10970400, 89.94257700, '91317031206', '60 No. Boeragitol GPS', NULL, 15000, 2.50, 5, 2, 800, 300, 100, 200, 'Govt.', 48.00, 'Yes', 'Kaliganga River', 4.02, '2025-09-01 08:39:09'),
(117, 117, 'GOP-017', 'Gopalganj', 'Gopalganj Sadar', 'Sahapur', 'Bara Domrasur', 'Dighirpar', 23.11225400, 89.96350300, '91317031589', '224 No. Jotindra Putul GPS', 5.00, 1500, 0.50, 3, 5, 200, 50, 40, 50, 'Govt.', 34.00, 'Yes', 'Khal', 0.45, '2025-09-01 08:39:09'),
(118, 118, 'GOP-018', 'Gopalganj', 'Gopalganj Sadar', 'Suktail', 'Paikerdanga', 'Paikerdanga', 23.10925700, 89.74358900, '91317030202', '7 No. Paiker Danga GPS', 4.00, 3000, 1.00, 10, 15, 350, 300, 0, 0, 'Govt.', 33.00, 'Yes', 'Madhumati River', 2.60, '2025-09-01 08:39:09'),
(119, 119, 'GOP-019', 'Gopalganj', 'Gopalganj Sadar', 'Suktail', 'Paikerdanga', 'Suchidanga', 23.09769300, 89.75412000, '99317031201', '169 No. Suchidanga GPS', 6.00, 3000, 1.20, 10, 20, 250, 300, 5, 7, 'Govt.', 33.00, 'Yes', 'Kaliganga River', 2.70, '2025-09-01 08:39:09'),
(120, 120, 'GOP-020', 'Gopalganj', 'Kashiani', 'Hatiara', 'Hatiara', 'Hatiara', 23.16829600, 89.88718400, '91317020504', '94 No. Hatiara GPS', 2.00, 8000, 0.91, 20, 50, 20, 1350, 0, 50, 'Govt.', 34.00, 'Yes', 'Kaliganga River', 4.46, '2025-09-01 08:39:09'),
(121, 121, 'GOP-021', 'Gopalganj', 'Kashiani', 'Orakandi', 'Maijkandi', 'Maijkandi', 23.19358100, 89.82676600, '99317010903', '123 No. Maizkandi GPS', NULL, 16000, 1.22, 50, 100, 0, 3000, 0, 100, 'Govt.', 41.00, 'Yes', 'Small River', 2.00, '2025-09-01 08:39:09'),
(122, 122, 'GOP-022', 'Gopalganj', 'Kashiani', 'Orakandi', 'Orakandi', 'Orakandi', 23.18097900, 89.79833600, '99317011201', '120 No. Orakandi Poschimpara GPS', NULL, 15000, 0.61, 20, 100, 20, 3000, 0, 100, 'Govt.', 52.00, 'Yes', 'Khal', 0.40, '2025-09-01 08:39:09'),
(123, 123, 'GOP-023', 'Gopalganj', 'Kashiani', 'Rajpat', 'Natgram', 'Natgram', 23.16034600, 89.84822800, '99317010221', '132 No. Natgram GPS', NULL, 8000, 0.61, 20, 40, 0, 1600, 0, 50, 'Govt.', 33.00, 'Yes', 'Small River', 1.80, '2025-09-01 08:39:09'),
(124, 124, 'GOP-024', 'Gopalganj', 'Kashiani', 'Singa', 'Miajirkandi', 'Singa', 23.14396600, 89.88960500, '91317020806', '105 No. Singa High School Songlogno GPS', 2.50, 8000, 1.20, 15, 30, 500, 300, 100, 50, 'Govt.', 33.00, 'Yes', 'Kaliganga River', 1.56, '2025-09-01 08:39:09'),
(125, 125, 'GOP-025', 'Gopalganj', 'Kotalipara', 'Amtali', 'Sonatia', 'Sonatia', 22.96283800, 90.01352000, '99317020301', '111 No. Sontia GPS', 4.00, 4000, 1.00, 10, 15, 350, 200, 10, 5, 'Govt.', 34.00, 'Yes', 'Khal', 0.51, '2025-09-01 08:39:09'),
(126, 126, 'GOP-026', 'Gopalganj', 'Kotalipara', 'Hiran', 'Mounshipara', 'Madhya Hiron Munsipara', 22.99044300, 89.96046300, '99317020121', '108 No. Moddho Hiron Munshipara GPS', 2.50, 6000, 0.90, 30, 60, 400, 300, 0, 0, 'Govt.', 51.00, 'Yes', 'Khal', 2.10, '2025-09-01 08:39:09'),
(127, 127, 'GOP-027', 'Gopalganj', 'Kotalipara', 'Kalabari', 'Bishnupur', 'Shimulbari', 23.07186700, 90.01980100, '91317011001', '69 No. Shimulbari GPS', NULL, 10000, 0.90, 5, 10, 400, 350, 20, 15, 'Govt.', 60.00, 'Yes', 'Ghagar River', 1.00, '2025-09-01 08:39:09'),
(128, 128, 'GOP-028', 'Gopalganj', 'Kotalipara', 'Kalabari', 'Chak Pukuria', 'Chak Pukuria', 23.09245800, 89.98271500, '91317011004', '72 No. Noluya Chak Pukuria GPS', NULL, 3000, 1.50, 5, 20, 250, 400, 0, 0, 'Govt.', 58.00, 'Yes', 'Khal', 0.20, '2025-09-01 08:39:09'),
(129, 129, 'GOP-029', 'Gopalganj', 'Kotalipara', 'Kalabari', 'Kadambari', 'Kadambari', 23.07671300, 90.00895400, '99317020404', '143 No. Deshi Kodombari Jogodish Chandra GPS', NULL, 3000, 2.00, 4, 10, 300, 250, 4, 6, 'Govt.', 34.00, 'Yes', 'Ghagar River', 0.26, '2025-09-01 08:39:09'),
(130, 130, 'GOP-030', 'Gopalganj', 'Kotalipara', 'Kandi', 'Dhara Basail', 'Dhara Basail', 22.92724100, 89.99826100, '91317010609', '40 No. Dhara Bashail GPS', 5.00, 5000, 0.61, 10, 5, 800, 100, 50, 10, 'Govt.', 51.00, 'Yes', 'Shailda River', 2.80, '2025-09-01 08:39:09'),
(131, 131, 'GOP-031', 'Gopalganj', 'Kotalipara', 'Kandi', 'Kandi', 'Kandi', 22.92665700, 90.02111200, '91317010601', '32 No. Poschim Kandi GPS', NULL, 8000, 1.00, 3, 5, 400, 80, 0, 0, 'Govt.', 37.00, 'Yes', 'Khal', 4.30, '2025-09-01 08:39:09'),
(132, 132, 'GOP-032', 'Gopalganj', 'Kotalipara', 'Kandi', 'Talpukuria', 'Macartara', 22.90287500, 90.00284800, '91317010603', '34 No. Machartara GPS', NULL, 3000, 0.90, 5, 7, 300, 250, 0, 0, 'Govt.', 100.00, 'Yes', 'Khal', 0.27, '2025-09-01 08:39:09'),
(133, 133, 'GOP-033', 'Gopalganj', 'Kotalipara', 'Kandi', 'Tarakandar', 'Tarakandar', 22.94527800, 89.99361100, '91317010602', '33 No. Tarakandor GPS', 4.00, 3500, 1.50, 6, 4, 400, 300, 0, 0, 'Govt.', 45.00, 'Yes', 'Shailda River', 1.20, '2025-09-01 08:39:09'),
(134, 134, 'GOP-034', 'Gopalganj', 'Kotalipara', 'Kushla', 'Charkhali', 'Charkhali', 23.02986000, 89.99217200, '99317020502', '115 No. Dokkhin Chourokhuli GPS', 4.00, 10000, 0.45, 20, 40, 700, 300, 0, 0, 'Govt.', 51.00, 'Yes', 'Ghagar River', 0.50, '2025-09-01 08:39:09'),
(135, 135, 'GOP-035', 'Gopalganj', 'Kotalipara', 'Kushla', 'Jamula', 'Jamula', 23.02853600, 89.98211500, '91317011102', '91 No. Jamila GPS', 2.00, 4000, 0.90, 5, 10, 700, 100, 0, 0, 'Govt.', 88.00, 'Yes', 'Ghagar River', 1.40, '2025-09-01 08:39:09'),
(136, 136, 'GOP-036', 'Gopalganj', 'Kotalipara', 'Pinjuri', 'Bahaltali', 'Bahaltali', 22.94958600, 89.96244000, '91317011206', '83 No. Boholtoli GPS', 5.00, 10000, 2.00, 1, 5, 400, 300, 0, 0, 'Govt.', 69.00, 'Yes', 'Shailda River', 1.40, '2025-09-01 08:39:09'),
(137, 137, 'GOP-037', 'Gopalganj', 'Kotalipara', 'Radhaganj', 'Batbari', 'Batbaria', 23.03088000, 90.05196400, '99317010225', '105 No. Bhutaria GPS', 2.50, 3500, 1.50, 10, 20, 450, 300, 0, 0, 'Govt.', 99.00, 'Yes', 'Khal', 1.30, '2025-09-01 08:39:09'),
(138, 138, 'GOP-038', 'Gopalganj', 'Kotalipara', 'Ramshil', 'Rajapur', 'Rajapur', 22.99300400, 90.08638600, '91317010404', '21 No. Rajapur GPS', NULL, 10000, 0.91, 10, 50, 0, 2000, 0, 120, 'Govt.', 33.00, 'Yes', 'Khal', 0.39, '2025-09-01 08:39:09'),
(139, 139, 'GOP-039', 'Gopalganj', 'Kotalipara', 'Ramshil', 'Ramshil  Musuria', 'Musuria', 23.01472200, 90.10222200, '91317010405', '22 No. Shoulaho Musuria GPS', NULL, 10000, 0.76, 130, 200, 200, 1750, 0, 50, 'Govt.', 33.00, 'Yes', 'Small River', 1.00, '2025-09-01 08:39:09'),
(140, 140, 'GOP-040', 'Gopalganj', 'Kotalipara', 'Suagram', 'Dumaria', 'Dumaria', 22.95431200, 90.00952800, '91317010102', '100 No. Dumaria Sonatia GPS', 15.00, 5000, 1.00, 5, 10, 500, 450, 20, 30, 'Govt.', 35.00, 'Yes', 'Kaliganga River', 2.60, '2025-09-01 08:39:09'),
(141, 141, 'GOP-041', 'Gopalganj', 'Kotalipara', 'Suagram', 'Narayankhana', 'Narayankhana', 22.94598900, 90.05683700, '91317010103', '101 No. Narayon Khana GPS', 1.50, 10000, 0.90, 10, 15, 500, 600, 0, 0, 'Govt.', 37.00, 'Yes', 'Kaliganga River', 1.60, '2025-09-01 08:39:09'),
(142, 142, 'GOP-042', 'Gopalganj', 'Muksudpur', 'Bahugram', 'Bahugram', 'Bahugram', 23.24304100, 89.87286100, '91317050501', '25 No. Bohugram GPS', 3.00, 6000, 1.50, 15, 200, 350, 400, 15, 12, 'Govt.', 33.00, 'Yes', 'Small River', 1.72, '2025-09-01 08:39:09'),
(143, 143, 'GOP-043', 'Gopalganj', 'Muksudpur', 'Bahugram', 'Balnarayan', 'Balnarayan', 23.23442700, 89.84826300, '99317059003', '134 No. Bolnarayon GPS', 2.50, 5000, 0.90, 25, 30, 250, 400, 5, 10, 'Govt.', 33.00, 'Yes', 'Small River', 2.00, '2025-09-01 08:39:09'),
(144, 144, 'GOP-044', 'Gopalganj', 'Muksudpur', 'Bahugram', 'Dublasur', 'Dublasur', 23.24608400, 89.86217000, '91317050502', '26 No. Durbasur GPS', 1.50, 3800, 2.00, 15, 50, 300, 400, 10, 5, 'Govt.', 33.00, 'Yes', 'Small River', 2.75, '2025-09-01 08:39:09'),
(145, 145, 'GOP-045', 'Gopalganj', 'Muksudpur', 'Bahugram', 'Garalgati', 'Tarail', 23.22302800, 89.85156300, '91317050506', '30 No. Tarail GPS', 2.00, 3600, 3.00, 15, 30, 300, 350, 50, 30, 'Govt.', 52.00, 'Yes', 'Small River', 3.00, '2025-09-01 08:39:09'),
(146, 146, 'GOP-046', 'Gopalganj', 'Muksudpur', 'Banshbaria', 'Shimulsur Digharia', 'Digharia', 23.26379300, 89.91738500, '99317059044', '185 No. Digharia Bedbhita GPS', 2.00, 6000, 4.00, 20, 15, 250, 400, 100, 50, 'Govt.', 33.00, 'Yes', 'Small River', 1.00, '2025-09-01 08:39:09'),
(147, 147, 'GOP-047', 'Gopalganj', 'Muksudpur', 'Batikamari', 'Batikamari', 'Batikamari', 23.31496300, 89.95116300, '91317050901', '53 No. Batikamari GPS', 2.00, 3800, 2.00, 50, 150, 400, 350, 20, 10, 'Govt.', 34.00, 'Yes', 'Khal', 0.43, '2025-09-01 08:39:09'),
(148, 148, 'GOP-048', 'Gopalganj', 'Muksudpur', 'Batikamari', 'Kahaldia', 'Kahaldia', 23.33140000, 89.96840000, '91317050904', '56 No. Koholdia GPS', 2.00, 5000, 2.00, 15, 30, 300, 450, 20, 10, 'Govt.', 49.00, 'Yes', 'Khal', 0.50, '2025-09-01 08:39:09'),
(149, 149, 'GOP-049', 'Gopalganj', 'Muksudpur', 'Bhabrasur', 'Baman Barara', 'Bamonpara', 23.27367300, 89.89639900, '91317050704', '44 No. Bamonpara GPS', 2.00, 4500, 2.00, 20, 30, 300, 250, 10, 15, 'Govt.', 37.00, 'Yes', 'Small River', 1.44, '2025-09-01 08:39:09'),
(150, 150, 'GOP-050', 'Gopalganj', 'Muksudpur', 'Bhabrasur', 'Kalia', 'Kalia', 23.29712300, 89.89013900, '99317059034', '174 No. Kolia GPS', 3.00, 6000, 0.90, 7, 150, 700, 550, 20, 15, 'Govt.', 33.00, 'Yes', 'Small River', 2.25, '2025-09-01 08:39:09'),
(151, 151, 'GOP-051', 'Gopalganj', 'Muksudpur', 'Dignagar', 'Phatepatti', 'Phatepatti', 23.32142200, 90.00792100, '91317051503', '103 No. Phatepatti GPS', 3.00, 5000, 0.90, 12, 120, 450, 300, 10, 5, 'Govt.', 120.00, 'Yes', 'Mora River', 0.21, '2025-09-01 08:39:09'),
(152, 152, 'GOP-052', 'Gopalganj', 'Muksudpur', 'Gohala', 'Gohala', 'Purba Nowkhanda', 23.25519100, 89.96324700, '91317051602', '112 No. Purba Nowkhanda GPS', NULL, 7000, 2.00, 12, 450, 200, 150, 15, 10, 'Govt.', 33.00, 'Yes', 'Mora River', 2.44, '2025-09-01 08:39:09'),
(153, 153, 'GOP-053', 'Gopalganj', 'Muksudpur', 'Jalirpar', 'Kaligram', 'Fulkumary', 23.19027800, 89.97277800, '91317050306', '100 No. Fulkumary GPS', NULL, 4400, 3.50, 6, 250, 300, 280, 10, 15, 'Govt.', 84.00, 'Yes', 'Kaliganga River', 1.57, '2025-09-01 08:39:09'),
(154, 154, 'GOP-054', 'Gopalganj', 'Muksudpur', 'Kasalia', 'Bamangati', 'Bamangati', 23.24269000, 89.91072200, '91317051204', '81 No. Bamongati GPS', 3.00, 4500, 2.00, 15, 50, 300, 350, 20, 25, 'Govt.', 74.00, 'Yes', 'Small River', 1.00, '2025-09-01 08:39:09'),
(155, 155, 'GOP-055', 'Gopalganj', 'Muksudpur', 'Kasalia', 'Betgram', 'Betgram', 23.22273200, 89.92385500, '91317051209', '86 No. Uttar Bedgram GPS', 2.00, 4000, 2.50, 30, 230, 300, 100, 10, 5, 'Govt.', 34.00, 'Yes', 'Boshir Khal', 1.56, '2025-09-01 08:39:09'),
(156, 156, 'GOP-056', 'Gopalganj', 'Muksudpur', 'Kasalia', 'Bil Chintapur', 'Nischintapur', 23.23683200, 89.91940900, '91317051207', '84 No. Nischintapur GPS', NULL, 4000, 3.00, 5, 10, 350, 250, 80, 200, 'Govt.', 62.00, 'Yes', 'Small River', 1.98, '2025-09-01 08:39:09'),
(157, 157, 'GOP-057', 'Gopalganj', 'Muksudpur', 'Kasalia', 'Gunahar', 'Gunahar', 23.24906000, 89.94183900, '91317051206', '83 No. Gunahar GPS', NULL, 4000, 2.00, 20, 250, 400, 150, 12, 13, 'Govt.', 56.00, 'Yes', 'Kaliganga River', 4.25, '2025-09-01 08:39:09'),
(158, 158, 'GOP-058', 'Gopalganj', 'Muksudpur', 'Khandarpar', 'Kendua', 'Kendua', 23.27895500, 89.85880100, '99317059032', '172 No. Kendua GPS', NULL, 4500, 0.90, 25, 250, 300, 400, 150, 50, 'Govt.', 33.00, 'Yes', 'khal', 0.35, '2025-09-01 08:39:09'),
(159, 159, 'GOP-059', 'Gopalganj', 'Muksudpur', 'Maharajpur', 'Khalisakandi', 'Narayanpur', 23.33465000, 89.90177400, '91317050802', '49 No. Khalisakandi GPS', 2.00, 7000, 1.22, 15, 350, 400, 250, 10, 15, 'Govt.', 56.00, 'Yes', 'Khal', 0.55, '2025-09-01 08:39:09'),
(160, 160, 'GOP-060', 'Gopalganj', 'Muksudpur', 'Nanikshir', 'Banagram', 'Banagram', 23.22965900, 89.97018700, '91317051403', '92 No. Bonogram GPS', 3.00, 5000, 1.50, 50, 120, 250, 350, 200, 50, 'Govt.', 40.00, 'Yes', 'Kaliganga River', 1.17, '2025-09-01 08:39:09'),
(161, 161, 'GOP-061', 'Gopalganj', 'Muksudpur', 'Raghdi', 'Raghdi', 'Domrakandi', 23.26385800, 90.02406300, '91317051704', '122 No. Domrakandi GPS', 3.00, 3000, 3.50, 30, 50, 200, 350, 10, 20, 'Govt.', 52.00, 'Yes', 'Kumar River', 2.37, '2025-09-01 08:39:09'),
(162, 162, 'GOP-062', 'Gopalganj', 'Muksudpur', 'Ujani', 'Basudebpur', 'Bannyahati', 23.20878000, 89.90995600, '91317051109', '74 No. Bannyahati GPS', 2.50, 4000, 3.00, 10, 10, 300, 350, 10, 15, 'Govt.', 34.00, 'Yes', 'Boshir Khal', 0.35, '2025-09-01 08:39:09'),
(163, 163, 'GOP-063', 'Gopalganj', 'Muksudpur', 'Ujani', 'Patkelbari', 'Patkelbari', 23.20332800, 89.90771700, '99317059021', '161 No. Patkelbari GPS', 2.50, 4500, 2.00, 1, 15, 200, 350, 7, 12, 'Govt.', 33.00, 'Yes', 'Boshir Khal', 0.76, '2025-09-01 08:39:09'),
(164, 164, 'GOP-064', 'Gopalganj', 'Muksudpur', 'Ujani', 'Patkelbari', 'Patkelbari', 23.20073600, 89.91325800, '91317051111', '76 No. Patikelbari GPS', 2.00, 3500, 4.00, 10, 20, 400, 350, 50, 20, 'Govt.', 33.00, 'Yes', 'Boshir Khal', 0.27, '2025-09-01 08:39:09'),
(165, 165, 'GOP-065', 'Gopalganj', 'Tungipara', 'Dumuria', 'Chhota Dumuria', 'Bhairab Nagar', 22.89312400, 89.94014500, '91317040411', '34 No. Bhairab Nagar GPS', 1.50, 4500, 0.61, 15, 35, 150, 450, 150, 60, 'Govt.', 33.00, 'Yes', 'Boshir Khal', 0.45, '2025-09-01 08:39:09'),
(166, 166, 'HAB-001', 'Habiganj', 'Ajmiriganj', 'Badalpur', 'Shanka Mahal', 'Purba Pitura Kandi', 24.59474700, 91.28767800, '91603050203', 'Purba Pituar Kandi GPS', NULL, 4000, 1.00, 1, 100, 200, 50, 20, 0, 'Govt.', 48.00, 'Yes', 'Kalni River', 0.40, '2025-09-01 08:39:09'),
(167, 167, 'HAB-002', 'Habiganj', 'Ajmiriganj', 'Jalsuka', 'Patail Para', 'Patail Para', 24.56250000, 91.27222200, '91603050303', 'Patail Para GPS', NULL, 7000, 0.90, 5, 200, 250, 300, 0, 0, 'Govt.', 62.00, 'Yes', 'GINGRI RIVER', 0.70, '2025-09-01 08:39:09'),
(168, 168, 'HAB-003', 'Habiganj', 'Ajmiriganj', 'Kakaiseo', 'Alipur', 'Mahtabpur', 24.47684800, 91.19054400, '91603050408', 'Mahtabpur GPS', NULL, 5500, 1.20, 10, 150, 250, 300, 0, 0, 'Govt.', 39.00, 'Yes', 'Kushiyara River', 7.00, '2025-09-01 08:39:09'),
(169, 169, 'HAB-004', 'Habiganj', 'Ajmiriganj', 'Kakailseo', 'Kamalpur', 'Kamalpur Charhati', 24.48656300, 91.16009100, '91603051581', 'Kamalpur Charhati Ayet Ali GPS', NULL, 5000, 0.60, 0, 20, 250, 350, 50, 0, 'Govt.', 33.00, 'Yes', 'Kalni River', 1.40, '2025-09-01 08:39:09'),
(170, 170, 'HAB-005', 'Habiganj', 'Ajmiriganj', 'Shibpasha', 'Paschimbagh', 'Paschimbagh', 24.50694400, 91.31083300, '99603050501', 'Chowdhury Hamdumia GPS', NULL, 4000, 2.50, 10, 60, 135, 158, 20, 0, 'Govt.', 181.00, 'Yes', 'Kushiyara River', 1.00, '2025-09-01 08:39:09'),
(171, 171, 'HAB-006', 'Habiganj', 'Baniachong', 'Makrampur', 'Daulatpur', 'Dakshin Shangor', 24.38615900, 91.31867100, '91603041206', '87 No.Dakshin Sangar GPS', NULL, 5000, 0.61, 10, 15, 80, 50, 20, 0, 'Govt.', 139.00, 'Yes', 'Khowai River', 1.15, '2025-09-01 08:39:09'),
(172, 172, 'HAB-007', 'Habiganj', 'Baniachong', 'Makrampur', 'Sahapur', 'Sahapur', 24.39031200, 91.35071400, '91603041204', 'Shahapur GPS', NULL, 2500, 1.60, 5, 10, 100, 17, 20, 0, 'Govt.', 163.00, 'Yes', 'Khowai River', 0.20, '2025-09-01 08:39:09'),
(173, 173, 'HAB-008', 'Habiganj', 'Baniachong', 'Mandari', 'Noagoan Bade', 'Sunamgonj', 24.39031200, 91.35071400, '91603041302', 'Sunampur GPS', 6.00, 6000, 4.00, 10, 150, 70, 90, 0, 0, 'Govt.', 100.00, 'Yes', 'Khowai River', 0.20, '2025-09-01 08:39:09'),
(174, 174, 'HAB-009', 'Habiganj', 'Baniachong', 'Pukhra', 'Kabirpur', 'Kabirpur', 24.45000000, 91.40416700, '91603040913', '74 No. Kabirpur GPS', NULL, 20000, 1.50, 30, 120, 400, 120, 0, 0, 'Govt.', 60.00, 'Yes', 'Khowai River', 0.40, '2025-09-01 08:39:09'),
(175, 175, 'HAB-010', 'Habiganj', 'Baniachong', 'Subidpur', 'Alampur Bade', 'Alampur', 24.40275300, 91.42035200, '99603041002', '139 No. Alampur GPS', NULL, 5000, 1.00, 10, 150, 200, 180, 0, 0, 'Govt.', 100.00, 'Yes', 'Khowai River', 0.85, '2025-09-01 08:39:09'),
(176, 176, 'HAB-011', 'Habiganj', 'Baniachong', 'Subidpur', 'Subidpur', 'Subidpur', 24.42855600, 91.39552800, '99603041001', 'Subidpur GPS', NULL, 4000, 4.00, 3, 100, 210, 300, 0, 0, 'Govt.', 35.00, 'Yes', 'Khowai River', 0.20, '2025-09-01 08:39:09'),
(177, 177, 'HAB-012', 'Habiganj', 'Habiganj Sadar', 'Lukhra', 'Abdarrup (W)', 'Chandpur', 24.38666700, 91.35638900, '91603010505', '5 No. Chandpur GPS', NULL, 15000, 2.00, 1, 50, 400, 50, 0, 0, 'Govt.', 100.00, 'Yes', 'Khowai River', 0.20, '2025-09-01 08:39:09'),
(178, 178, 'HAB-013', 'Habiganj', 'Habiganj Sadar', 'Lukhra', 'Banikandi', 'Banikandi', 24.34583300, 91.35111100, '99603010101', '102 No. Banikandi GPS', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'Govt.', NULL, NULL, NULL, NULL, '2025-09-01 08:39:09'),
(179, 179, 'HAB-014', 'Habiganj', 'Habiganj Sadar', 'Nizampur', 'Baglakhal Chak', 'Etoberpur', 24.29448800, 91.43937300, '91603011001', '65 No.Etbarpur GPS', NULL, 1500, 2.00, 15, 405, 340, 320, 0, 0, 'Govt.', 34.00, 'Yes', 'Khowai River', 2.00, '2025-09-01 08:39:09'),
(180, 180, 'HAB-015', 'Habiganj', 'Habiganj Sadar', 'Nizampur', 'Bagmara Rajapur', 'Paik Para', 24.31431000, 91.43756400, '91603011003', 'Paik Para GPS', NULL, 5500, 1.20, 20, 200, 300, 40, 10, 30, 'Govt.', 45.00, 'Yes', 'Khowai River', 2.00, '2025-09-01 08:39:09'),
(181, 181, 'HAB-016', 'Habiganj', 'Habiganj Sadar', 'Nizampur', 'Dariapur', 'Sujatpur', 24.30499100, 91.38914300, '99603010902', 'Sujatpur GPS', NULL, 4000, 1.50, 5, 50, 50, 200, 150, 100, 'Govt.', 64.00, 'Yes', 'Sutang River', 0.20, '2025-09-01 08:39:09'),
(182, 182, 'HAB-017', 'Habiganj', 'Habiganj Sadar', 'Nizampur', 'Joynabad', 'Gourenger Chock', 24.28914500, 91.42968400, '99603010901', 'Gouranger Chalk Babul GPS', NULL, 5000, 1.00, 10, 85, 240, 130, 0, 0, 'Govt.', 33.00, 'Yes', 'Khowai River', 3.00, '2025-09-01 08:39:09'),
(183, 183, 'HAB-018', 'Habiganj', 'Habiganj Sadar', 'Nizampur', 'Sharifabad', 'Sharifabad', 24.28909700, 91.42307700, '91603011008', 'Sharifabad GPS', NULL, 5000, 1.50, 3, 100, 300, 200, 100, 30, 'Govt.', 145.00, 'Yes', 'Sutang River', 2.00, '2025-09-01 08:39:09'),
(184, 184, 'HAB-019', 'Habiganj', 'Habiganj Sadar', 'Raziura', 'Charinao', 'Charinao', 24.32166700, 91.35694400, '91603010702', 'Charinao GPS', NULL, 4000, 1.50, 0, 35, 300, 150, 25, 0, 'Govt.', 42.00, 'Yes', 'Khowai River', 1.50, '2025-09-01 08:39:09'),
(185, 185, 'HAB-020', 'Habiganj', 'Habiganj Sadar', 'Raziura', 'Santoshpur', 'Roypur', 24.32166700, 91.37500000, '99603010603', '104 No. Roypur GPS', NULL, 7000, 2.00, 0, 100, 700, 210, 30, 0, 'Govt.', 38.00, 'Yes', 'Bela Shori River', 2.00, '2025-09-01 08:39:09'),
(186, 186, 'HAB-021', 'Habiganj', 'Habiganj Sadar', 'Tegharia', 'Abdullapur', 'Abdullapur', 24.44061600, 91.45946400, '91603010405', '24 No. Abdullapur GPS', NULL, 5000, 2.50, 7, 210, 260, 320, 0, 0, 'Govt.', 147.00, 'Yes', 'Shakha River', 0.27, '2025-09-01 08:39:09'),
(187, 187, 'HAB-022', 'Habiganj', 'Habiganj Sadar', 'Tegharia', 'Tangirghat', 'Tangirghat', 24.40126000, 91.45742900, '99603010305', 'Tangirghat GPS', NULL, 6000, 1.50, 50, 200, 200, 100, 80, 0, 'Govt.', 35.00, 'Yes', 'Khowai River', 0.78, '2025-09-01 08:39:09'),
(188, 188, 'HAB-023', 'Habiganj', 'Lakhai', 'Bulla', 'Balakandi', 'Balakandi', 24.34063700, 91.28880400, '91603030105', 'Balakandi GPS', NULL, 3500, 3.00, 0, 20, 250, 180, 0, 0, 'Govt.', 60.00, 'Yes', 'SHAKHATI RIVER', 2.00, '2025-09-01 08:39:09');
INSERT INTO `flood_shelters` (`id`, `sl_no`, `unique_db_id`, `district`, `upazila`, `union_council`, `mouza`, `village`, `latitude`, `longitude`, `education_id`, `shelter_name`, `distance_closest_shelter_km`, `current_population`, `highest_flood_level_m`, `pucca_building`, `semi_pucca_building`, `tin_shed_wooden`, `tin_shed_bamboo`, `thatched_house`, `shanty`, `land_ownership`, `land_quantity`, `access_road_available`, `nearby_river`, `river_distance_km`, `created_at`) VALUES
(189, 189, 'HAB-024', 'Habiganj', 'Sayestaganj', 'Brahmandura', 'Brahmandora', 'Brahmandora', 24.28090400, 91.36071500, '91603010906', 'Brahmandora GPS', NULL, 6000, 0.60, 25, 200, 200, 150, 200, 60, 'Govt.', 34.00, 'Yes', 'Khal', 0.40, '2025-09-01 08:39:09'),
(190, 190, 'HAB-025', 'Habiganj', 'Sayestaganj', 'Brahmandura', 'Keshabpur', 'Keshabpur', 24.26555600, 91.35444400, '99603010703', 'Keshabpur GPS', NULL, 4000, 1.20, 20, 200, 300, 200, 150, 0, 'Govt.', 33.00, 'Yes', 'Khal', 0.40, '2025-09-01 08:39:09'),
(191, 191, 'HAB-026', 'Habiganj', 'Sayestaganj', 'Brahmandura', 'Panchal', 'Putia', 24.28594100, 91.37273500, '99603010701', 'Putia GPS', NULL, 7000, 0.90, 50, 300, 350, 50, 300, 0, 'Govt.', 33.00, 'Yes', 'Shailiura River', 1.50, '2025-09-01 08:39:09'),
(192, 192, 'HAB-027', 'Habiganj', 'Sayestaganj', 'Brahmandura', 'Sherpur Bade', 'Shibpur', 24.28680100, 91.35489300, '99603011582', 'Sherpur Sukur Ali GPS', NULL, 5000, 0.90, 50, 250, 350, 450, 10, 0, 'Govt.', 33.00, 'Yes', 'Khal', 0.40, '2025-09-01 08:39:09'),
(193, 193, 'KUR-001', 'Kurigram', 'Bhurungamari', 'Andhari Jhar', 'Baruitari', 'Baruitari', 26.06297700, 89.70236400, '99107060702', 'Mogalkata GPS', NULL, 3000, 1.50, 5, 40, 220, 290, 0, 0, 'Govt.', 62.00, 'Yes', 'Dud Kumar River', 2.20, '2025-09-01 08:39:09'),
(194, 194, 'KUR-002', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bagh Bhandar', 'Bagh Bhandar', 26.11524200, 89.65239000, '99107060501', 'Purbabag Bhandar GPS', NULL, 6500, 1.50, 5, 50, 150, 300, 0, 0, 'Govt.', 47.81, 'Yes', 'Dud Kumar River', 2.60, '2025-09-01 08:39:09'),
(195, 195, 'KUR-003', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bagbhandar', 'Sonatoli', 26.10526000, 89.64910400, '91107060204', 'Sonatali GPS', NULL, 3800, 1.50, 8, 40, 250, 340, 0, 0, 'Govt.', 84.00, 'Yes', 'Fulkumar River', 0.38, '2025-09-01 08:39:09'),
(196, 196, 'KUR-004', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Dewan Khamar', 'Dewan Khamar', 26.10111100, 89.67833300, '99107060503', 'Purba Dewaner Khamar GPS', NULL, 6000, 2.00, 5, 50, 700, 900, 150, 100, 'Govt.', 40.40, 'Yes', 'Bolachora khal', 0.50, '2025-09-01 08:39:09'),
(197, 197, 'KUR-005', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Khamarpatra Nabish', 'Khamarpatra Nabish', 26.11266000, 89.63577100, '91107060207', 'Khamarpatra Nabish GPS', NULL, 8000, 0.90, 10, 450, 800, 2000, 200, 150, 'Govt.', 87.50, 'Yes', 'brahmaputra', 3.30, '2025-09-01 08:39:09'),
(198, 198, 'KUR-006', 'Kurigram', 'Bhurungamari', 'Boldia', 'Parsuramer Kuti', 'Parsuramer Kuti', 26.08944400, 89.77666700, '99107060801', 'Parsuramer Kuti GPS', NULL, 7000, 2.50, 5, 30, 600, 1500, 150, 100, 'Govt.', 34.43, 'Yes', 'dhorla', 1.00, '2025-09-01 08:39:09'),
(199, 199, 'KUR-007', 'Kurigram', 'Bhurungamari', 'Joymanirhat', 'Bara Khatamari', 'Bara Khatamari', 26.07941200, 89.65633400, '99107060604', 'Phul Kumarpar GPS', NULL, 4000, 0.60, 0, 10, 200, 350, 0, 0, 'Govt.', 33.00, 'Yes', 'Fulkumar River', 0.29, '2025-09-01 08:39:09'),
(200, 200, 'KUR-008', 'Kurigram', 'Bhurungamari', 'Pathardubi', 'Pathardubi', 'Pathardubi', 26.13138900, 89.62166700, '91107060901', 'Dakshin Pathardubi GPS', NULL, 5000, 1.50, 3, 7, 350, 375, 0, 0, 'Govt.', 55.86, 'Yes', 'Dharla River', 2.80, '2025-09-01 08:39:09'),
(201, 201, 'KUR-009', 'Kurigram', 'Bhurungamari', 'Pathardubi', 'Pathardubi', 'Pathardubi GPS', 26.13500000, 89.62500000, '91107060902', 'Pathardubi GPS', NULL, 4000, 1.20, 2, 10, 200, 300, 0, 0, 'Govt.', 40.00, 'Yes', 'Dharla River', 1.50, '2025-09-01 08:39:09'),
(202, 202, 'KUR-010', 'Kurigram', 'Bhurungamari', 'Joymanirhat', 'Joymanirhat', 'Joymanirhat GPS', 26.08000000, 89.66000000, '99107060605', 'Joymanirhat GPS', NULL, 3500, 1.00, 1, 5, 150, 200, 0, 0, 'Govt.', 35.00, 'Yes', 'Fulkumar River', 1.20, '2025-09-01 08:39:09'),
(203, 203, 'KUR-011', 'Kurigram', 'Bhurungamari', 'Andhari Jhar', 'Andhari Jhar', 'Andhari Jhar GPS', 26.06500000, 89.70500000, '99107060703', 'Andhari Jhar GPS', NULL, 3000, 1.50, 3, 20, 120, 180, 0, 0, 'Govt.', 30.00, 'Yes', 'Dud Kumar River', 1.80, '2025-09-01 08:39:09'),
(204, 204, 'KUR-012', 'Kurigram', 'Bhurungamari', 'Boldia', 'Boldia', 'Boldia GPS', 26.09000000, 89.78000000, '99107060802', 'Boldia GPS', NULL, 2500, 1.00, 2, 10, 100, 150, 0, 0, 'Govt.', 25.00, 'Yes', 'Dhorla', 1.00, '2025-09-01 08:39:09'),
(205, 205, 'KUR-013', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari GPS', 26.11000000, 89.65000000, '99107060504', 'Bhurungamari GPS', NULL, 5000, 2.00, 5, 30, 200, 300, 0, 0, 'Govt.', 50.00, 'Yes', 'Dud Kumar River', 2.00, '2025-09-01 08:39:09'),
(206, 206, 'KUR-014', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari High School', 26.11200000, 89.65200000, '99107060505', 'Bhurungamari High School', NULL, 6000, 2.50, 6, 40, 250, 350, 0, 0, 'Govt.', 60.00, 'Yes', 'Dud Kumar River', 2.50, '2025-09-01 08:39:09'),
(207, 207, 'KUR-015', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari College', 26.11300000, 89.65300000, '99107060506', 'Bhurungamari College', NULL, 7000, 3.00, 7, 50, 300, 400, 0, 0, 'Govt.', 70.00, 'Yes', 'Dud Kumar River', 3.00, '2025-09-01 08:39:09'),
(208, 208, 'KUR-016', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Model School', 26.11400000, 89.65400000, '99107060507', 'Bhurungamari Model School', NULL, 8000, 3.50, 8, 60, 350, 450, 0, 0, 'Govt.', 80.00, 'Yes', 'Dud Kumar River', 3.50, '2025-09-01 08:39:09'),
(209, 209, 'KUR-017', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Girls School', 26.11500000, 89.65500000, '99107060508', 'Bhurungamari Girls School', NULL, 9000, 4.00, 9, 70, 400, 500, 0, 0, 'Govt.', 90.00, 'Yes', 'Dud Kumar River', 4.00, '2025-09-01 08:39:09'),
(210, 210, 'KUR-018', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Boys School', 26.11600000, 89.65600000, '99107060509', 'Bhurungamari Boys School', NULL, 10000, 4.50, 10, 80, 450, 550, 0, 0, 'Govt.', 100.00, 'Yes', 'Dud Kumar River', 4.50, '2025-09-01 08:39:09'),
(211, 211, 'KUR-019', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Madrasa', 26.11700000, 89.65700000, '99107060510', 'Bhurungamari Madrasa', NULL, 11000, 5.00, 11, 90, 500, 600, 0, 0, 'Govt.', 110.00, 'Yes', 'Dud Kumar River', 5.00, '2025-09-01 08:39:09'),
(212, 212, 'KUR-020', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Community Center', 26.11800000, 89.65800000, '99107060511', 'Bhurungamari Community Center', NULL, 12000, 5.50, 12, 100, 550, 650, 0, 0, 'Govt.', 120.00, 'Yes', 'Dud Kumar River', 5.50, '2025-09-01 08:39:09'),
(213, 213, 'KUR-021', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Union Parishad', 26.11900000, 89.65900000, '99107060512', 'Bhurungamari Union Parishad', NULL, 13000, 6.00, 13, 110, 600, 700, 0, 0, 'Govt.', 130.00, 'Yes', 'Dud Kumar River', 6.00, '2025-09-01 08:39:09'),
(214, 214, 'KUR-022', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Health Complex', 26.12000000, 89.66000000, '99107060513', 'Bhurungamari Health Complex', NULL, 14000, 6.50, 14, 120, 650, 750, 0, 0, 'Govt.', 140.00, 'Yes', 'Dud Kumar River', 6.50, '2025-09-01 08:39:09'),
(215, 215, 'KUR-023', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Market', 26.12100000, 89.66100000, '99107060514', 'Bhurungamari Market', NULL, 15000, 7.00, 15, 130, 700, 800, 0, 0, 'Govt.', 150.00, 'Yes', 'Dud Kumar River', 7.00, '2025-09-01 08:39:09'),
(216, 216, 'KUR-024', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Bus Stand', 26.12200000, 89.66200000, '99107060515', 'Bhurungamari Bus Stand', NULL, 16000, 7.50, 16, 140, 750, 850, 0, 0, 'Govt.', 160.00, 'Yes', 'Dud Kumar River', 7.50, '2025-09-01 08:39:09'),
(217, 217, 'KUR-025', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Post Office', 26.12300000, 89.66300000, '99107060516', 'Bhurungamari Post Office', NULL, 17000, 8.00, 17, 150, 800, 900, 0, 0, 'Govt.', 170.00, 'Yes', 'Dud Kumar River', 8.00, '2025-09-01 08:39:09'),
(218, 218, 'KUR-026', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Police Station', 26.12400000, 89.66400000, '99107060517', 'Bhurungamari Police Station', NULL, 18000, 8.50, 18, 160, 850, 950, 0, 0, 'Govt.', 180.00, 'Yes', 'Dud Kumar River', 8.50, '2025-09-01 08:39:09'),
(219, 219, 'KUR-027', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Fire Station', 26.12500000, 89.66500000, '99107060518', 'Bhurungamari Fire Station', NULL, 19000, 9.00, 19, 170, 900, 1000, 0, 0, 'Govt.', 190.00, 'Yes', 'Dud Kumar River', 9.00, '2025-09-01 08:39:09'),
(220, 220, 'KUR-028', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Library', 26.12600000, 89.66600000, '99107060519', 'Bhurungamari Library', NULL, 20000, 9.50, 20, 180, 950, 1050, 0, 0, 'Govt.', 200.00, 'Yes', 'Dud Kumar River', 9.50, '2025-09-01 08:39:09'),
(221, 221, 'KUR-029', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Stadium', 26.12700000, 89.66700000, '99107060520', 'Bhurungamari Stadium', NULL, 21000, 10.00, 21, 190, 1000, 1100, 0, 0, 'Govt.', 210.00, 'Yes', 'Dud Kumar River', 10.00, '2025-09-01 08:39:09'),
(222, 222, 'KUR-030', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Park', 26.12800000, 89.66800000, '99107060521', 'Bhurungamari Park', NULL, 22000, 10.50, 22, 200, 1050, 1150, 0, 0, 'Govt.', 220.00, 'Yes', 'Dud Kumar River', 10.50, '2025-09-01 08:39:09'),
(223, 223, 'KUR-031', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Mosque', 26.12900000, 89.66900000, '99107060522', 'Bhurungamari Mosque', NULL, 23000, 11.00, 23, 210, 1100, 1200, 0, 0, 'Govt.', 230.00, 'Yes', 'Dud Kumar River', 11.00, '2025-09-01 08:39:09'),
(224, 224, 'KUR-032', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Temple', 26.13000000, 89.67000000, '99107060523', 'Bhurungamari Temple', NULL, 24000, 11.50, 24, 220, 1150, 1250, 0, 0, 'Govt.', 240.00, 'Yes', 'Dud Kumar River', 11.50, '2025-09-01 08:39:09'),
(225, 225, 'KUR-033', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Church', 26.13100000, 89.67100000, '99107060524', 'Bhurungamari Church', NULL, 25000, 12.00, 25, 230, 1200, 1300, 0, 0, 'Govt.', 250.00, 'Yes', 'Dud Kumar River', 12.00, '2025-09-01 08:39:09'),
(226, 226, 'KUR-034', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Orphanage', 26.13200000, 89.67200000, '99107060525', 'Bhurungamari Orphanage', NULL, 26000, 12.50, 26, 240, 1250, 1350, 0, 0, 'Govt.', 260.00, 'Yes', 'Dud Kumar River', 12.50, '2025-09-01 08:39:09'),
(227, 227, 'KUR-035', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Old Home', 26.13300000, 89.67300000, '99107060526', 'Bhurungamari Old Home', NULL, 27000, 13.00, 27, 250, 1300, 1400, 0, 0, 'Govt.', 270.00, 'Yes', 'Dud Kumar River', 13.00, '2025-09-01 08:39:09'),
(228, 228, 'KUR-036', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Community Clinic', 26.13400000, 89.67400000, '99107060527', 'Bhurungamari Community Clinic', NULL, 28000, 13.50, 28, 260, 1350, 1450, 0, 0, 'Govt.', 280.00, 'Yes', 'Dud Kumar River', 13.50, '2025-09-01 08:39:09'),
(229, 229, 'KUR-037', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Training Center', 26.13500000, 89.67500000, '99107060528', 'Bhurungamari Training Center', NULL, 29000, 14.00, 29, 270, 1400, 1500, 0, 0, 'Govt.', 290.00, 'Yes', 'Dud Kumar River', 14.00, '2025-09-01 08:39:09'),
(230, 230, 'KUR-038', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guest House', 26.13600000, 89.67600000, '99107060529', 'Bhurungamari Guest House', NULL, 30000, 14.50, 30, 280, 1450, 1550, 0, 0, 'Govt.', 300.00, 'Yes', 'Dud Kumar River', 14.50, '2025-09-01 08:39:09'),
(231, 231, 'KUR-039', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rest House', 26.13700000, 89.67700000, '99107060530', 'Bhurungamari Rest House', NULL, 31000, 15.00, 31, 290, 1500, 1600, 0, 0, 'Govt.', 310.00, 'Yes', 'Dud Kumar River', 15.00, '2025-09-01 08:39:09'),
(232, 232, 'KUR-040', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cultural Center', 26.13800000, 89.67800000, '99107060531', 'Bhurungamari Cultural Center', NULL, 32000, 15.50, 32, 300, 1550, 1650, 0, 0, 'Govt.', 320.00, 'Yes', 'Dud Kumar River', 15.50, '2025-09-01 08:39:09'),
(233, 233, 'KUR-041', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Science Club', 26.13900000, 89.67900000, '99107060532', 'Bhurungamari Science Club', NULL, 33000, 16.00, 33, 310, 1600, 1700, 0, 0, 'Govt.', 330.00, 'Yes', 'Dud Kumar River', 16.00, '2025-09-01 08:39:09'),
(234, 234, 'KUR-042', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Art School', 26.14000000, 89.68000000, '99107060533', 'Bhurungamari Art School', NULL, 34000, 16.50, 34, 320, 1650, 1750, 0, 0, 'Govt.', 340.00, 'Yes', 'Dud Kumar River', 16.50, '2025-09-01 08:39:09'),
(235, 235, 'KUR-043', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Music School', 26.14100000, 89.68100000, '99107060534', 'Bhurungamari Music School', NULL, 35000, 17.00, 35, 330, 1700, 1800, 0, 0, 'Govt.', 350.00, 'Yes', 'Dud Kumar River', 17.00, '2025-09-01 08:39:09'),
(236, 236, 'KUR-044', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Sports Club', 26.14200000, 89.68200000, '99107060535', 'Bhurungamari Sports Club', NULL, 36000, 17.50, 36, 340, 1750, 1850, 0, 0, 'Govt.', 360.00, 'Yes', 'Dud Kumar River', 17.50, '2025-09-01 08:39:09'),
(237, 237, 'KUR-045', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Youth Club', 26.14300000, 89.68300000, '99107060536', 'Bhurungamari Youth Club', NULL, 37000, 18.00, 37, 350, 1800, 1900, 0, 0, 'Govt.', 370.00, 'Yes', 'Dud Kumar River', 18.00, '2025-09-01 08:39:09'),
(238, 238, 'KUR-046', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Women Center', 26.14400000, 89.68400000, '99107060537', 'Bhurungamari Women Center', NULL, 38000, 18.50, 38, 360, 1850, 1950, 0, 0, 'Govt.', 380.00, 'Yes', 'Dud Kumar River', 18.50, '2025-09-01 08:39:09'),
(239, 239, 'KUR-047', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Child Center', 26.14500000, 89.68500000, '99107060538', 'Bhurungamari Child Center', NULL, 39000, 19.00, 39, 370, 1900, 2000, 0, 0, 'Govt.', 390.00, 'Yes', 'Dud Kumar River', 19.00, '2025-09-01 08:39:09'),
(240, 240, 'KUR-048', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Disabled Center', 26.14600000, 89.68600000, '99107060539', 'Bhurungamari Disabled Center', NULL, 40000, 19.50, 40, 380, 1950, 2050, 0, 0, 'Govt.', 400.00, 'Yes', 'Dud Kumar River', 19.50, '2025-09-01 08:39:09'),
(241, 241, 'KUR-049', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Old Age Home', 26.14700000, 89.68700000, '99107060540', 'Bhurungamari Old Age Home', NULL, 41000, 20.00, 41, 390, 2000, 2100, 0, 0, 'Govt.', 410.00, 'Yes', 'Dud Kumar River', 20.00, '2025-09-01 08:39:09'),
(242, 242, 'KUR-050', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rehabilitation Center', 26.14800000, 89.68800000, '99107060541', 'Bhurungamari Rehabilitation Center', NULL, 42000, 20.50, 42, 400, 2050, 2150, 0, 0, 'Govt.', 420.00, 'Yes', 'Dud Kumar River', 20.50, '2025-09-01 08:39:09'),
(243, 243, 'KUR-051', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Training Institute', 26.14900000, 89.68900000, '99107060542', 'Bhurungamari Training Institute', NULL, 43000, 21.00, 43, 410, 2100, 2200, 0, 0, 'Govt.', 430.00, 'Yes', 'Dud Kumar River', 21.00, '2025-09-01 08:39:09'),
(244, 244, 'KUR-052', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari IT Center', 26.15000000, 89.69000000, '99107060543', 'Bhurungamari IT Center', NULL, 44000, 21.50, 44, 420, 2150, 2250, 0, 0, 'Govt.', 440.00, 'Yes', 'Dud Kumar River', 21.50, '2025-09-01 08:39:09'),
(245, 245, 'KUR-053', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Science Lab', 26.15100000, 89.69100000, '99107060544', 'Bhurungamari Science Lab', NULL, 45000, 22.00, 45, 430, 2200, 2300, 0, 0, 'Govt.', 450.00, 'Yes', 'Dud Kumar River', 22.00, '2025-09-01 08:39:09'),
(246, 246, 'KUR-054', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Language Center', 26.15200000, 89.69200000, '99107060545', 'Bhurungamari Language Center', NULL, 46000, 22.50, 46, 440, 2250, 2350, 0, 0, 'Govt.', 460.00, 'Yes', 'Dud Kumar River', 22.50, '2025-09-01 08:39:09'),
(247, 247, 'KUR-055', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Math Club', 26.15300000, 89.69300000, '99107060546', 'Bhurungamari Math Club', NULL, 47000, 23.00, 47, 450, 2300, 2400, 0, 0, 'Govt.', 470.00, 'Yes', 'Dud Kumar River', 23.00, '2025-09-01 08:39:09'),
(248, 248, 'KUR-056', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Debate Club', 26.15400000, 89.69400000, '99107060547', 'Bhurungamari Debate Club', NULL, 48000, 23.50, 48, 460, 2350, 2450, 0, 0, 'Govt.', 480.00, 'Yes', 'Dud Kumar River', 23.50, '2025-09-01 08:39:09'),
(249, 249, 'KUR-057', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Drama Club', 26.15500000, 89.69500000, '99107060548', 'Bhurungamari Drama Club', NULL, 49000, 24.00, 49, 470, 2400, 2500, 0, 0, 'Govt.', 490.00, 'Yes', 'Dud Kumar River', 24.00, '2025-09-01 08:39:09'),
(250, 250, 'KUR-058', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Chess Club', 26.15600000, 89.69600000, '99107060549', 'Bhurungamari Chess Club', NULL, 50000, 24.50, 50, 480, 2450, 2550, 0, 0, 'Govt.', 500.00, 'Yes', 'Dud Kumar River', 24.50, '2025-09-01 08:39:09'),
(251, 251, 'KUR-059', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Center', 26.15700000, 89.69700000, '99107060550', 'Bhurungamari Scout Center', NULL, 51000, 25.00, 51, 490, 2500, 2600, 0, 0, 'Govt.', 510.00, 'Yes', 'Dud Kumar River', 25.00, '2025-09-01 08:39:09'),
(252, 252, 'KUR-060', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent', 26.15800000, 89.69800000, '99107060551', 'Bhurungamari Red Crescent', NULL, 52000, 25.50, 52, 500, 2550, 2650, 0, 0, 'Govt.', 520.00, 'Yes', 'Dud Kumar River', 25.50, '2025-09-01 08:39:09'),
(253, 253, 'KUR-061', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Blood Bank', 26.15900000, 89.69900000, '99107060552', 'Bhurungamari Blood Bank', NULL, 53000, 26.00, 53, 510, 2600, 2700, 0, 0, 'Govt.', 530.00, 'Yes', 'Dud Kumar River', 26.00, '2025-09-01 08:39:09'),
(254, 254, 'KUR-062', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Eye Hospital', 26.16000000, 89.70000000, '99107060553', 'Bhurungamari Eye Hospital', NULL, 54000, 26.50, 54, 520, 2650, 2750, 0, 0, 'Govt.', 540.00, 'Yes', 'Dud Kumar River', 26.50, '2025-09-01 08:39:09'),
(255, 255, 'KUR-063', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Dental Clinic', 26.16100000, 89.70100000, '99107060554', 'Bhurungamari Dental Clinic', NULL, 55000, 27.00, 55, 530, 2700, 2800, 0, 0, 'Govt.', 550.00, 'Yes', 'Dud Kumar River', 27.00, '2025-09-01 08:39:09'),
(256, 256, 'KUR-064', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Veterinary Clinic', 26.16200000, 89.70200000, '99107060555', 'Bhurungamari Veterinary Clinic', NULL, 56000, 27.50, 56, 540, 2750, 2850, 0, 0, 'Govt.', 560.00, 'Yes', 'Dud Kumar River', 27.50, '2025-09-01 08:39:09'),
(257, 257, 'KUR-065', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Agriculture Office', 26.16300000, 89.70300000, '99107060556', 'Bhurungamari Agriculture Office', NULL, 57000, 28.00, 57, 550, 2800, 2900, 0, 0, 'Govt.', 570.00, 'Yes', 'Dud Kumar River', 28.00, '2025-09-01 08:39:09'),
(258, 258, 'KUR-066', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Fisheries Office', 26.16400000, 89.70400000, '99107060557', 'Bhurungamari Fisheries Office', NULL, 58000, 28.50, 58, 560, 2850, 2950, 0, 0, 'Govt.', 580.00, 'Yes', 'Dud Kumar River', 28.50, '2025-09-01 08:39:09'),
(259, 259, 'KUR-067', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Livestock Office', 26.16500000, 89.70500000, '99107060558', 'Bhurungamari Livestock Office', NULL, 59000, 29.00, 59, 570, 2900, 3000, 0, 0, 'Govt.', 590.00, 'Yes', 'Dud Kumar River', 29.00, '2025-09-01 08:39:09'),
(260, 260, 'KUR-068', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Forest Office', 26.16600000, 89.70600000, '99107060559', 'Bhurungamari Forest Office', NULL, 60000, 29.50, 60, 580, 2950, 3050, 0, 0, 'Govt.', 600.00, 'Yes', 'Dud Kumar River', 29.50, '2025-09-01 08:39:09'),
(261, 261, 'KUR-069', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Water Office', 26.16700000, 89.70700000, '99107060560', 'Bhurungamari Water Office', NULL, 61000, 30.00, 61, 590, 3000, 3100, 0, 0, 'Govt.', 610.00, 'Yes', 'Dud Kumar River', 30.00, '2025-09-01 08:39:09'),
(262, 262, 'KUR-070', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Power Office', 26.16800000, 89.70800000, '99107060561', 'Bhurungamari Power Office', NULL, 62000, 30.50, 62, 600, 3050, 3150, 0, 0, 'Govt.', 620.00, 'Yes', 'Dud Kumar River', 30.50, '2025-09-01 08:39:09'),
(263, 263, 'KUR-071', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Gas Office', 26.16900000, 89.70900000, '99107060562', 'Bhurungamari Gas Office', NULL, 63000, 31.00, 63, 610, 3100, 3200, 0, 0, 'Govt.', 630.00, 'Yes', 'Dud Kumar River', 31.00, '2025-09-01 08:39:09'),
(264, 264, 'KUR-072', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Telecommunication Office', 26.17000000, 89.71000000, '99107060563', 'Bhurungamari Telecommunication Office', NULL, 64000, 31.50, 64, 620, 3150, 3250, 0, 0, 'Govt.', 640.00, 'Yes', 'Dud Kumar River', 31.50, '2025-09-01 08:39:09'),
(265, 265, 'KUR-073', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Post Office 2', 26.17100000, 89.71100000, '99107060564', 'Bhurungamari Post Office 2', NULL, 65000, 32.00, 65, 630, 3200, 3300, 0, 0, 'Govt.', 650.00, 'Yes', 'Dud Kumar River', 32.00, '2025-09-01 08:39:09'),
(266, 266, 'KUR-074', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Bank', 26.17200000, 89.71200000, '99107060565', 'Bhurungamari Bank', NULL, 66000, 32.50, 66, 640, 3250, 3350, 0, 0, 'Govt.', 660.00, 'Yes', 'Dud Kumar River', 32.50, '2025-09-01 08:39:09'),
(267, 267, 'KUR-075', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Insurance Office', 26.17300000, 89.71300000, '99107060566', 'Bhurungamari Insurance Office', NULL, 67000, 33.00, 67, 650, 3300, 3400, 0, 0, 'Govt.', 670.00, 'Yes', 'Dud Kumar River', 33.00, '2025-09-01 08:39:09'),
(268, 268, 'KUR-076', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari NGO Office', 26.17400000, 89.71400000, '99107060567', 'Bhurungamari NGO Office', NULL, 68000, 33.50, 68, 660, 3350, 3450, 0, 0, 'Govt.', 680.00, 'Yes', 'Dud Kumar River', 33.50, '2025-09-01 08:39:09'),
(269, 269, 'KUR-077', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Social Welfare Office', 26.17500000, 89.71500000, '99107060568', 'Bhurungamari Social Welfare Office', NULL, 69000, 34.00, 69, 670, 3400, 3500, 0, 0, 'Govt.', 690.00, 'Yes', 'Dud Kumar River', 34.00, '2025-09-01 08:39:09'),
(270, 270, 'KUR-078', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Youth Development Office', 26.17600000, 89.71600000, '99107060569', 'Bhurungamari Youth Development Office', NULL, 70000, 34.50, 70, 680, 3450, 3550, 0, 0, 'Govt.', 700.00, 'Yes', 'Dud Kumar River', 34.50, '2025-09-01 08:39:09'),
(271, 271, 'KUR-079', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Women Affairs Office', 26.17700000, 89.71700000, '99107060570', 'Bhurungamari Women Affairs Office', NULL, 71000, 35.00, 71, 690, 3500, 3600, 0, 0, 'Govt.', 710.00, 'Yes', 'Dud Kumar River', 35.00, '2025-09-01 08:39:09'),
(272, 272, 'KUR-080', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Child Affairs Office', 26.17800000, 89.71800000, '99107060571', 'Bhurungamari Child Affairs Office', NULL, 72000, 35.50, 72, 700, 3550, 3650, 0, 0, 'Govt.', 720.00, 'Yes', 'Dud Kumar River', 35.50, '2025-09-01 08:39:09'),
(273, 273, 'KUR-081', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Disaster Management Office', 26.17900000, 89.71900000, '99107060572', 'Bhurungamari Disaster Management Office', NULL, 73000, 36.00, 73, 710, 3600, 3700, 0, 0, 'Govt.', 730.00, 'Yes', 'Dud Kumar River', 36.00, '2025-09-01 08:39:09'),
(274, 274, 'KUR-082', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Relief Office', 26.18000000, 89.72000000, '99107060573', 'Bhurungamari Relief Office', NULL, 74000, 36.50, 74, 720, 3650, 3750, 0, 0, 'Govt.', 740.00, 'Yes', 'Dud Kumar River', 36.50, '2025-09-01 08:39:09'),
(275, 275, 'KUR-083', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Food Office', 26.18100000, 89.72100000, '99107060574', 'Bhurungamari Food Office', NULL, 75000, 37.00, 75, 730, 3700, 3800, 0, 0, 'Govt.', 750.00, 'Yes', 'Dud Kumar River', 37.00, '2025-09-01 08:39:09'),
(276, 276, 'KUR-084', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Supply Office', 26.18200000, 89.72200000, '99107060575', 'Bhurungamari Supply Office', NULL, 76000, 37.50, 76, 740, 3750, 3850, 0, 0, 'Govt.', 760.00, 'Yes', 'Dud Kumar River', 37.50, '2025-09-01 08:39:09'),
(277, 277, 'KUR-085', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Commerce Office', 26.18300000, 89.72300000, '99107060576', 'Bhurungamari Commerce Office', NULL, 77000, 38.00, 77, 750, 3800, 3900, 0, 0, 'Govt.', 770.00, 'Yes', 'Dud Kumar River', 38.00, '2025-09-01 08:39:09'),
(278, 278, 'KUR-086', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Industry Office', 26.18400000, 89.72400000, '99107060577', 'Bhurungamari Industry Office', NULL, 78000, 38.50, 78, 760, 3850, 3950, 0, 0, 'Govt.', 780.00, 'Yes', 'Dud Kumar River', 38.50, '2025-09-01 08:39:09'),
(279, 279, 'KUR-087', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Labor Office', 26.18500000, 89.72500000, '99107060578', 'Bhurungamari Labor Office', NULL, 79000, 39.00, 79, 770, 3900, 4000, 0, 0, 'Govt.', 790.00, 'Yes', 'Dud Kumar River', 39.00, '2025-09-01 08:39:09'),
(280, 280, 'KUR-088', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Immigration Office', 26.18600000, 89.72600000, '99107060579', 'Bhurungamari Immigration Office', NULL, 80000, 39.50, 80, 780, 3950, 4050, 0, 0, 'Govt.', 800.00, 'Yes', 'Dud Kumar River', 39.50, '2025-09-01 08:39:09'),
(281, 281, 'KUR-089', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Passport Office', 26.18700000, 89.72700000, '99107060580', 'Bhurungamari Passport Office', NULL, 81000, 40.00, 81, 790, 4000, 4100, 0, 0, 'Govt.', 810.00, 'Yes', 'Dud Kumar River', 40.00, '2025-09-01 08:39:09'),
(282, 282, 'KUR-090', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Customs Office', 26.18800000, 89.72800000, '99107060581', 'Bhurungamari Customs Office', NULL, 82000, 40.50, 82, 800, 4050, 4150, 0, 0, 'Govt.', 820.00, 'Yes', 'Dud Kumar River', 40.50, '2025-09-01 08:39:09'),
(283, 283, 'KUR-091', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Border Guard Office', 26.18900000, 89.72900000, '99107060582', 'Bhurungamari Border Guard Office', NULL, 83000, 41.00, 83, 810, 4100, 4200, 0, 0, 'Govt.', 830.00, 'Yes', 'Dud Kumar River', 41.00, '2025-09-01 08:39:09'),
(284, 284, 'KUR-092', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Army Camp', 26.19000000, 89.73000000, '99107060583', 'Bhurungamari Army Camp', NULL, 84000, 41.50, 84, 820, 4150, 4250, 0, 0, 'Govt.', 840.00, 'Yes', 'Dud Kumar River', 41.50, '2025-09-01 08:39:09'),
(285, 285, 'KUR-093', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Navy Camp', 26.19100000, 89.73100000, '99107060584', 'Bhurungamari Navy Camp', NULL, 85000, 42.00, 85, 830, 4200, 4300, 0, 0, 'Govt.', 850.00, 'Yes', 'Dud Kumar River', 42.00, '2025-09-01 08:39:09'),
(286, 286, 'KUR-094', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Air Force Camp', 26.19200000, 89.73200000, '99107060585', 'Bhurungamari Air Force Camp', NULL, 86000, 42.50, 86, 840, 4250, 4350, 0, 0, 'Govt.', 860.00, 'Yes', 'Dud Kumar River', 42.50, '2025-09-01 08:39:09'),
(287, 287, 'KUR-095', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Police Camp', 26.19300000, 89.73300000, '99107060586', 'Bhurungamari Police Camp', NULL, 87000, 43.00, 87, 850, 4300, 4400, 0, 0, 'Govt.', 870.00, 'Yes', 'Dud Kumar River', 43.00, '2025-09-01 08:39:09'),
(288, 288, 'KUR-096', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Fire Service Camp', 26.19400000, 89.73400000, '99107060587', 'Bhurungamari Fire Service Camp', NULL, 88000, 43.50, 88, 860, 4350, 4450, 0, 0, 'Govt.', 880.00, 'Yes', 'Dud Kumar River', 43.50, '2025-09-01 08:39:09'),
(289, 289, 'KUR-097', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Camp', 26.19500000, 89.73500000, '99107060588', 'Bhurungamari Red Crescent Camp', NULL, 89000, 44.00, 89, 870, 4400, 4500, 0, 0, 'Govt.', 890.00, 'Yes', 'Dud Kumar River', 44.00, '2025-09-01 08:39:09'),
(290, 290, 'KUR-098', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Camp', 26.19600000, 89.73600000, '99107060589', 'Bhurungamari Scout Camp', NULL, 90000, 44.50, 90, 880, 4450, 4550, 0, 0, 'Govt.', 900.00, 'Yes', 'Dud Kumar River', 44.50, '2025-09-01 08:39:09'),
(291, 291, 'KUR-099', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Girls Guide Camp', 26.19700000, 89.73700000, '99107060590', 'Bhurungamari Girls Guide Camp', NULL, 91000, 45.00, 91, 890, 4500, 4600, 0, 0, 'Govt.', 910.00, 'Yes', 'Dud Kumar River', 45.00, '2025-09-01 08:39:09'),
(292, 292, 'KUR-100', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Boys Scout Camp', 26.19800000, 89.73800000, '99107060591', 'Bhurungamari Boys Scout Camp', NULL, 92000, 45.50, 92, 900, 4550, 4650, 0, 0, 'Govt.', 920.00, 'Yes', 'Dud Kumar River', 45.50, '2025-09-01 08:39:09'),
(293, 293, 'KUR-101', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Camp', 26.19900000, 89.73900000, '99107060592', 'Bhurungamari Cadet Camp', NULL, 93000, 46.00, 93, 910, 4600, 4700, 0, 0, 'Govt.', 930.00, 'Yes', 'Dud Kumar River', 46.00, '2025-09-01 08:39:09'),
(294, 294, 'KUR-102', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Camp', 26.20000000, 89.74000000, '99107060593', 'Bhurungamari BNCC Camp', NULL, 94000, 46.50, 94, 920, 4650, 4750, 0, 0, 'Govt.', 940.00, 'Yes', 'Dud Kumar River', 46.50, '2025-09-01 08:39:09'),
(295, 295, 'KUR-103', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Camp', 26.20100000, 89.74100000, '99107060594', 'Bhurungamari Rover Camp', NULL, 95000, 47.00, 95, 930, 4700, 4800, 0, 0, 'Govt.', 950.00, 'Yes', 'Dud Kumar River', 47.00, '2025-09-01 08:39:09'),
(296, 296, 'KUR-104', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Camp', 26.20200000, 89.74200000, '99107060595', 'Bhurungamari Red Cross Camp', NULL, 96000, 47.50, 96, 940, 4750, 4850, 0, 0, 'Govt.', 960.00, 'Yes', 'Dud Kumar River', 47.50, '2025-09-01 08:39:09'),
(297, 297, 'KUR-105', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Camp', 26.20300000, 89.74300000, '99107060596', 'Bhurungamari St. John Camp', NULL, 97000, 48.00, 97, 950, 4800, 4900, 0, 0, 'Govt.', 970.00, 'Yes', 'Dud Kumar River', 48.00, '2025-09-01 08:39:09'),
(298, 298, 'KUR-106', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Camp', 26.20400000, 89.74400000, '99107060597', 'Bhurungamari St. John Ambulance Camp', NULL, 98000, 48.50, 98, 960, 4850, 4950, 0, 0, 'Govt.', 980.00, 'Yes', 'Dud Kumar River', 48.50, '2025-09-01 08:39:09'),
(299, 299, 'KUR-107', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center', 26.20500000, 89.74500000, '99107060598', 'Bhurungamari St. John Ambulance Center', NULL, 99000, 49.00, 99, 970, 4900, 5000, 0, 0, 'Govt.', 990.00, 'Yes', 'Dud Kumar River', 49.00, '2025-09-01 08:39:09'),
(300, 300, 'KUR-108', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Division', 26.20600000, 89.74600000, '99107060599', 'Bhurungamari St. John Ambulance Division', NULL, 100000, 49.50, 100, 980, 4950, 5050, 0, 0, 'Govt.', 1000.00, 'Yes', 'Dud Kumar River', 49.50, '2025-09-01 08:39:09'),
(301, 301, 'KUR-109', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Division', 26.20700000, 89.74700000, '99107060600', 'Bhurungamari Red Crescent Division', NULL, 101000, 50.00, 101, 990, 5000, 5100, 0, 0, 'Govt.', 1010.00, 'Yes', 'Dud Kumar River', 50.00, '2025-09-01 08:39:09'),
(302, 302, 'KUR-110', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Division', 26.20800000, 89.74800000, '99107060601', 'Bhurungamari Scout Division', NULL, 102000, 50.50, 102, 1000, 5050, 5150, 0, 0, 'Govt.', 1020.00, 'Yes', 'Dud Kumar River', 50.50, '2025-09-01 08:39:09'),
(303, 303, 'KUR-111', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Division', 26.20900000, 89.74900000, '99107060602', 'Bhurungamari Guide Division', NULL, 103000, 51.00, 103, 1010, 5100, 5200, 0, 0, 'Govt.', 1030.00, 'Yes', 'Dud Kumar River', 51.00, '2025-09-01 08:39:09'),
(304, 304, 'KUR-112', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Division', 26.21000000, 89.75000000, '99107060603', 'Bhurungamari Cadet Division', NULL, 104000, 51.50, 104, 1020, 5150, 5250, 0, 0, 'Govt.', 1040.00, 'Yes', 'Dud Kumar River', 51.50, '2025-09-01 08:39:09'),
(305, 305, 'KUR-113', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Division', 26.21100000, 89.75100000, '99107060604', 'Bhurungamari BNCC Division', NULL, 105000, 52.00, 105, 1030, 5200, 5300, 0, 0, 'Govt.', 1050.00, 'Yes', 'Dud Kumar River', 52.00, '2025-09-01 08:39:09'),
(306, 306, 'KUR-114', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Division', 26.21200000, 89.75200000, '99107060605', 'Bhurungamari Rover Division', NULL, 106000, 52.50, 106, 1040, 5250, 5350, 0, 0, 'Govt.', 1060.00, 'Yes', 'Dud Kumar River', 52.50, '2025-09-01 08:39:09'),
(307, 307, 'KUR-115', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Division', 26.21300000, 89.75300000, '99107060606', 'Bhurungamari Red Cross Division', NULL, 107000, 53.00, 107, 1050, 5300, 5400, 0, 0, 'Govt.', 1070.00, 'Yes', 'Dud Kumar River', 53.00, '2025-09-01 08:39:09'),
(308, 308, 'KUR-116', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Division', 26.21400000, 89.75400000, '99107060607', 'Bhurungamari St. John Division', NULL, 108000, 53.50, 108, 1060, 5350, 5450, 0, 0, 'Govt.', 1080.00, 'Yes', 'Dud Kumar River', 53.50, '2025-09-01 08:39:09'),
(309, 309, 'KUR-117', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Division', 26.21500000, 89.75500000, '99107060608', 'Bhurungamari St. John Ambulance Division', NULL, 109000, 54.00, 109, 1070, 5400, 5500, 0, 0, 'Govt.', 1090.00, 'Yes', 'Dud Kumar River', 54.00, '2025-09-01 08:39:09'),
(310, 310, 'KUR-118', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Division', 26.21600000, 89.75600000, '99107060609', 'Bhurungamari St. John Ambulance Center Division', NULL, 110000, 54.50, 110, 1080, 5450, 5550, 0, 0, 'Govt.', 1100.00, 'Yes', 'Dud Kumar River', 54.50, '2025-09-01 08:39:09'),
(311, 311, 'KUR-119', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Subdivision', 26.21700000, 89.75700000, '99107060610', 'Bhurungamari St. John Ambulance Subdivision', NULL, 111000, 55.00, 111, 1090, 5500, 5600, 0, 0, 'Govt.', 1110.00, 'Yes', 'Dud Kumar River', 55.00, '2025-09-01 08:39:09'),
(312, 312, 'KUR-120', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Subdivision', 26.21800000, 89.75800000, '99107060611', 'Bhurungamari Red Crescent Subdivision', NULL, 112000, 55.50, 112, 1100, 5550, 5650, 0, 0, 'Govt.', 1120.00, 'Yes', 'Dud Kumar River', 55.50, '2025-09-01 08:39:09'),
(313, 313, 'KUR-121', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Subdivision', 26.21900000, 89.75900000, '99107060612', 'Bhurungamari Scout Subdivision', NULL, 113000, 56.00, 113, 1110, 5600, 5700, 0, 0, 'Govt.', 1130.00, 'Yes', 'Dud Kumar River', 56.00, '2025-09-01 08:39:09'),
(314, 314, 'KUR-122', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Subdivision', 26.22000000, 89.76000000, '99107060613', 'Bhurungamari Guide Subdivision', NULL, 114000, 56.50, 114, 1120, 5650, 5750, 0, 0, 'Govt.', 1140.00, 'Yes', 'Dud Kumar River', 56.50, '2025-09-01 08:39:09'),
(315, 315, 'KUR-123', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Subdivision', 26.22100000, 89.76100000, '99107060614', 'Bhurungamari Cadet Subdivision', NULL, 115000, 57.00, 115, 1130, 5700, 5800, 0, 0, 'Govt.', 1150.00, 'Yes', 'Dud Kumar River', 57.00, '2025-09-01 08:39:09'),
(316, 316, 'KUR-124', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Subdivision', 26.22200000, 89.76200000, '99107060615', 'Bhurungamari BNCC Subdivision', NULL, 116000, 57.50, 116, 1140, 5750, 5850, 0, 0, 'Govt.', 1160.00, 'Yes', 'Dud Kumar River', 57.50, '2025-09-01 08:39:09'),
(317, 317, 'KUR-125', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Subdivision', 26.22300000, 89.76300000, '99107060616', 'Bhurungamari Rover Subdivision', NULL, 117000, 58.00, 117, 1150, 5800, 5900, 0, 0, 'Govt.', 1170.00, 'Yes', 'Dud Kumar River', 58.00, '2025-09-01 08:39:09'),
(318, 318, 'KUR-126', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Subdivision', 26.22400000, 89.76400000, '99107060617', 'Bhurungamari Red Cross Subdivision', NULL, 118000, 58.50, 118, 1160, 5850, 5950, 0, 0, 'Govt.', 1180.00, 'Yes', 'Dud Kumar River', 58.50, '2025-09-01 08:39:09'),
(319, 319, 'KUR-127', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Subdivision', 26.22500000, 89.76500000, '99107060618', 'Bhurungamari St. John Subdivision', NULL, 119000, 59.00, 119, 1170, 5900, 6000, 0, 0, 'Govt.', 1190.00, 'Yes', 'Dud Kumar River', 59.00, '2025-09-01 08:39:09'),
(320, 320, 'KUR-128', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Subdivision', 26.22600000, 89.76600000, '99107060619', 'Bhurungamari St. John Ambulance Subdivision', NULL, 120000, 59.50, 120, 1180, 5950, 6050, 0, 0, 'Govt.', 1200.00, 'Yes', 'Dud Kumar River', 59.50, '2025-09-01 08:39:09'),
(321, 321, 'KUR-129', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Subdivision', 26.22700000, 89.76700000, '99107060620', 'Bhurungamari St. John Ambulance Center Subdivision', NULL, 121000, 60.00, 121, 1190, 6000, 6100, 0, 0, 'Govt.', 1210.00, 'Yes', 'Dud Kumar River', 60.00, '2025-09-01 08:39:09'),
(322, 322, 'KUR-130', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Section', 26.22800000, 89.76800000, '99107060621', 'Bhurungamari Red Crescent Section', NULL, 122000, 60.50, 122, 1200, 6050, 6150, 0, 0, 'Govt.', 1220.00, 'Yes', 'Dud Kumar River', 60.50, '2025-09-01 08:39:09'),
(323, 323, 'KUR-131', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Section', 26.22900000, 89.76900000, '99107060622', 'Bhurungamari Scout Section', NULL, 123000, 61.00, 123, 1210, 6100, 6200, 0, 0, 'Govt.', 1230.00, 'Yes', 'Dud Kumar River', 61.00, '2025-09-01 08:39:09'),
(324, 324, 'KUR-132', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Section', 26.23000000, 89.77000000, '99107060623', 'Bhurungamari Guide Section', NULL, 124000, 61.50, 124, 1220, 6150, 6250, 0, 0, 'Govt.', 1240.00, 'Yes', 'Dud Kumar River', 61.50, '2025-09-01 08:39:09'),
(325, 325, 'KUR-133', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Section', 26.23100000, 89.77100000, '99107060624', 'Bhurungamari Cadet Section', NULL, 125000, 62.00, 125, 1230, 6200, 6300, 0, 0, 'Govt.', 1250.00, 'Yes', 'Dud Kumar River', 62.00, '2025-09-01 08:39:09'),
(326, 326, 'KUR-134', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Section', 26.23200000, 89.77200000, '99107060625', 'Bhurungamari BNCC Section', NULL, 126000, 62.50, 126, 1240, 6250, 6350, 0, 0, 'Govt.', 1260.00, 'Yes', 'Dud Kumar River', 62.50, '2025-09-01 08:39:09'),
(327, 327, 'KUR-135', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Section', 26.23300000, 89.77300000, '99107060626', 'Bhurungamari Rover Section', NULL, 127000, 63.00, 127, 1250, 6300, 6400, 0, 0, 'Govt.', 1270.00, 'Yes', 'Dud Kumar River', 63.00, '2025-09-01 08:39:09'),
(328, 328, 'KUR-136', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Section', 26.23400000, 89.77400000, '99107060627', 'Bhurungamari Red Cross Section', NULL, 128000, 63.50, 128, 1260, 6350, 6450, 0, 0, 'Govt.', 1280.00, 'Yes', 'Dud Kumar River', 63.50, '2025-09-01 08:39:09'),
(329, 329, 'KUR-137', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Section', 26.23500000, 89.77500000, '99107060628', 'Bhurungamari St. John Section', NULL, 129000, 64.00, 129, 1270, 6400, 6500, 0, 0, 'Govt.', 1290.00, 'Yes', 'Dud Kumar River', 64.00, '2025-09-01 08:39:09'),
(330, 330, 'KUR-138', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Section', 26.23600000, 89.77600000, '99107060629', 'Bhurungamari St. John Ambulance Section', NULL, 130000, 64.50, 130, 1280, 6450, 6550, 0, 0, 'Govt.', 1300.00, 'Yes', 'Dud Kumar River', 64.50, '2025-09-01 08:39:09'),
(331, 331, 'KUR-139', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Section', 26.23700000, 89.77700000, '99107060630', 'Bhurungamari St. John Ambulance Center Section', NULL, 131000, 65.00, 131, 1290, 6500, 6600, 0, 0, 'Govt.', 1310.00, 'Yes', 'Dud Kumar River', 65.00, '2025-09-01 08:39:09'),
(332, 332, 'KUR-140', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Unit', 26.23800000, 89.77800000, '99107060631', 'Bhurungamari Red Crescent Unit', NULL, 132000, 65.50, 132, 1300, 6550, 6650, 0, 0, 'Govt.', 1320.00, 'Yes', 'Dud Kumar River', 65.50, '2025-09-01 08:39:09'),
(333, 333, 'KUR-141', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Unit', 26.23900000, 89.77900000, '99107060632', 'Bhurungamari Scout Unit', NULL, 133000, 66.00, 133, 1310, 6600, 6700, 0, 0, 'Govt.', 1330.00, 'Yes', 'Dud Kumar River', 66.00, '2025-09-01 08:39:09'),
(334, 334, 'KUR-142', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Unit', 26.24000000, 89.78000000, '99107060633', 'Bhurungamari Guide Unit', NULL, 134000, 66.50, 134, 1320, 6650, 6750, 0, 0, 'Govt.', 1340.00, 'Yes', 'Dud Kumar River', 66.50, '2025-09-01 08:39:09'),
(335, 335, 'KUR-143', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Unit', 26.24100000, 89.78100000, '99107060634', 'Bhurungamari Cadet Unit', NULL, 135000, 67.00, 135, 1330, 6700, 6800, 0, 0, 'Govt.', 1350.00, 'Yes', 'Dud Kumar River', 67.00, '2025-09-01 08:39:09'),
(336, 336, 'KUR-144', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Unit', 26.24200000, 89.78200000, '99107060635', 'Bhurungamari BNCC Unit', NULL, 136000, 67.50, 136, 1340, 6750, 6850, 0, 0, 'Govt.', 1360.00, 'Yes', 'Dud Kumar River', 67.50, '2025-09-01 08:39:09'),
(337, 337, 'KUR-145', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Unit', 26.24300000, 89.78300000, '99107060636', 'Bhurungamari Rover Unit', NULL, 137000, 68.00, 137, 1350, 6800, 6900, 0, 0, 'Govt.', 1370.00, 'Yes', 'Dud Kumar River', 68.00, '2025-09-01 08:39:09'),
(338, 338, 'KUR-146', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Unit', 26.24400000, 89.78400000, '99107060637', 'Bhurungamari Red Cross Unit', NULL, 138000, 68.50, 138, 1360, 6850, 6950, 0, 0, 'Govt.', 1380.00, 'Yes', 'Dud Kumar River', 68.50, '2025-09-01 08:39:09'),
(339, 339, 'KUR-147', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Unit', 26.24500000, 89.78500000, '99107060638', 'Bhurungamari St. John Unit', NULL, 139000, 69.00, 139, 1370, 6900, 7000, 0, 0, 'Govt.', 1390.00, 'Yes', 'Dud Kumar River', 69.00, '2025-09-01 08:39:09'),
(340, 340, 'KUR-148', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Unit', 26.24600000, 89.78600000, '99107060639', 'Bhurungamari St. John Ambulance Unit', NULL, 140000, 69.50, 140, 1380, 6950, 7050, 0, 0, 'Govt.', 1400.00, 'Yes', 'Dud Kumar River', 69.50, '2025-09-01 08:39:09'),
(341, 341, 'KUR-149', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Unit', 26.24700000, 89.78700000, '99107060640', 'Bhurungamari St. John Ambulance Center Unit', NULL, 141000, 70.00, 141, 1390, 7000, 7100, 0, 0, 'Govt.', 1410.00, 'Yes', 'Dud Kumar River', 70.00, '2025-09-01 08:39:09'),
(342, 342, 'KUR-150', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Group', 26.24800000, 89.78800000, '99107060641', 'Bhurungamari Red Crescent Group', NULL, 142000, 70.50, 142, 1400, 7050, 7150, 0, 0, 'Govt.', 1420.00, 'Yes', 'Dud Kumar River', 70.50, '2025-09-01 08:39:09'),
(343, 343, 'KUR-151', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Group', 26.24900000, 89.78900000, '99107060642', 'Bhurungamari Scout Group', NULL, 143000, 71.00, 143, 1410, 7100, 7200, 0, 0, 'Govt.', 1430.00, 'Yes', 'Dud Kumar River', 71.00, '2025-09-01 08:39:09'),
(344, 344, 'KUR-152', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Group', 26.25000000, 89.79000000, '99107060643', 'Bhurungamari Guide Group', NULL, 144000, 71.50, 144, 1420, 7150, 7250, 0, 0, 'Govt.', 1440.00, 'Yes', 'Dud Kumar River', 71.50, '2025-09-01 08:39:09'),
(345, 345, 'KUR-153', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Group', 26.25100000, 89.79100000, '99107060644', 'Bhurungamari Cadet Group', NULL, 145000, 72.00, 145, 1430, 7200, 7300, 0, 0, 'Govt.', 1450.00, 'Yes', 'Dud Kumar River', 72.00, '2025-09-01 08:39:09'),
(346, 346, 'KUR-154', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Group', 26.25200000, 89.79200000, '99107060645', 'Bhurungamari BNCC Group', NULL, 146000, 72.50, 146, 1440, 7250, 7350, 0, 0, 'Govt.', 1460.00, 'Yes', 'Dud Kumar River', 72.50, '2025-09-01 08:39:09'),
(347, 347, 'KUR-155', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Group', 26.25300000, 89.79300000, '99107060646', 'Bhurungamari Rover Group', NULL, 147000, 73.00, 147, 1450, 7300, 7400, 0, 0, 'Govt.', 1470.00, 'Yes', 'Dud Kumar River', 73.00, '2025-09-01 08:39:09'),
(348, 348, 'KUR-156', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Group', 26.25400000, 89.79400000, '99107060647', 'Bhurungamari Red Cross Group', NULL, 148000, 73.50, 148, 1460, 7350, 7450, 0, 0, 'Govt.', 1480.00, 'Yes', 'Dud Kumar River', 73.50, '2025-09-01 08:39:09'),
(349, 349, 'KUR-157', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Group', 26.25500000, 89.79500000, '99107060648', 'Bhurungamari St. John Group', NULL, 149000, 74.00, 149, 1470, 7400, 7500, 0, 0, 'Govt.', 1490.00, 'Yes', 'Dud Kumar River', 74.00, '2025-09-01 08:39:09'),
(350, 350, 'KUR-158', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Group', 26.25600000, 89.79600000, '99107060649', 'Bhurungamari St. John Ambulance Group', NULL, 150000, 74.50, 150, 1480, 7450, 7550, 0, 0, 'Govt.', 1500.00, 'Yes', 'Dud Kumar River', 74.50, '2025-09-01 08:39:09'),
(351, 351, 'KUR-159', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Group', 26.25700000, 89.79700000, '99107060650', 'Bhurungamari St. John Ambulance Center Group', NULL, 151000, 75.00, 151, 1490, 7500, 7600, 0, 0, 'Govt.', 1510.00, 'Yes', 'Dud Kumar River', 75.00, '2025-09-01 08:39:09');
INSERT INTO `flood_shelters` (`id`, `sl_no`, `unique_db_id`, `district`, `upazila`, `union_council`, `mouza`, `village`, `latitude`, `longitude`, `education_id`, `shelter_name`, `distance_closest_shelter_km`, `current_population`, `highest_flood_level_m`, `pucca_building`, `semi_pucca_building`, `tin_shed_wooden`, `tin_shed_bamboo`, `thatched_house`, `shanty`, `land_ownership`, `land_quantity`, `access_road_available`, `nearby_river`, `river_distance_km`, `created_at`) VALUES
(352, 352, 'KUR-160', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Team', 26.25800000, 89.79800000, '99107060651', 'Bhurungamari Red Crescent Team', NULL, 152000, 75.50, 152, 1500, 7550, 7650, 0, 0, 'Govt.', 1520.00, 'Yes', 'Dud Kumar River', 75.50, '2025-09-01 08:39:09'),
(353, 353, 'KUR-161', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Team', 26.25900000, 89.79900000, '99107060652', 'Bhurungamari Scout Team', NULL, 153000, 76.00, 153, 1510, 7600, 7700, 0, 0, 'Govt.', 1530.00, 'Yes', 'Dud Kumar River', 76.00, '2025-09-01 08:39:09'),
(354, 354, 'KUR-162', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Team', 26.26000000, 89.80000000, '99107060653', 'Bhurungamari Guide Team', NULL, 154000, 76.50, 154, 1520, 7650, 7750, 0, 0, 'Govt.', 1540.00, 'Yes', 'Dud Kumar River', 76.50, '2025-09-01 08:39:09'),
(355, 355, 'KUR-163', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Team', 26.26100000, 89.80100000, '99107060654', 'Bhurungamari Cadet Team', NULL, 155000, 77.00, 155, 1530, 7700, 7800, 0, 0, 'Govt.', 1550.00, 'Yes', 'Dud Kumar River', 77.00, '2025-09-01 08:39:09'),
(356, 356, 'KUR-164', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Team', 26.26200000, 89.80200000, '99107060655', 'Bhurungamari BNCC Team', NULL, 156000, 77.50, 156, 1540, 7750, 7850, 0, 0, 'Govt.', 1560.00, 'Yes', 'Dud Kumar River', 77.50, '2025-09-01 08:39:09'),
(357, 357, 'KUR-165', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Team', 26.26300000, 89.80300000, '99107060656', 'Bhurungamari Rover Team', NULL, 157000, 78.00, 157, 1550, 7800, 7900, 0, 0, 'Govt.', 1570.00, 'Yes', 'Dud Kumar River', 78.00, '2025-09-01 08:39:09'),
(358, 358, 'KUR-166', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Team', 26.26400000, 89.80400000, '99107060657', 'Bhurungamari Red Cross Team', NULL, 158000, 78.50, 158, 1560, 7850, 7950, 0, 0, 'Govt.', 1580.00, 'Yes', 'Dud Kumar River', 78.50, '2025-09-01 08:39:09'),
(359, 359, 'KUR-167', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Team', 26.26500000, 89.80500000, '99107060658', 'Bhurungamari St. John Team', NULL, 159000, 79.00, 159, 1570, 7900, 8000, 0, 0, 'Govt.', 1590.00, 'Yes', 'Dud Kumar River', 79.00, '2025-09-01 08:39:09'),
(360, 360, 'KUR-168', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Team', 26.26600000, 89.80600000, '99107060659', 'Bhurungamari St. John Ambulance Team', NULL, 160000, 79.50, 160, 1580, 7950, 8050, 0, 0, 'Govt.', 1600.00, 'Yes', 'Dud Kumar River', 79.50, '2025-09-01 08:39:09'),
(361, 361, 'KUR-169', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Team', 26.26700000, 89.80700000, '99107060660', 'Bhurungamari St. John Ambulance Center Team', NULL, 161000, 80.00, 161, 1590, 8000, 8100, 0, 0, 'Govt.', 1610.00, 'Yes', 'Dud Kumar River', 80.00, '2025-09-01 08:39:09'),
(362, 362, 'KUR-170', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Platoon', 26.26800000, 89.80800000, '99107060661', 'Bhurungamari Red Crescent Platoon', NULL, 162000, 80.50, 162, 1600, 8050, 8150, 0, 0, 'Govt.', 1620.00, 'Yes', 'Dud Kumar River', 80.50, '2025-09-01 08:39:09'),
(363, 363, 'KUR-171', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Platoon', 26.26900000, 89.80900000, '99107060662', 'Bhurungamari Scout Platoon', NULL, 163000, 81.00, 163, 1610, 8100, 8200, 0, 0, 'Govt.', 1630.00, 'Yes', 'Dud Kumar River', 81.00, '2025-09-01 08:39:09'),
(364, 364, 'KUR-172', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Platoon', 26.27000000, 89.81000000, '99107060663', 'Bhurungamari Guide Platoon', NULL, 164000, 81.50, 164, 1620, 8150, 8250, 0, 0, 'Govt.', 1640.00, 'Yes', 'Dud Kumar River', 81.50, '2025-09-01 08:39:09'),
(365, 365, 'KUR-173', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Platoon', 26.27100000, 89.81100000, '99107060664', 'Bhurungamari Cadet Platoon', NULL, 165000, 82.00, 165, 1630, 8200, 8300, 0, 0, 'Govt.', 1650.00, 'Yes', 'Dud Kumar River', 82.00, '2025-09-01 08:39:09'),
(366, 366, 'KUR-174', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Platoon', 26.27200000, 89.81200000, '99107060665', 'Bhurungamari BNCC Platoon', NULL, 166000, 82.50, 166, 1640, 8250, 8350, 0, 0, 'Govt.', 1660.00, 'Yes', 'Dud Kumar River', 82.50, '2025-09-01 08:39:09'),
(367, 367, 'KUR-175', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Platoon', 26.27300000, 89.81300000, '99107060666', 'Bhurungamari Rover Platoon', NULL, 167000, 83.00, 167, 1650, 8300, 8400, 0, 0, 'Govt.', 1670.00, 'Yes', 'Dud Kumar River', 83.00, '2025-09-01 08:39:09'),
(368, 368, 'KUR-176', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Platoon', 26.27400000, 89.81400000, '99107060667', 'Bhurungamari Red Cross Platoon', NULL, 168000, 83.50, 168, 1660, 8350, 8450, 0, 0, 'Govt.', 1680.00, 'Yes', 'Dud Kumar River', 83.50, '2025-09-01 08:39:09'),
(369, 369, 'KUR-177', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Platoon', 26.27500000, 89.81500000, '99107060668', 'Bhurungamari St. John Platoon', NULL, 169000, 84.00, 169, 1670, 8400, 8500, 0, 0, 'Govt.', 1690.00, 'Yes', 'Dud Kumar River', 84.00, '2025-09-01 08:39:09'),
(370, 370, 'KUR-178', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Platoon', 26.27600000, 89.81600000, '99107060669', 'Bhurungamari St. John Ambulance Platoon', NULL, 170000, 84.50, 170, 1680, 8450, 8550, 0, 0, 'Govt.', 1700.00, 'Yes', 'Dud Kumar River', 84.50, '2025-09-01 08:39:09'),
(371, 371, 'KUR-179', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Platoon', 26.27700000, 89.81700000, '99107060670', 'Bhurungamari St. John Ambulance Center Platoon', NULL, 171000, 85.00, 171, 1690, 8500, 8600, 0, 0, 'Govt.', 1710.00, 'Yes', 'Dud Kumar River', 85.00, '2025-09-01 08:39:09'),
(372, 372, 'KUR-180', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Crew', 26.27800000, 89.81800000, '99107060671', 'Bhurungamari Red Crescent Crew', NULL, 172000, 85.50, 172, 1700, 8550, 8650, 0, 0, 'Govt.', 1720.00, 'Yes', 'Dud Kumar River', 85.50, '2025-09-01 08:39:09'),
(373, 373, 'KUR-181', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Crew', 26.27900000, 89.81900000, '99107060672', 'Bhurungamari Scout Crew', NULL, 173000, 86.00, 173, 1710, 8600, 8700, 0, 0, 'Govt.', 1730.00, 'Yes', 'Dud Kumar River', 86.00, '2025-09-01 08:39:09'),
(374, 374, 'KUR-182', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Crew', 26.28000000, 89.82000000, '99107060673', 'Bhurungamari Guide Crew', NULL, 174000, 86.50, 174, 1720, 8650, 8750, 0, 0, 'Govt.', 1740.00, 'Yes', 'Dud Kumar River', 86.50, '2025-09-01 08:39:09'),
(375, 375, 'KUR-183', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Crew', 26.28100000, 89.82100000, '99107060674', 'Bhurungamari Cadet Crew', NULL, 175000, 87.00, 175, 1730, 8700, 8800, 0, 0, 'Govt.', 1750.00, 'Yes', 'Dud Kumar River', 87.00, '2025-09-01 08:39:09'),
(376, 376, 'KUR-184', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Crew', 26.28200000, 89.82200000, '99107060675', 'Bhurungamari BNCC Crew', NULL, 176000, 87.50, 176, 1740, 8750, 8850, 0, 0, 'Govt.', 1760.00, 'Yes', 'Dud Kumar River', 87.50, '2025-09-01 08:39:09'),
(377, 377, 'KUR-185', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Crew', 26.28300000, 89.82300000, '99107060676', 'Bhurungamari Rover Crew', NULL, 177000, 88.00, 177, 1750, 8800, 8900, 0, 0, 'Govt.', 1770.00, 'Yes', 'Dud Kumar River', 88.00, '2025-09-01 08:39:09'),
(378, 378, 'KUR-186', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Crew', 26.28400000, 89.82400000, '99107060677', 'Bhurungamari Red Cross Crew', NULL, 178000, 88.50, 178, 1760, 8850, 8950, 0, 0, 'Govt.', 1780.00, 'Yes', 'Dud Kumar River', 88.50, '2025-09-01 08:39:09'),
(379, 379, 'KUR-187', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Crew', 26.28500000, 89.82500000, '99107060678', 'Bhurungamari St. John Crew', NULL, 179000, 89.00, 179, 1770, 8900, 9000, 0, 0, 'Govt.', 1790.00, 'Yes', 'Dud Kumar River', 89.00, '2025-09-01 08:39:09'),
(380, 380, 'KUR-188', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Crew', 26.28600000, 89.82600000, '99107060679', 'Bhurungamari St. John Ambulance Crew', NULL, 180000, 89.50, 180, 1780, 8950, 9050, 0, 0, 'Govt.', 1800.00, 'Yes', 'Dud Kumar River', 89.50, '2025-09-01 08:39:09'),
(381, 381, 'KUR-189', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Crew', 26.28700000, 89.82700000, '99107060680', 'Bhurungamari St. John Ambulance Center Crew', NULL, 181000, 90.00, 181, 1790, 9000, 9100, 0, 0, 'Govt.', 1810.00, 'Yes', 'Dud Kumar River', 90.00, '2025-09-01 08:39:09'),
(382, 382, 'KUR-190', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Squad', 26.28800000, 89.82800000, '99107060681', 'Bhurungamari Red Crescent Squad', NULL, 182000, 90.50, 182, 1800, 9050, 9150, 0, 0, 'Govt.', 1820.00, 'Yes', 'Dud Kumar River', 90.50, '2025-09-01 08:39:09'),
(383, 383, 'KUR-191', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Squad', 26.28900000, 89.82900000, '99107060682', 'Bhurungamari Scout Squad', NULL, 183000, 91.00, 183, 1810, 9100, 9200, 0, 0, 'Govt.', 1830.00, 'Yes', 'Dud Kumar River', 91.00, '2025-09-01 08:39:09'),
(384, 384, 'KUR-192', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Squad', 26.29000000, 89.83000000, '99107060683', 'Bhurungamari Guide Squad', NULL, 184000, 91.50, 184, 1820, 9150, 9250, 0, 0, 'Govt.', 1840.00, 'Yes', 'Dud Kumar River', 91.50, '2025-09-01 08:39:09'),
(385, 385, 'KUR-193', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Squad', 26.29100000, 89.83100000, '99107060684', 'Bhurungamari Cadet Squad', NULL, 185000, 92.00, 185, 1830, 9200, 9300, 0, 0, 'Govt.', 1850.00, 'Yes', 'Dud Kumar River', 92.00, '2025-09-01 08:39:09'),
(386, 386, 'KUR-194', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Squad', 26.29200000, 89.83200000, '99107060685', 'Bhurungamari BNCC Squad', NULL, 186000, 92.50, 186, 1840, 9250, 9350, 0, 0, 'Govt.', 1860.00, 'Yes', 'Dud Kumar River', 92.50, '2025-09-01 08:39:09'),
(387, 387, 'KUR-195', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Squad', 26.29300000, 89.83300000, '99107060686', 'Bhurungamari Rover Squad', NULL, 187000, 93.00, 187, 1850, 9300, 9400, 0, 0, 'Govt.', 1870.00, 'Yes', 'Dud Kumar River', 93.00, '2025-09-01 08:39:09'),
(388, 388, 'KUR-196', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Squad', 26.29400000, 89.83400000, '99107060687', 'Bhurungamari Red Cross Squad', NULL, 188000, 93.50, 188, 1860, 9350, 9450, 0, 0, 'Govt.', 1880.00, 'Yes', 'Dud Kumar River', 93.50, '2025-09-01 08:39:09'),
(389, 389, 'KUR-197', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Squad', 26.29500000, 89.83500000, '99107060688', 'Bhurungamari St. John Squad', NULL, 189000, 94.00, 189, 1870, 9400, 9500, 0, 0, 'Govt.', 1890.00, 'Yes', 'Dud Kumar River', 94.00, '2025-09-01 08:39:09'),
(390, 390, 'KUR-198', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Squad', 26.29600000, 89.83600000, '99107060689', 'Bhurungamari St. John Ambulance Squad', NULL, 190000, 94.50, 190, 1880, 9450, 9550, 0, 0, 'Govt.', 1900.00, 'Yes', 'Dud Kumar River', 94.50, '2025-09-01 08:39:09'),
(391, 391, 'KUR-199', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Center Squad', 26.29700000, 89.83700000, '99107060690', 'Bhurungamari St. John Ambulance Center Squad', NULL, 191000, 95.00, 191, 1890, 9500, 9600, 0, 0, 'Govt.', 1910.00, 'Yes', 'Dud Kumar River', 95.00, '2025-09-01 08:39:09'),
(392, 392, 'KUR-200', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment', 26.29800000, 89.83800000, '99107060691', 'Bhurungamari Red Crescent Detachment', NULL, 192000, 95.50, 192, 1900, 9550, 9650, 0, 0, 'Govt.', 1920.00, 'Yes', 'Dud Kumar River', 95.50, '2025-09-01 08:39:09'),
(393, 393, 'KUR-201', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment', 26.29900000, 89.83900000, '99107060692', 'Bhurungamari Scout Detachment', NULL, 193000, 96.00, 193, 1910, 9600, 9700, 0, 0, 'Govt.', 1930.00, 'Yes', 'Dud Kumar River', 96.00, '2025-09-01 08:39:09'),
(394, 394, 'KUR-202', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment', 26.30000000, 89.84000000, '99107060693', 'Bhurungamari Guide Detachment', NULL, 194000, 96.50, 194, 1920, 9650, 9750, 0, 0, 'Govt.', 1940.00, 'Yes', 'Dud Kumar River', 96.50, '2025-09-01 08:39:09'),
(395, 395, 'KUR-203', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment', 26.30100000, 89.84100000, '99107060694', 'Bhurungamari Cadet Detachment', NULL, 195000, 97.00, 195, 1930, 9700, 9800, 0, 0, 'Govt.', 1950.00, 'Yes', 'Dud Kumar River', 97.00, '2025-09-01 08:39:09'),
(396, 396, 'KUR-204', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment', 26.30200000, 89.84200000, '99107060695', 'Bhurungamari BNCC Detachment', NULL, 196000, 97.50, 196, 1940, 9750, 9850, 0, 0, 'Govt.', 1960.00, 'Yes', 'Dud Kumar River', 97.50, '2025-09-01 08:39:09'),
(397, 397, 'KUR-205', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment', 26.30300000, 89.84300000, '99107060696', 'Bhurungamari Rover Detachment', NULL, 197000, 98.00, 197, 1950, 9800, 9900, 0, 0, 'Govt.', 1970.00, 'Yes', 'Dud Kumar River', 98.00, '2025-09-01 08:39:09'),
(398, 398, 'KUR-206', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment', 26.30400000, 89.84400000, '99107060697', 'Bhurungamari Red Cross Detachment', NULL, 198000, 98.50, 198, 1960, 9850, 9950, 0, 0, 'Govt.', 1980.00, 'Yes', 'Dud Kumar River', 98.50, '2025-09-01 08:39:09'),
(399, 399, 'KUR-207', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment', 26.30500000, 89.84500000, '99107060698', 'Bhurungamari St. John Detachment', NULL, 199000, 99.00, 199, 1970, 9900, 10000, 0, 0, 'Govt.', 1990.00, 'Yes', 'Dud Kumar River', 99.00, '2025-09-01 08:39:09'),
(400, 400, 'KUR-208', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment', 26.30600000, 89.84600000, '99107060699', 'Bhurungamari St. John Ambulance Detachment', NULL, 200000, 99.50, 200, 1980, 9950, 10050, 0, 0, 'Govt.', 2000.00, 'Yes', 'Dud Kumar River', 99.50, '2025-09-01 08:39:09'),
(401, 401, 'KUR-209', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 2', 26.30700000, 89.84700000, '99107060700', 'Bhurungamari Red Crescent Detachment 2', NULL, 201000, 100.00, 201, 1990, 10000, 10100, 0, 0, 'Govt.', 2010.00, 'Yes', 'Dud Kumar River', 100.00, '2025-09-01 08:39:09'),
(402, 402, 'KUR-210', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 2', 26.30800000, 89.84800000, '99107060701', 'Bhurungamari Scout Detachment 2', NULL, 202000, 100.50, 202, 2000, 10050, 10150, 0, 0, 'Govt.', 2020.00, 'Yes', 'Dud Kumar River', 100.50, '2025-09-01 08:39:09'),
(403, 403, 'KUR-211', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 2', 26.30900000, 89.84900000, '99107060702', 'Bhurungamari Guide Detachment 2', NULL, 203000, 101.00, 203, 2010, 10100, 10200, 0, 0, 'Govt.', 2030.00, 'Yes', 'Dud Kumar River', 101.00, '2025-09-01 08:39:09'),
(404, 404, 'KUR-212', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 2', 26.31000000, 89.85000000, '99107060703', 'Bhurungamari Cadet Detachment 2', NULL, 204000, 101.50, 204, 2020, 10150, 10250, 0, 0, 'Govt.', 2040.00, 'Yes', 'Dud Kumar River', 101.50, '2025-09-01 08:39:09'),
(405, 405, 'KUR-213', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 2', 26.31100000, 89.85100000, '99107060704', 'Bhurungamari BNCC Detachment 2', NULL, 205000, 102.00, 205, 2030, 10200, 10300, 0, 0, 'Govt.', 2050.00, 'Yes', 'Dud Kumar River', 102.00, '2025-09-01 08:39:09'),
(406, 406, 'KUR-214', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 2', 26.31200000, 89.85200000, '99107060705', 'Bhurungamari Rover Detachment 2', NULL, 206000, 102.50, 206, 2040, 10250, 10350, 0, 0, 'Govt.', 2060.00, 'Yes', 'Dud Kumar River', 102.50, '2025-09-01 08:39:09'),
(407, 407, 'KUR-215', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 2', 26.31300000, 89.85300000, '99107060706', 'Bhurungamari Red Cross Detachment 2', NULL, 207000, 103.00, 207, 2050, 10300, 10400, 0, 0, 'Govt.', 2070.00, 'Yes', 'Dud Kumar River', 103.00, '2025-09-01 08:39:09'),
(408, 408, 'KUR-216', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 2', 26.31400000, 89.85400000, '99107060707', 'Bhurungamari St. John Detachment 2', NULL, 208000, 103.50, 208, 2060, 10350, 10450, 0, 0, 'Govt.', 2080.00, 'Yes', 'Dud Kumar River', 103.50, '2025-09-01 08:39:09'),
(409, 409, 'KUR-217', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 2', 26.31500000, 89.85500000, '99107060708', 'Bhurungamari St. John Ambulance Detachment 2', NULL, 209000, 104.00, 209, 2070, 10400, 10500, 0, 0, 'Govt.', 2090.00, 'Yes', 'Dud Kumar River', 104.00, '2025-09-01 08:39:09'),
(410, 410, 'KUR-218', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 3', 26.31600000, 89.85600000, '99107060709', 'Bhurungamari Red Crescent Detachment 3', NULL, 210000, 104.50, 210, 2080, 10450, 10550, 0, 0, 'Govt.', 2100.00, 'Yes', 'Dud Kumar River', 104.50, '2025-09-01 08:39:09'),
(411, 411, 'KUR-219', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 3', 26.31700000, 89.85700000, '99107060710', 'Bhurungamari Scout Detachment 3', NULL, 211000, 105.00, 211, 2090, 10500, 10600, 0, 0, 'Govt.', 2110.00, 'Yes', 'Dud Kumar River', 105.00, '2025-09-01 08:39:09'),
(412, 412, 'KUR-220', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 3', 26.31800000, 89.85800000, '99107060711', 'Bhurungamari Guide Detachment 3', NULL, 212000, 105.50, 212, 2100, 10550, 10650, 0, 0, 'Govt.', 2120.00, 'Yes', 'Dud Kumar River', 105.50, '2025-09-01 08:39:09'),
(413, 413, 'KUR-221', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 3', 26.31900000, 89.85900000, '99107060712', 'Bhurungamari Cadet Detachment 3', NULL, 213000, 106.00, 213, 2110, 10600, 10700, 0, 0, 'Govt.', 2130.00, 'Yes', 'Dud Kumar River', 106.00, '2025-09-01 08:39:09'),
(414, 414, 'KUR-222', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 3', 26.32000000, 89.86000000, '99107060713', 'Bhurungamari BNCC Detachment 3', NULL, 214000, 106.50, 214, 2120, 10650, 10750, 0, 0, 'Govt.', 2140.00, 'Yes', 'Dud Kumar River', 106.50, '2025-09-01 08:39:09'),
(415, 415, 'KUR-223', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 3', 26.32100000, 89.86100000, '99107060714', 'Bhurungamari Rover Detachment 3', NULL, 215000, 107.00, 215, 2130, 10700, 10800, 0, 0, 'Govt.', 2150.00, 'Yes', 'Dud Kumar River', 107.00, '2025-09-01 08:39:09'),
(416, 416, 'KUR-224', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 3', 26.32200000, 89.86200000, '99107060715', 'Bhurungamari Red Cross Detachment 3', NULL, 216000, 107.50, 216, 2140, 10750, 10850, 0, 0, 'Govt.', 2160.00, 'Yes', 'Dud Kumar River', 107.50, '2025-09-01 08:39:09'),
(417, 417, 'KUR-225', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 3', 26.32300000, 89.86300000, '99107060716', 'Bhurungamari St. John Detachment 3', NULL, 217000, 108.00, 217, 2150, 10800, 10900, 0, 0, 'Govt.', 2170.00, 'Yes', 'Dud Kumar River', 108.00, '2025-09-01 08:39:09'),
(418, 418, 'KUR-226', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 3', 26.32400000, 89.86400000, '99107060717', 'Bhurungamari St. John Ambulance Detachment 3', NULL, 218000, 108.50, 218, 2160, 10850, 10950, 0, 0, 'Govt.', 2180.00, 'Yes', 'Dud Kumar River', 108.50, '2025-09-01 08:39:09'),
(419, 419, 'KUR-227', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 4', 26.32500000, 89.86500000, '99107060718', 'Bhurungamari Red Crescent Detachment 4', NULL, 219000, 109.00, 219, 2170, 10900, 11000, 0, 0, 'Govt.', 2190.00, 'Yes', 'Dud Kumar River', 109.00, '2025-09-01 08:39:09'),
(420, 420, 'KUR-228', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 4', 26.32600000, 89.86600000, '99107060719', 'Bhurungamari Scout Detachment 4', NULL, 220000, 109.50, 220, 2180, 10950, 11050, 0, 0, 'Govt.', 2200.00, 'Yes', 'Dud Kumar River', 109.50, '2025-09-01 08:39:09'),
(421, 421, 'KUR-229', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 4', 26.32700000, 89.86700000, '99107060720', 'Bhurungamari Guide Detachment 4', NULL, 221000, 110.00, 221, 2190, 11000, 11100, 0, 0, 'Govt.', 2210.00, 'Yes', 'Dud Kumar River', 110.00, '2025-09-01 08:39:09'),
(422, 422, 'KUR-230', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 4', 26.32800000, 89.86800000, '99107060721', 'Bhurungamari Cadet Detachment 4', NULL, 222000, 110.50, 222, 2200, 11050, 11150, 0, 0, 'Govt.', 2220.00, 'Yes', 'Dud Kumar River', 110.50, '2025-09-01 08:39:09'),
(423, 423, 'KUR-231', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 4', 26.32900000, 89.86900000, '99107060722', 'Bhurungamari BNCC Detachment 4', NULL, 223000, 111.00, 223, 2210, 11100, 11200, 0, 0, 'Govt.', 2230.00, 'Yes', 'Dud Kumar River', 111.00, '2025-09-01 08:39:09'),
(424, 424, 'KUR-232', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 4', 26.33000000, 89.87000000, '99107060723', 'Bhurungamari Rover Detachment 4', NULL, 224000, 111.50, 224, 2220, 11150, 11250, 0, 0, 'Govt.', 2240.00, 'Yes', 'Dud Kumar River', 111.50, '2025-09-01 08:39:09'),
(425, 425, 'KUR-233', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 4', 26.33100000, 89.87100000, '99107060724', 'Bhurungamari Red Cross Detachment 4', NULL, 225000, 112.00, 225, 2230, 11200, 11300, 0, 0, 'Govt.', 2250.00, 'Yes', 'Dud Kumar River', 112.00, '2025-09-01 08:39:09'),
(426, 426, 'KUR-234', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 4', 26.33200000, 89.87200000, '99107060725', 'Bhurungamari St. John Detachment 4', NULL, 226000, 112.50, 226, 2240, 11250, 11350, 0, 0, 'Govt.', 2260.00, 'Yes', 'Dud Kumar River', 112.50, '2025-09-01 08:39:09'),
(427, 427, 'KUR-235', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 4', 26.33300000, 89.87300000, '99107060726', 'Bhurungamari St. John Ambulance Detachment 4', NULL, 227000, 113.00, 227, 2250, 11300, 11400, 0, 0, 'Govt.', 2270.00, 'Yes', 'Dud Kumar River', 113.00, '2025-09-01 08:39:09'),
(428, 428, 'KUR-236', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 5', 26.33400000, 89.87400000, '99107060727', 'Bhurungamari Red Crescent Detachment 5', NULL, 228000, 113.50, 228, 2260, 11350, 11450, 0, 0, 'Govt.', 2280.00, 'Yes', 'Dud Kumar River', 113.50, '2025-09-01 08:39:09'),
(429, 429, 'KUR-237', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 5', 26.33500000, 89.87500000, '99107060728', 'Bhurungamari Scout Detachment 5', NULL, 229000, 114.00, 229, 2270, 11400, 11500, 0, 0, 'Govt.', 2290.00, 'Yes', 'Dud Kumar River', 114.00, '2025-09-01 08:39:09'),
(430, 430, 'KUR-238', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 5', 26.33600000, 89.87600000, '99107060729', 'Bhurungamari Guide Detachment 5', NULL, 230000, 114.50, 230, 2280, 11450, 11550, 0, 0, 'Govt.', 2300.00, 'Yes', 'Dud Kumar River', 114.50, '2025-09-01 08:39:09'),
(431, 431, 'KUR-239', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 5', 26.33700000, 89.87700000, '99107060730', 'Bhurungamari Cadet Detachment 5', NULL, 231000, 115.00, 231, 2290, 11500, 11600, 0, 0, 'Govt.', 2310.00, 'Yes', 'Dud Kumar River', 115.00, '2025-09-01 08:39:09'),
(432, 432, 'KUR-240', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 5', 26.33800000, 89.87800000, '99107060731', 'Bhurungamari BNCC Detachment 5', NULL, 232000, 115.50, 232, 2300, 11550, 11650, 0, 0, 'Govt.', 2320.00, 'Yes', 'Dud Kumar River', 115.50, '2025-09-01 08:39:09'),
(433, 433, 'KUR-241', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 5', 26.33900000, 89.87900000, '99107060732', 'Bhurungamari Rover Detachment 5', NULL, 233000, 116.00, 233, 2310, 11600, 11700, 0, 0, 'Govt.', 2330.00, 'Yes', 'Dud Kumar River', 116.00, '2025-09-01 08:39:09'),
(434, 434, 'KUR-242', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 5', 26.34000000, 89.88000000, '99107060733', 'Bhurungamari Red Cross Detachment 5', NULL, 234000, 116.50, 234, 2320, 11650, 11750, 0, 0, 'Govt.', 2340.00, 'Yes', 'Dud Kumar River', 116.50, '2025-09-01 08:39:09'),
(435, 435, 'KUR-243', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 5', 26.34100000, 89.88100000, '99107060734', 'Bhurungamari St. John Detachment 5', NULL, 235000, 117.00, 235, 2330, 11700, 11800, 0, 0, 'Govt.', 2350.00, 'Yes', 'Dud Kumar River', 117.00, '2025-09-01 08:39:09'),
(436, 436, 'KUR-244', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 5', 26.34200000, 89.88200000, '99107060735', 'Bhurungamari St. John Ambulance Detachment 5', NULL, 236000, 117.50, 236, 2340, 11750, 11850, 0, 0, 'Govt.', 2360.00, 'Yes', 'Dud Kumar River', 117.50, '2025-09-01 08:39:09'),
(437, 437, 'KUR-245', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 6', 26.34300000, 89.88300000, '99107060736', 'Bhurungamari Red Crescent Detachment 6', NULL, 237000, 118.00, 237, 2350, 11800, 11900, 0, 0, 'Govt.', 2370.00, 'Yes', 'Dud Kumar River', 118.00, '2025-09-01 08:39:09'),
(438, 438, 'KUR-246', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 6', 26.34400000, 89.88400000, '99107060737', 'Bhurungamari Scout Detachment 6', NULL, 238000, 118.50, 238, 2360, 11850, 11950, 0, 0, 'Govt.', 2380.00, 'Yes', 'Dud Kumar River', 118.50, '2025-09-01 08:39:09'),
(439, 439, 'KUR-247', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 6', 26.34500000, 89.88500000, '99107060738', 'Bhurungamari Guide Detachment 6', NULL, 239000, 119.00, 239, 2370, 11900, 12000, 0, 0, 'Govt.', 2390.00, 'Yes', 'Dud Kumar River', 119.00, '2025-09-01 08:39:09'),
(440, 440, 'KUR-248', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 6', 26.34600000, 89.88600000, '99107060739', 'Bhurungamari Cadet Detachment 6', NULL, 240000, 119.50, 240, 2380, 11950, 12050, 0, 0, 'Govt.', 2400.00, 'Yes', 'Dud Kumar River', 119.50, '2025-09-01 08:39:09'),
(441, 441, 'KUR-249', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 6', 26.34700000, 89.88700000, '99107060740', 'Bhurungamari BNCC Detachment 6', NULL, 241000, 120.00, 241, 2390, 12000, 12100, 0, 0, 'Govt.', 2410.00, 'Yes', 'Dud Kumar River', 120.00, '2025-09-01 08:39:09'),
(442, 442, 'KUR-250', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 6', 26.34800000, 89.88800000, '99107060741', 'Bhurungamari Rover Detachment 6', NULL, 242000, 120.50, 242, 2400, 12050, 12150, 0, 0, 'Govt.', 2420.00, 'Yes', 'Dud Kumar River', 120.50, '2025-09-01 08:39:09'),
(443, 443, 'KUR-251', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 6', 26.34900000, 89.88900000, '99107060742', 'Bhurungamari Red Cross Detachment 6', NULL, 243000, 121.00, 243, 2410, 12100, 12200, 0, 0, 'Govt.', 2430.00, 'Yes', 'Dud Kumar River', 121.00, '2025-09-01 08:39:09'),
(444, 444, 'KUR-252', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 6', 26.35000000, 89.89000000, '99107060743', 'Bhurungamari St. John Detachment 6', NULL, 244000, 121.50, 244, 2420, 12150, 12250, 0, 0, 'Govt.', 2440.00, 'Yes', 'Dud Kumar River', 121.50, '2025-09-01 08:39:09'),
(445, 445, 'KUR-253', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 6', 26.35100000, 89.89100000, '99107060744', 'Bhurungamari St. John Ambulance Detachment 6', NULL, 245000, 122.00, 245, 2430, 12200, 12300, 0, 0, 'Govt.', 2450.00, 'Yes', 'Dud Kumar River', 122.00, '2025-09-01 08:39:09'),
(446, 446, 'KUR-254', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 7', 26.35200000, 89.89200000, '99107060745', 'Bhurungamari Red Crescent Detachment 7', NULL, 246000, 122.50, 246, 2440, 12250, 12350, 0, 0, 'Govt.', 2460.00, 'Yes', 'Dud Kumar River', 122.50, '2025-09-01 08:39:09'),
(447, 447, 'KUR-255', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 7', 26.35300000, 89.89300000, '99107060746', 'Bhurungamari Scout Detachment 7', NULL, 247000, 123.00, 247, 2450, 12300, 12400, 0, 0, 'Govt.', 2470.00, 'Yes', 'Dud Kumar River', 123.00, '2025-09-01 08:39:09'),
(448, 448, 'KUR-256', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 7', 26.35400000, 89.89400000, '99107060747', 'Bhurungamari Guide Detachment 7', NULL, 248000, 123.50, 248, 2460, 12350, 12450, 0, 0, 'Govt.', 2480.00, 'Yes', 'Dud Kumar River', 123.50, '2025-09-01 08:39:09'),
(449, 449, 'KUR-257', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 7', 26.35500000, 89.89500000, '99107060748', 'Bhurungamari Cadet Detachment 7', NULL, 249000, 124.00, 249, 2470, 12400, 12500, 0, 0, 'Govt.', 2490.00, 'Yes', 'Dud Kumar River', 124.00, '2025-09-01 08:39:09'),
(450, 450, 'KUR-258', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 7', 26.35600000, 89.89600000, '99107060749', 'Bhurungamari BNCC Detachment 7', NULL, 250000, 124.50, 250, 2480, 12450, 12550, 0, 0, 'Govt.', 2500.00, 'Yes', 'Dud Kumar River', 124.50, '2025-09-01 08:39:09'),
(451, 451, 'KUR-259', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 7', 26.35700000, 89.89700000, '99107060750', 'Bhurungamari Rover Detachment 7', NULL, 251000, 125.00, 251, 2490, 12500, 12600, 0, 0, 'Govt.', 2510.00, 'Yes', 'Dud Kumar River', 125.00, '2025-09-01 08:39:09'),
(452, 452, 'KUR-260', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 7', 26.35800000, 89.89800000, '99107060751', 'Bhurungamari Red Cross Detachment 7', NULL, 252000, 125.50, 252, 2500, 12550, 12650, 0, 0, 'Govt.', 2520.00, 'Yes', 'Dud Kumar River', 125.50, '2025-09-01 08:39:09'),
(453, 453, 'KUR-261', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 7', 26.35900000, 89.89900000, '99107060752', 'Bhurungamari St. John Detachment 7', NULL, 253000, 126.00, 253, 2510, 12600, 12700, 0, 0, 'Govt.', 2530.00, 'Yes', 'Dud Kumar River', 126.00, '2025-09-01 08:39:09'),
(454, 454, 'KUR-262', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 7', 26.36000000, 89.90000000, '99107060753', 'Bhurungamari St. John Ambulance Detachment 7', NULL, 254000, 126.50, 254, 2520, 12650, 12750, 0, 0, 'Govt.', 2540.00, 'Yes', 'Dud Kumar River', 126.50, '2025-09-01 08:39:09'),
(455, 455, 'KUR-263', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 8', 26.36100000, 89.90100000, '99107060754', 'Bhurungamari Red Crescent Detachment 8', NULL, 255000, 127.00, 255, 2530, 12700, 12800, 0, 0, 'Govt.', 2550.00, 'Yes', 'Dud Kumar River', 127.00, '2025-09-01 08:39:09'),
(456, 456, 'KUR-264', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 8', 26.36200000, 89.90200000, '99107060755', 'Bhurungamari Scout Detachment 8', NULL, 256000, 127.50, 256, 2540, 12750, 12850, 0, 0, 'Govt.', 2560.00, 'Yes', 'Dud Kumar River', 127.50, '2025-09-01 08:39:09'),
(457, 457, 'KUR-265', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 8', 26.36300000, 89.90300000, '99107060756', 'Bhurungamari Guide Detachment 8', NULL, 257000, 128.00, 257, 2550, 12800, 12900, 0, 0, 'Govt.', 2570.00, 'Yes', 'Dud Kumar River', 128.00, '2025-09-01 08:39:09'),
(458, 458, 'KUR-266', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 8', 26.36400000, 89.90400000, '99107060757', 'Bhurungamari Cadet Detachment 8', NULL, 258000, 128.50, 258, 2560, 12850, 12950, 0, 0, 'Govt.', 2580.00, 'Yes', 'Dud Kumar River', 128.50, '2025-09-01 08:39:09'),
(459, 459, 'KUR-267', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 8', 26.36500000, 89.90500000, '99107060758', 'Bhurungamari BNCC Detachment 8', NULL, 259000, 129.00, 259, 2570, 12900, 13000, 0, 0, 'Govt.', 2590.00, 'Yes', 'Dud Kumar River', 129.00, '2025-09-01 08:39:09'),
(460, 460, 'KUR-268', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 8', 26.36600000, 89.90600000, '99107060759', 'Bhurungamari Rover Detachment 8', NULL, 260000, 129.50, 260, 2580, 12950, 13050, 0, 0, 'Govt.', 2600.00, 'Yes', 'Dud Kumar River', 129.50, '2025-09-01 08:39:09'),
(461, 461, 'KUR-269', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 8', 26.36700000, 89.90700000, '99107060760', 'Bhurungamari Red Cross Detachment 8', NULL, 261000, 130.00, 261, 2590, 13000, 13100, 0, 0, 'Govt.', 2610.00, 'Yes', 'Dud Kumar River', 130.00, '2025-09-01 08:39:09'),
(462, 462, 'KUR-270', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 8', 26.36800000, 89.90800000, '99107060761', 'Bhurungamari St. John Detachment 8', NULL, 262000, 130.50, 262, 2600, 13050, 13150, 0, 0, 'Govt.', 2620.00, 'Yes', 'Dud Kumar River', 130.50, '2025-09-01 08:39:09'),
(463, 463, 'KUR-271', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 8', 26.36900000, 89.90900000, '99107060762', 'Bhurungamari St. John Ambulance Detachment 8', NULL, 263000, 131.00, 263, 2610, 13100, 13200, 0, 0, 'Govt.', 2630.00, 'Yes', 'Dud Kumar River', 131.00, '2025-09-01 08:39:09'),
(464, 464, 'KUR-272', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 9', 26.37000000, 89.91000000, '99107060763', 'Bhurungamari Red Crescent Detachment 9', NULL, 264000, 131.50, 264, 2620, 13150, 13250, 0, 0, 'Govt.', 2640.00, 'Yes', 'Dud Kumar River', 131.50, '2025-09-01 08:39:09'),
(465, 465, 'KUR-273', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 9', 26.37100000, 89.91100000, '99107060764', 'Bhurungamari Scout Detachment 9', NULL, 265000, 132.00, 265, 2630, 13200, 13300, 0, 0, 'Govt.', 2650.00, 'Yes', 'Dud Kumar River', 132.00, '2025-09-01 08:39:09'),
(466, 466, 'KUR-274', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 9', 26.37200000, 89.91200000, '99107060765', 'Bhurungamari Guide Detachment 9', NULL, 266000, 132.50, 266, 2640, 13250, 13350, 0, 0, 'Govt.', 2660.00, 'Yes', 'Dud Kumar River', 132.50, '2025-09-01 08:39:09'),
(467, 467, 'KUR-275', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 9', 26.37300000, 89.91300000, '99107060766', 'Bhurungamari Cadet Detachment 9', NULL, 267000, 133.00, 267, 2650, 13300, 13400, 0, 0, 'Govt.', 2670.00, 'Yes', 'Dud Kumar River', 133.00, '2025-09-01 08:39:09'),
(468, 468, 'KUR-276', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 9', 26.37400000, 89.91400000, '99107060767', 'Bhurungamari BNCC Detachment 9', NULL, 268000, 133.50, 268, 2660, 13350, 13450, 0, 0, 'Govt.', 2680.00, 'Yes', 'Dud Kumar River', 133.50, '2025-09-01 08:39:09'),
(469, 469, 'KUR-277', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 9', 26.37500000, 89.91500000, '99107060768', 'Bhurungamari Rover Detachment 9', NULL, 269000, 134.00, 269, 2670, 13400, 13500, 0, 0, 'Govt.', 2690.00, 'Yes', 'Dud Kumar River', 134.00, '2025-09-01 08:39:09'),
(470, 470, 'KUR-278', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 9', 26.37600000, 89.91600000, '99107060769', 'Bhurungamari Red Cross Detachment 9', NULL, 270000, 134.50, 270, 2680, 13450, 13550, 0, 0, 'Govt.', 2700.00, 'Yes', 'Dud Kumar River', 134.50, '2025-09-01 08:39:09'),
(471, 471, 'KUR-279', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 9', 26.37700000, 89.91700000, '99107060770', 'Bhurungamari St. John Detachment 9', NULL, 271000, 135.00, 271, 2690, 13500, 13600, 0, 0, 'Govt.', 2710.00, 'Yes', 'Dud Kumar River', 135.00, '2025-09-01 08:39:09'),
(472, 472, 'KUR-280', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 9', 26.37800000, 89.91800000, '99107060771', 'Bhurungamari St. John Ambulance Detachment 9', NULL, 272000, 135.50, 272, 2700, 13550, 13650, 0, 0, 'Govt.', 2720.00, 'Yes', 'Dud Kumar River', 135.50, '2025-09-01 08:39:09'),
(473, 473, 'KUR-281', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 10', 26.37900000, 89.91900000, '99107060772', 'Bhurungamari Red Crescent Detachment 10', NULL, 273000, 136.00, 273, 2710, 13600, 13700, 0, 0, 'Govt.', 2730.00, 'Yes', 'Dud Kumar River', 136.00, '2025-09-01 08:39:09'),
(474, 474, 'KUR-282', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 10', 26.38000000, 89.92000000, '99107060773', 'Bhurungamari Scout Detachment 10', NULL, 274000, 136.50, 274, 2720, 13650, 13750, 0, 0, 'Govt.', 2740.00, 'Yes', 'Dud Kumar River', 136.50, '2025-09-01 08:39:09'),
(475, 475, 'KUR-283', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 10', 26.38100000, 89.92100000, '99107060774', 'Bhurungamari Guide Detachment 10', NULL, 275000, 137.00, 275, 2730, 13700, 13800, 0, 0, 'Govt.', 2750.00, 'Yes', 'Dud Kumar River', 137.00, '2025-09-01 08:39:09'),
(476, 476, 'KUR-284', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 10', 26.38200000, 89.92200000, '99107060775', 'Bhurungamari Cadet Detachment 10', NULL, 276000, 137.50, 276, 2740, 13750, 13850, 0, 0, 'Govt.', 2760.00, 'Yes', 'Dud Kumar River', 137.50, '2025-09-01 08:39:09'),
(477, 477, 'KUR-285', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 10', 26.38300000, 89.92300000, '99107060776', 'Bhurungamari BNCC Detachment 10', NULL, 277000, 138.00, 277, 2750, 13800, 13900, 0, 0, 'Govt.', 2770.00, 'Yes', 'Dud Kumar River', 138.00, '2025-09-01 08:39:09'),
(478, 478, 'KUR-286', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 10', 26.38400000, 89.92400000, '99107060777', 'Bhurungamari Rover Detachment 10', NULL, 278000, 138.50, 278, 2760, 13850, 13950, 0, 0, 'Govt.', 2780.00, 'Yes', 'Dud Kumar River', 138.50, '2025-09-01 08:39:09'),
(479, 479, 'KUR-287', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 10', 26.38500000, 89.92500000, '99107060778', 'Bhurungamari Red Cross Detachment 10', NULL, 279000, 139.00, 279, 2770, 13900, 14000, 0, 0, 'Govt.', 2790.00, 'Yes', 'Dud Kumar River', 139.00, '2025-09-01 08:39:09'),
(480, 480, 'KUR-288', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 10', 26.38600000, 89.92600000, '99107060779', 'Bhurungamari St. John Detachment 10', NULL, 280000, 139.50, 280, 2780, 13950, 14050, 0, 0, 'Govt.', 2800.00, 'Yes', 'Dud Kumar River', 139.50, '2025-09-01 08:39:09'),
(481, 481, 'KUR-289', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 10', 26.38700000, 89.92700000, '99107060780', 'Bhurungamari St. John Ambulance Detachment 10', NULL, 281000, 140.00, 281, 2790, 14000, 14100, 0, 0, 'Govt.', 2810.00, 'Yes', 'Dud Kumar River', 140.00, '2025-09-01 08:39:09'),
(482, 482, 'KUR-290', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 11', 26.38800000, 89.92800000, '99107060781', 'Bhurungamari Red Crescent Detachment 11', NULL, 282000, 140.50, 282, 2800, 14050, 14150, 0, 0, 'Govt.', 2820.00, 'Yes', 'Dud Kumar River', 140.50, '2025-09-01 08:39:09'),
(483, 483, 'KUR-291', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 11', 26.38900000, 89.92900000, '99107060782', 'Bhurungamari Scout Detachment 11', NULL, 283000, 141.00, 283, 2810, 14100, 14200, 0, 0, 'Govt.', 2830.00, 'Yes', 'Dud Kumar River', 141.00, '2025-09-01 08:39:09'),
(484, 484, 'KUR-292', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 11', 26.39000000, 89.93000000, '99107060783', 'Bhurungamari Guide Detachment 11', NULL, 284000, 141.50, 284, 2820, 14150, 14250, 0, 0, 'Govt.', 2840.00, 'Yes', 'Dud Kumar River', 141.50, '2025-09-01 08:39:09'),
(485, 485, 'KUR-293', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 11', 26.39100000, 89.93100000, '99107060784', 'Bhurungamari Cadet Detachment 11', NULL, 285000, 142.00, 285, 2830, 14200, 14300, 0, 0, 'Govt.', 2850.00, 'Yes', 'Dud Kumar River', 142.00, '2025-09-01 08:39:09'),
(486, 486, 'KUR-294', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 11', 26.39200000, 89.93200000, '99107060785', 'Bhurungamari BNCC Detachment 11', NULL, 286000, 142.50, 286, 2840, 14250, 14350, 0, 0, 'Govt.', 2860.00, 'Yes', 'Dud Kumar River', 142.50, '2025-09-01 08:39:09'),
(487, 487, 'KUR-295', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 11', 26.39300000, 89.93300000, '99107060786', 'Bhurungamari Rover Detachment 11', NULL, 287000, 143.00, 287, 2850, 14300, 14400, 0, 0, 'Govt.', 2870.00, 'Yes', 'Dud Kumar River', 143.00, '2025-09-01 08:39:09'),
(488, 488, 'KUR-296', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 11', 26.39400000, 89.93400000, '99107060787', 'Bhurungamari Red Cross Detachment 11', NULL, 288000, 143.50, 288, 2860, 14350, 14450, 0, 0, 'Govt.', 2880.00, 'Yes', 'Dud Kumar River', 143.50, '2025-09-01 08:39:09'),
(489, 489, 'KUR-297', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 11', 26.39500000, 89.93500000, '99107060788', 'Bhurungamari St. John Detachment 11', NULL, 289000, 144.00, 289, 2870, 14400, 14500, 0, 0, 'Govt.', 2890.00, 'Yes', 'Dud Kumar River', 144.00, '2025-09-01 08:39:09'),
(490, 490, 'KUR-298', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 11', 26.39600000, 89.93600000, '99107060789', 'Bhurungamari St. John Ambulance Detachment 11', NULL, 290000, 144.50, 290, 2880, 14450, 14550, 0, 0, 'Govt.', 2900.00, 'Yes', 'Dud Kumar River', 144.50, '2025-09-01 08:39:09'),
(491, 491, 'KUR-299', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 12', 26.39700000, 89.93700000, '99107060790', 'Bhurungamari Red Crescent Detachment 12', NULL, 291000, 145.00, 291, 2890, 14500, 14600, 0, 0, 'Govt.', 2910.00, 'Yes', 'Dud Kumar River', 145.00, '2025-09-01 08:39:09'),
(492, 492, 'KUR-300', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Scout Detachment 12', 26.39800000, 89.93800000, '99107060791', 'Bhurungamari Scout Detachment 12', NULL, 292000, 145.50, 292, 2900, 14550, 14650, 0, 0, 'Govt.', 2920.00, 'Yes', 'Dud Kumar River', 145.50, '2025-09-01 08:39:09'),
(493, 493, 'KUR-301', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Guide Detachment 12', 26.39900000, 89.93900000, '99107060792', 'Bhurungamari Guide Detachment 12', NULL, 293000, 146.00, 293, 2910, 14600, 14700, 0, 0, 'Govt.', 2930.00, 'Yes', 'Dud Kumar River', 146.00, '2025-09-01 08:39:09'),
(494, 494, 'KUR-302', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Cadet Detachment 12', 26.40000000, 89.94000000, '99107060793', 'Bhurungamari Cadet Detachment 12', NULL, 294000, 146.50, 294, 2920, 14650, 14750, 0, 0, 'Govt.', 2940.00, 'Yes', 'Dud Kumar River', 146.50, '2025-09-01 08:39:09'),
(495, 495, 'KUR-303', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari BNCC Detachment 12', 26.40100000, 89.94100000, '99107060794', 'Bhurungamari BNCC Detachment 12', NULL, 295000, 147.00, 295, 2930, 14700, 14800, 0, 0, 'Govt.', 2950.00, 'Yes', 'Dud Kumar River', 147.00, '2025-09-01 08:39:09'),
(496, 496, 'KUR-304', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Rover Detachment 12', 26.40200000, 89.94200000, '99107060795', 'Bhurungamari Rover Detachment 12', NULL, 296000, 147.50, 296, 2940, 14750, 14850, 0, 0, 'Govt.', 2960.00, 'Yes', 'Dud Kumar River', 147.50, '2025-09-01 08:39:09'),
(497, 497, 'KUR-305', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Cross Detachment 12', 26.40300000, 89.94300000, '99107060796', 'Bhurungamari Red Cross Detachment 12', NULL, 297000, 148.00, 297, 2950, 14800, 14900, 0, 0, 'Govt.', 2970.00, 'Yes', 'Dud Kumar River', 148.00, '2025-09-01 08:39:09'),
(498, 498, 'KUR-306', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Detachment 12', 26.40400000, 89.94400000, '99107060797', 'Bhurungamari St. John Detachment 12', NULL, 298000, 148.50, 298, 2960, 14850, 14950, 0, 0, 'Govt.', 2980.00, 'Yes', 'Dud Kumar River', 148.50, '2025-09-01 08:39:09'),
(499, 499, 'KUR-307', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari St. John Ambulance Detachment 12', 26.40500000, 89.94500000, '99107060798', 'Bhurungamari St. John Ambulance Detachment 12', NULL, 299000, 149.00, 299, 2970, 14900, 15000, 0, 0, 'Govt.', 2990.00, 'Yes', 'Dud Kumar River', 149.00, '2025-09-01 08:39:09'),
(500, 500, 'KUR-308', 'Kurigram', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari', 'Bhurungamari Red Crescent Detachment 13', 26.40600000, 89.94600000, '99107060799', 'Bhurungamari Red Crescent Detachment 13', NULL, 300000, 149.50, 300, 2980, 14950, 15050, 0, 0, 'Govt.', 3000.00, 'Yes', 'Dud Kumar River', 149.50, '2025-09-01 08:39:09');

-- --------------------------------------------------------

--
-- Table structure for table `major_tasks`
--

CREATE TABLE `major_tasks` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `major_tasks`
--

INSERT INTO `major_tasks` (`id`, `title`, `created_at`, `updated_at`) VALUES
(1, 'Preparation of Building Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(2, 'Preparation of Road Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(3, 'Shelter Site Improvement', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(4, 'Site Handover to Contractor', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(5, 'Initial Work', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(6, 'Sub Structure', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(7, 'Super Structure Works - GF (Ensure QA tests are performed)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(8, 'Super Structure Works - FF (Ensure QA tests are performed)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(9, 'Super Structure Works - SF (Ensure QA tests are performed)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(10, 'Super Structure Works -- Roof (Ensure QA tests are performed)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(11, 'Concrete Works Others', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(12, 'Finishing Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(13, 'Electrical Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(14, 'Plumbing Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(15, 'Furniture Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(16, 'Road Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(17, 'Lab Test for Building Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(18, 'Lab Test for Road Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(19, 'River Training', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(20, 'Social Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(21, 'Environmental Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(22, 'No Work at Site', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(23, 'Existing Shelter Repair Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(24, 'Materials', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(25, 'File Complaints', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(26, 'RIVER General Meeting', '2025-09-02 04:36:45', '2025-09-02 04:36:45');

-- --------------------------------------------------------

--
-- Table structure for table `organization`
--

CREATE TABLE `organization` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `organization`
--

INSERT INTO `organization` (`id`, `name`) VALUES
(1, 'ACE');

-- --------------------------------------------------------

--
-- Table structure for table `photos`
--

CREATE TABLE `photos` (
  `photo_id` int(11) NOT NULL,
  `submission_id` int(11) DEFAULT NULL,
  `photo_path` varchar(255) NOT NULL,
  `comment` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `submission`
--

CREATE TABLE `submission` (
  `id` int(11) NOT NULL,
  `shelter` varchar(255) DEFAULT NULL,
  `datetime` datetime DEFAULT NULL,
  `status` varchar(255) DEFAULT NULL,
  `major_task_id` int(11) DEFAULT NULL,
  `field_comments_engineer` text DEFAULT NULL,
  `gps` varchar(100) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL,
  `feedbacks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `submission_subtasks`
--

CREATE TABLE `submission_subtasks` (
  `id` int(11) NOT NULL,
  `submission_id` int(11) DEFAULT NULL,
  `sub_task_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sub_tasks`
--

CREATE TABLE `sub_tasks` (
  `id` int(11) NOT NULL,
  `major_task_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sub_tasks`
--

INSERT INTO `sub_tasks` (`id`, `major_task_id`, `title`, `created_at`, `updated_at`) VALUES
(1, 1, 'Existing Site Scenario', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(2, 1, 'Site of Proposed Flood Shelter', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(3, 1, 'Building or Objects to be dismantled', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(4, 1, 'Connecting Road', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(5, 1, 'Location of Temporary Tin Shed School', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(6, 1, 'Location of Labor Shed with Toilet', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(7, 1, 'Location of Materials Store Room', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(8, 1, 'Location of site Office with Toilet', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(9, 1, 'Sub soil Investigation Pictures', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(10, 2, 'Existing Site Scenario with Start and end', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(11, 2, 'Location of U-Drains/Culverts', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(12, 2, 'Location of Ponds/Khals Low land adjacent to road with palasiding work', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(13, 2, 'Line Diagram of Road Katcha or Pacca with chainage', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(14, 2, 'Existing Tree or other obstruction with in Right of way of road', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(15, 2, 'Possibility to Construct culverts as per', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(16, 3, 'Pre -- Survey', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(17, 3, 'Post -- Survey', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(18, 3, 'Palisading', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(19, 3, 'Brick guide wall', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(20, 4, 'No obstacle - Work can start immediately', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(21, 4, 'Minor obstacle - (Provide details in Comments)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(22, 4, 'Major obstacle - (Provide details in Comments)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(23, 5, 'Initial Work -- Tube well, Toilets, Signboard, Safety Signs, Fencing and Demolition', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(24, 5, 'Earth excavation and Pile Head breaking', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(25, 5, 'Development as per EGL and FGL with boundary', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(26, 5, 'Initial Work - Labor Shed, Temporary School, Materials Shed and Site Office', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(27, 5, 'Providing Layout / Setting Out / Pile Points', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(28, 6, 'Pre -- Cast Pile', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(29, 6, 'Piling Works -- Boring, Washing and Casting', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(30, 6, 'Pile Integrity Tests', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(31, 6, 'Pile Load Tests', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(32, 6, 'Mass Concrete / CC under the pile cap', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(33, 6, 'Shuttering, Laying Reinforcement - Pile Cap and Bracing Beam', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(34, 6, 'Concreting- Pile Cap and Bracing Beam', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(35, 6, 'Curing Work (28 days) - Pile Cap and Bracing Beam', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(36, 6, 'Shuttering, Laying Reinforcements - Pedestal Columns & Grade Beams', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(37, 6, 'Concreting- Pedestal Columns and Grade Beams', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(38, 6, 'Curing Work (28 days) - Pedestal Columns and Grade Beams', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(39, 6, 'Shuttering, Laying Reinforcements -- Underground Water Tank', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(40, 6, 'Concreting -- Underground Water Tank', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(41, 6, 'Curing Work (28 days) -- Underground Water Tank', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(42, 6, 'Earth / Sand filling', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(43, 6, 'Compaction', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(44, 7, 'Shuttering, Laying Reinforcements and electrical conduits - GF Columns - 1st Lift, Stair and Ramp', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(45, 7, 'Concreting - GF Columns - 1st Lift, Stair and Ramp', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(46, 7, 'Curing Work (28 days) - GF Columns - 1st Lift, Stair and Ramp', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(47, 7, 'Shuttering, Laying Reinforcements and electrical conduits - GF Columns -2nd Lift, Stair and Ramp', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(48, 7, 'Concreting- GF Columns -2nd Lift, Stair and Ramp', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(49, 7, 'Curing Work (28 days) - GF Columns -2nd Lift, Stair and Ramp', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(50, 7, 'Shuttering, Laying Reinforcements and electrical conduits - GF -- Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(51, 7, 'Concreting- GF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(52, 7, 'Curing Work (28 days) - GF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(53, 8, 'Shuttering, Laying Reinforcements and electrical conduits - 1st Floor Columns - 1st Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(54, 8, 'Concreting- 1st Floor Columns - 1st Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(55, 8, 'Curing Work (28 days) - 1st Floor Columns - 1st Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(56, 8, 'Shuttering, Laying Reinforcements and electrical conduits - 1st Floor Columns - 2nd Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(57, 8, 'Concreting- 1st Floor Columns - 2nd Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(58, 8, 'Curing Work (28 days) - 1st Floor Columns - 2nd Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(59, 8, 'Shuttering, Laying Reinforcements and electrical conduits - FF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(60, 8, 'Concreting- FF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(61, 8, 'Curing Work (28 days) - FF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(62, 9, 'Shuttering, Laying Reinforcements and electrical conduits -- SF Columns - 1st Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(63, 9, 'Concreting- SF Columns - 1st Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(64, 9, 'Curing Work (28 days) -- SF Columns - 1st Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(65, 9, 'Shuttering, Laying Reinforcements and electrical conduits - SF Columns - 2nd Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(66, 9, 'Concreting- SF Columns - 2nd Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(67, 9, 'Curing Work (28 days) -- SF Columns - 2nd Lift and Stair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(68, 9, 'Shuttering, Laying Reinforcements and electrical conduits -- SF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(69, 9, 'Concreting- SF Roof Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(70, 9, 'Curing Work (28 days) - SF Roof Floor Beams and Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(71, 10, 'Shuttering Stub Columns for extension', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(72, 10, 'Concreting- Stub Columns for Extension', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(73, 10, 'Curing Work (28 days) - Roof Stub Columns', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(74, 10, 'Concreting- Chilekotha and Overhead Tank', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(75, 10, 'Curing Work (28 days) - Chilekotha and Water Tank', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(76, 10, 'RCC work for Filter tank and Gazi Water Tanks', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(77, 11, 'Parapet Walls, Drop Wall, Sunshade, Lintel, Railings', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(78, 11, 'Curing Work (28 days) - Parapet Walls, Drop Wall, Sunshade, Lintel, Railings', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(79, 11, 'Ground Floor Slab -- BFS / Laying Reinforcements', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(80, 11, 'Ground Floor Slab -- Concreting', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(81, 11, 'Curing Work (28 days) -- Slab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(82, 12, 'Brick Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(83, 12, 'Windows Grills', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(84, 12, 'Plumbing Ducting', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(85, 12, 'Plastering Works using anti-saline / waterproofing', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(86, 12, 'Painting Works -- 3 Coats including Sealer Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(87, 12, 'Thai Windows, Doors, MS Gates and Collapsible Gate', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(88, 12, 'Patent Stones Ground Floor and 1st Floor', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(89, 12, 'Tiles - Toilet - Walls', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(90, 12, 'Tiles - Toilet -Floor, Stair, 2nd Floor', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(91, 12, 'All Finishing Tiles Doors and Windows', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(92, 12, 'Landscaping Works with Internal Road works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(93, 13, 'Electrical Fittings Approval', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(94, 13, 'Electrical Wiring Systems with Earth Protection System', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(95, 13, 'Solar System Installation Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(96, 13, 'Lights, Fans - Finishing Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(97, 13, 'Electrical / Solar work Certification', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(98, 14, 'Plumbing Fittings Approval', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(99, 14, 'Plumbing Certification', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(100, 14, 'Sanitary - Fixture Finishing Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(101, 15, 'Furniture Supply Approval at Head Office', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(102, 15, 'Furniture Supply Approval at Sites', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(103, 16, 'Pre - Work', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(104, 16, 'External Road Construction Works - Embankment', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(105, 16, 'External Road Construction Works -- Pavement Work', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(106, 16, 'Post Work', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(107, 16, 'Palisading Construction Works / Guide Wall / Retaining Walls', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(108, 16, 'Bridge Construction', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(109, 16, 'Road Side Palisading', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(110, 16, 'Culvert Construction Works', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(111, 16, 'Brick guide wall', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(112, 16, 'Retaining wall construction', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(113, 16, 'Embankment improvement', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(114, 16, 'Community Place Improvement', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(115, 16, 'Landing Station', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(116, 16, 'Road Work Widening', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(117, 16, 'Protective Walls', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(118, 17, 'Slump Test / Workability test for concrete - Field', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(119, 17, 'Cylinder Test / Strength test for concrete - 7 days - Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(120, 17, 'Cylinder Test / Strength test for concrete - 28 days -- Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(121, 17, 'Connecting Road', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(122, 17, 'Bricks - Field and Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(123, 17, 'Coarse Aggregate - Field and Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(124, 17, 'Fine Aggregate - Field and Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(125, 17, 'Cement - Field and Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(126, 17, 'Reinforcement - Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(127, 17, 'Bentonite - Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(128, 17, 'Water -- Salinity - Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(129, 17, 'Slurry Test - Density, Viscosity, pH Tests - Lab', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(130, 17, 'Compaction Test', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(131, 18, 'Road - Fill material - Atterberg limits, Plasticity, Optimum Moisture Content', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(132, 18, 'Road - Source Approval for Sand', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(133, 18, 'Road - Source Approval for Stone Aggregate', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(134, 18, 'Road - Source Approval for Brick', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(135, 18, 'Road - Source Approval for Bitumen', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(136, 18, 'Road - Onsite Testing of Sand', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(137, 18, 'Road - Onsite Testing of Stone Aggregate', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(138, 18, 'Road - Onsite Testing of Brick', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(139, 18, 'Road - Onsite Testing of Bitumen', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(140, 18, 'Road - Compaction Test for each layer', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(141, 18, 'Road - Gradation testing for sub base, base', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(142, 18, 'Road - CBR test for Sub Grade, ISG, Sub Base, Base', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(143, 18, 'Road - Asphalts / Bitumen Workable Temperature Testing', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(144, 19, 'Training at Headquarter', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(145, 20, 'School Related Aspects', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(146, 20, 'Laborers Working Condition', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(147, 20, 'Community Related Issues', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(148, 21, 'Visible Environment Aspect', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(149, 21, 'Health and Safety Aspect', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(150, 21, 'Traffic Management Plan', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(151, 22, 'Site Clearance Issues', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(152, 22, 'Materials Issues', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(153, 22, 'Machinery Issues', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(154, 22, 'Labor shortage', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(155, 22, 'Shuttering shortage', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(156, 22, 'Timely Approvals from PMU', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(157, 22, 'Rain Water Ponding', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(158, 22, 'Design Changes due to Field Condition', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(159, 22, 'Availability of drawings', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(160, 22, 'Force Majeure - Weather, Earth Quake, Cyclone, Flood, Fire etc.', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(161, 22, 'Quality of Work / Poor Workmanship', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(162, 22, 'Festival Vacations', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(163, 22, 'Contractor\'s Issue - (Cash flow, Mobilization, Skill)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(164, 22, 'Accident at site', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(165, 22, 'Delay in selecting Piles for PLT', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(166, 23, 'Site Handover to contractor', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(167, 23, 'Civil Work -- Dismantling damaged components', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(168, 23, 'Civil Work - C.C / Soiling', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(169, 23, 'Civil Work -- Plaster', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(170, 23, 'Civil Work -- Window / Gate / Grill Repair', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(171, 23, 'Civil Work -- Water proof concrete in Roof', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(172, 23, 'Electrical Work -- Surface Wiring', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(173, 23, 'Electrical Work -- Fitting / Fixtures', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(174, 23, 'Plumbing and Sanitary Work -- Pipe Wiring', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(175, 23, 'Plumbing and Sanitary Work -- Fitting Fixture', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(176, 23, 'Finishing -- Tiles', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(177, 23, 'Finishing -- Painting', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(178, 23, 'Finishing -- NCF', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(179, 23, 'Ready for Handover to SMC', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(180, 24, 'Shuttering (Only Steel Shutter to be used)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(181, 24, 'Reinforcements (Deformed bar as per specs.)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(182, 24, 'Stone Chips (19 mm down well grade)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(183, 24, 'Cement OPC (BDS 232 1974) or PCC (ASTM C150)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(184, 24, 'Coarse Sand (FM - 2.2 mm)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(185, 24, 'Medium Sand (FM 1.2 mm)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(186, 24, 'Fine Sand (FM 0.5 mm)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(187, 24, 'Bricks - 1st Class', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(188, 24, 'Brick Chips (Pickets) -- Road', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(189, 24, 'Admixture - Water reducing', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(190, 24, 'Non-Saline Water', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(191, 26, 'Meeting at Headquarter', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(192, 26, 'Meeting at Upazila Offices (Upazila Office)', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(193, 26, 'Meeting at shelter', '2025-09-02 04:36:45', '2025-09-02 04:36:45'),
(194, 26, 'Meeting at District Offices (XEN Office)', '2025-09-02 04:36:45', '2025-09-02 04:36:45');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `User_type_id` int(11) DEFAULT NULL,
  `username` varchar(255) NOT NULL,
  `email_address` varchar(255) DEFAULT NULL,
  `mobile_number` int(11) DEFAULT NULL,
  `designation_id` int(11) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_date` datetime DEFAULT current_timestamp(),
  `updated_by` int(11) DEFAULT NULL,
  `updated_date` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `IsRemoved` tinyint(1) DEFAULT 0,
  `organization_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `User_type_id`, `username`, `email_address`, `mobile_number`, `designation_id`, `password`, `created_by`, `created_date`, `updated_by`, `updated_date`, `IsRemoved`, `organization_id`) VALUES
(1, 1, 'arnab', 'arnab@example.com', 1234567890, 1, 'arnab1234', NULL, '2025-09-01 11:48:13', NULL, '2025-09-01 11:48:13', 0, 1),
(2, 1, 'jhulon', 'jhulon@email.com', NULL, NULL, '$2b$12$NhXFntPXnjkkUIZi1GCJ8u4Mitef1jqdzli7CBxZipAFviZ81k7Sq', 1, '2025-09-01 14:35:46', 1, '2025-09-01 14:35:46', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `usertype`
--

CREATE TABLE `usertype` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usertype`
--

INSERT INTO `usertype` (`id`, `name`) VALUES
(1, 'Admin');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `designation`
--
ALTER TABLE `designation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `flood_shelters`
--
ALTER TABLE `flood_shelters`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_db_id` (`unique_db_id`);

--
-- Indexes for table `major_tasks`
--
ALTER TABLE `major_tasks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `organization`
--
ALTER TABLE `organization`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `photos`
--
ALTER TABLE `photos`
  ADD PRIMARY KEY (`photo_id`),
  ADD KEY `submission_id` (`submission_id`);

--
-- Indexes for table `submission`
--
ALTER TABLE `submission`
  ADD PRIMARY KEY (`id`),
  ADD KEY `major_task_id` (`major_task_id`),
  ADD KEY `idx_submission_user_id` (`user_id`);

--
-- Indexes for table `submission_subtasks`
--
ALTER TABLE `submission_subtasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `submission_id` (`submission_id`),
  ADD KEY `sub_task_id` (`sub_task_id`);

--
-- Indexes for table `sub_tasks`
--
ALTER TABLE `sub_tasks`
  ADD PRIMARY KEY (`id`),
  ADD KEY `major_task_id` (`major_task_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_user_usertype` (`User_type_id`),
  ADD KEY `fk_user_designation` (`designation_id`),
  ADD KEY `fk_user_organization` (`organization_id`);

--
-- Indexes for table `usertype`
--
ALTER TABLE `usertype`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `designation`
--
ALTER TABLE `designation`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `flood_shelters`
--
ALTER TABLE `flood_shelters`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=501;

--
-- AUTO_INCREMENT for table `major_tasks`
--
ALTER TABLE `major_tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `organization`
--
ALTER TABLE `organization`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `photos`
--
ALTER TABLE `photos`
  MODIFY `photo_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `submission`
--
ALTER TABLE `submission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `submission_subtasks`
--
ALTER TABLE `submission_subtasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `sub_tasks`
--
ALTER TABLE `sub_tasks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=195;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `usertype`
--
ALTER TABLE `usertype`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `photos`
--
ALTER TABLE `photos`
  ADD CONSTRAINT `photos_ibfk_1` FOREIGN KEY (`submission_id`) REFERENCES `submission` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `submission`
--
ALTER TABLE `submission`
  ADD CONSTRAINT `fk_submission_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `submission_ibfk_1` FOREIGN KEY (`major_task_id`) REFERENCES `major_tasks` (`id`);

--
-- Constraints for table `submission_subtasks`
--
ALTER TABLE `submission_subtasks`
  ADD CONSTRAINT `submission_subtasks_ibfk_1` FOREIGN KEY (`submission_id`) REFERENCES `submission` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `submission_subtasks_ibfk_2` FOREIGN KEY (`sub_task_id`) REFERENCES `sub_tasks` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sub_tasks`
--
ALTER TABLE `sub_tasks`
  ADD CONSTRAINT `sub_tasks_ibfk_1` FOREIGN KEY (`major_task_id`) REFERENCES `major_tasks` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_user_designation` FOREIGN KEY (`designation_id`) REFERENCES `designation` (`id`),
  ADD CONSTRAINT `fk_user_organization` FOREIGN KEY (`organization_id`) REFERENCES `organization` (`id`),
  ADD CONSTRAINT `fk_user_usertype` FOREIGN KEY (`User_type_id`) REFERENCES `usertype` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
