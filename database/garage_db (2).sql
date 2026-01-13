-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 30, 2024 at 02:12 PM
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
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `product_description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `stock_quantity` int(11) DEFAULT 0,
  `category_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `product_description`, `price`, `stock_quantity`, `category_id`, `created_at`) VALUES
(1, 'Hydraulic Car Jack', 'A heavy-duty hydraulic car jack with a 3-ton lifting capacity.', 1779.99, 10, 1, '2024-09-27 08:06:13'),
(2, 'Air Compressor', 'Portable air compressor for inflating tires and other uses.', 2459.99, 5, 2, '2024-09-27 08:06:13'),
(3, 'Toolbox', 'Steel toolbox with multiple compartments for organizing tools.', 6524.00, 20, 3, '2024-09-27 08:06:13'),
(4, 'Car Battery Charger', 'Automatic car battery charger for 12V/24V batteries.', 4449.00, 15, 4, '2024-09-27 08:06:13'),
(5, 'Mechanic Gloves', 'Durable mechanic gloves with enhanced grip and protection.', 4569.00, 50, 5, '2024-09-27 08:06:13');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_cart`
--

CREATE TABLE `tbl_cart` (
  `cart_id` int(11) NOT NULL,
  `product_name` varchar(250) NOT NULL,
  `qty_price` double NOT NULL,
  `quantity` int(11) DEFAULT 1,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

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
(4, 2, 'saman kumara', 'Contract', '2003-11-05', 1, 11.00);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_employee_salary`
--

CREATE TABLE `tbl_employee_salary` (
  `id` int(11) NOT NULL,
  `emp_name` varchar(100) NOT NULL,
  `emp_position` varchar(100) NOT NULL,
  `basic_salary` decimal(10,2) NOT NULL,
  `hours_worked` int(11) NOT NULL,
  `ot_hours` int(11) NOT NULL,
  `date_recorded` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_employee_salary`
--

INSERT INTO `tbl_employee_salary` (`id`, `emp_name`, `emp_position`, `basic_salary`, `hours_worked`, `ot_hours`, `date_recorded`) VALUES
(4, 'saman kumara', 'Contract', 4300.00, 3, 0, '2024-09-28 07:06:01'),
(5, 'saman kumara', 'Contract', 4300.00, 11, 2, '2024-09-30 11:50:29');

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
(20, 'Nimali Silva', 734567890, 'JKL-3456', 'S0423', 9500),
(21, 'Dilan Perera', 712345678, 'ABC-1234', 'upgrade', 7000);

-- --------------------------------------------------------

--
-- Table structure for table `tbl_servicepay_cart`
--

CREATE TABLE `tbl_servicepay_cart` (
  `id` int(11) NOT NULL,
  `c_name` varchar(255) NOT NULL,
  `c_phone` varchar(15) NOT NULL,
  `c_v_number` varchar(20) NOT NULL,
  `name` varchar(255) NOT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tbl_spareparts`
--

CREATE TABLE `tbl_spareparts` (
  `cart_id` int(11) NOT NULL,
  `product_name` varchar(255) NOT NULL,
  `qty_price` decimal(10,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `added_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_spareparts`
--

INSERT INTO `tbl_spareparts` (`cart_id`, `product_name`, `qty_price`, `quantity`, `added_at`) VALUES
(1, 'Air Compressor', 2459.99, 2, '2024-09-29 06:20:37'),
(2, 'Car Battery Charger', 4449.00, 1, '2024-09-29 06:20:45'),
(3, 'Mechanic Gloves', 4569.00, 4, '2024-09-29 06:20:50'),
(4, 'Air Compressor', 2459.99, 3, '2024-09-30 12:03:09'),
(5, 'Air Compressor', 2459.99, 6, '2024-09-30 12:03:40'),
(6, 'Toolbox', 6524.00, 3, '2024-09-30 12:03:53'),
(7, 'Toolbox', 6524.00, 2, '2024-09-30 12:04:10');

-- --------------------------------------------------------

--
-- Table structure for table `tbl_users`
--

CREATE TABLE `tbl_users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` int(11) DEFAULT NULL,
  `idnumber` varchar(50) NOT NULL,
  `vehicle_number` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tbl_users`
--

INSERT INTO `tbl_users` (`id`, `name`, `phone`, `idnumber`, `vehicle_number`) VALUES
(1, 'Dilan Perera', 712345678, '123456789V', 'ABC-1234'),
(2, 'Ayesha Fernando', 723456789, '987654321V', 'XYZ-5678'),
(3, 'Sanjay Kumar', 756789123, '456789123V', 'LMN-9012'),
(4, 'Nimali Silva', 734567890, '159753486V', 'JKL-3456'),
(5, 'Kamal Rajapaksha', 745678901, '321654987V', 'PQR-7890'),
(6, 'Ravi Gunasekara', 781234567, '654987321V', 'DEF-1234'),
(7, 'Tharindu Jayasinghe', 779876543, '852963741V', 'GHI-4567'),
(8, 'Anjali Perera', 762345678, '789456123V', 'OPQ-8901'),
(9, 'Malith Bandara', 798765432, '963852741V', 'RST-2345'),
(10, 'Kavindi Senanayake', 751234567, '741258963V', 'UVW-5678');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- Indexes for table `tbl_cart`
--
ALTER TABLE `tbl_cart`
  ADD PRIMARY KEY (`cart_id`);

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
-- Indexes for table `tbl_employee_salary`
--
ALTER TABLE `tbl_employee_salary`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_servicepay`
--
ALTER TABLE `tbl_servicepay`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_servicepay_cart`
--
ALTER TABLE `tbl_servicepay_cart`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tbl_spareparts`
--
ALTER TABLE `tbl_spareparts`
  ADD PRIMARY KEY (`cart_id`);

--
-- Indexes for table `tbl_users`
--
ALTER TABLE `tbl_users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idnumber` (`idnumber`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_cart`
--
ALTER TABLE `tbl_cart`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `tbl_employees`
--
ALTER TABLE `tbl_employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `tbl_employee_attendance`
--
ALTER TABLE `tbl_employee_attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `tbl_employee_salary`
--
ALTER TABLE `tbl_employee_salary`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `tbl_servicepay`
--
ALTER TABLE `tbl_servicepay`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `tbl_servicepay_cart`
--
ALTER TABLE `tbl_servicepay_cart`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `tbl_spareparts`
--
ALTER TABLE `tbl_spareparts`
  MODIFY `cart_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `tbl_users`
--
ALTER TABLE `tbl_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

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
