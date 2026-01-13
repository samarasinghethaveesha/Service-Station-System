-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 29, 2024 at 09:15 AM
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
-- Database: `garage_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employees`
--

CREATE TABLE `tbl_employees` (
  `employee_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `age` int(11) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `phone_no` varchar(15) NOT NULL,
  `employee_type` varchar(20) DEFAULT NULL,
  `salary` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_employees`
--

INSERT INTO `tbl_employees` (`employee_id`, `name`, `age`, `address`, `phone_no`, `employee_type`, `salary`) VALUES
(2, 'saman kumara', 42, 'es', '0764920394', 'Contract', 4300.00),
(4, 'saman', 43, 'ssd', '0775930293', 'Receptionist', 32000.00),
(5, 'Kamal Perera', 45, 'Colombo 07', '0771234567', 'Manager', 150000.00),
(6, 'Nimal Senanayake', 38, 'Kandy', '0787654321', 'Manager', 140000.00),
(7, 'Saman Kumara', 30, 'Galle', '0719876543', 'Manager', 130000.00),
(8, 'Anjali Fernando', 28, 'Negombo', '0721230987', 'Receptionist', 60000.00),
(9, 'Tharindu Jayasuriya', 25, 'Battaramulla', '0709876543', 'Receptionist', 55000.00),
(10, 'Chathura Silva', 27, 'Moratuwa', '0734567890', 'Receptionist', 62000.00),
(11, 'Dinesh Wijesekara', 35, 'Nuwara Eliya', '0776543210', 'Laborer', 40000.00),
(12, 'Rajitha Bandara', 40, 'Matara', '0781234567', 'Laborer', 45000.00),
(13, 'Kasun Abeywardena', 33, 'Jaffna', '0712345678', 'Laborer', 38000.00),
(14, 'Dilani Weerasinghe', 29, 'Colombo 05', '0728765432', 'Manager', 160000.00),
(15, 'Lakshan Fernando', 41, 'Hikkaduwa', '0702345678', 'Manager', 155000.00),
(16, 'Pradeep Attygalle', 34, 'Kalutara', '0773456789', 'Manager', 145000.00),
(17, 'Meena Rajapaksha', 26, 'Kurunegala', '0788765432', 'Receptionist', 58000.00),
(18, 'Ravi Perera', 32, 'Gampaha', '0712345679', 'Receptionist', 59000.00),
(19, 'Sanjaya Jayasinghe', 39, 'Vavuniya', '0739876543', 'Laborer', 42000.00),
(20, 'Nadeesha Wickramasinghe', 31, 'Puttalam', '0723456789', 'Laborer', 46000.00),
(21, 'Kavinda Senanayake', 36, 'Ampara', '0776541230', 'Manager', 175000.00),
(22, 'Chamika Perera', 42, 'Anuradhapura', '0783456789', 'Manager', 165000.00),
(23, 'Thilina Madushanka', 29, 'Trincomalee', '0719871234', 'Laborer', 39000.00),
(24, 'Shalini Fernando', 24, 'Ratnapura', '0726543210', 'Receptionist', 61000.00),
(25, 'Asanka Jayasuriya', 37, 'Badulla', '0735678901', 'Laborer', 43000.00);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employee_attendance`
--

CREATE TABLE `tbl_employee_attendance` (
  `id` int(11) NOT NULL,
  `employee_id` int(11) NOT NULL,
  `employee_name` varchar(100) DEFAULT NULL,
  `employee_type` varchar(50) DEFAULT NULL,
  `date` text NOT NULL,
  `is_present` tinyint(1) NOT NULL,
  `working_hours` decimal(5,2) DEFAULT 0.00
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_employee_attendance`
--

INSERT INTO `tbl_employee_attendance` (`id`, `employee_id`, `employee_name`, `employee_type`, `date`, `is_present`, `working_hours`) VALUES
(2, 2, 'saman kumara', 'Receptionist', '0009-02-13', 1, 5.00),
(3, 4, 'saman', 'Receptionist', '2024-09-12', 1, 3.00);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_servicepay`
--

CREATE TABLE `tbl_servicepay` (
  `id` int(11) NOT NULL,
  `c_name` varchar(250) NOT NULL,
  `c_phone` int(11) NOT NULL,
  `c_v_number` varchar(250) NOT NULL,
  `name` varchar(250) NOT NULL,
  `price` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_servicepay`
--

INSERT INTO `tbl_servicepay` (`id`, `c_name`, `c_phone`, `c_v_number`, `name`, `price`) VALUES
(7, 'Sanjay Kumar', 756789123, 'LMN-9012', 'Service 01', 3200),
(8, 'Tharindu Jayasinghe', 779876543, 'GHI-4567', 'Service01', 4200),
(9, 'Ravi Gunasekara', 781234567, 'DEF-1234', 's', 3400),
(10, 'Kavindi Senanayake', 751234567, 'UVW-5678', 'Service 01', 4300),
(11, 'Anjali Perera', 762345678, 'OPQ-8901', 'Service 01', 4300),
(12, 'Sanjay Kumar', 756789123, 'LMN-9012', 'Service 02', 42000),
(13, 'Anjali Perera', 762345678, 'OPQ-8901', 'Service 022', 43200),
(14, 'Anjali Perera', 762345678, 'OPQ-8901', 'Service 024', 4200),
(15, 'Anjali Perera', 762345678, 'OPQ-8901', 'Service 0221', 42440),
(16, 'Nimali Silva', 734567890, 'JKL-3456', 'S', 3200),
(17, 'Nimali Silva', 734567890, 'JKL-3456', 'S2', 4200),
(18, 'Nimali Silva', 734567890, 'JKL-3456', 'S4', 74200),
(19, 'Nimali Silva', 734567890, 'JKL-3456', 'S042', 9400),
(20, 'Nimali Silva', 734567890, 'JKL-3456', 'S0423', 9500);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tbl_employees`
--
ALTER TABLE `tbl_employees`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `tbl_employee_attendance`
--
ALTER TABLE `tbl_employee_attendance`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`);

--
-- Indexes for table `tbl_servicepay`
--
ALTER TABLE `tbl_servicepay`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tbl_employees`
--
ALTER TABLE `tbl_employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `tbl_employee_attendance`
--
ALTER TABLE `tbl_employee_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `tbl_servicepay`
--
ALTER TABLE `tbl_servicepay`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tbl_employee_attendance`
--
ALTER TABLE `tbl_employee_attendance`
  ADD CONSTRAINT `tbl_employee_attendance_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `tbl_employees` (`employee_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
