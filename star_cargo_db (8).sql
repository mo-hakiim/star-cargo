-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2025 at 03:44 PM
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
-- Database: `star_cargo_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `advance_salary`
--

CREATE TABLE `advance_salary` (
  `id` varchar(20) NOT NULL,
  `person_id` varchar(20) NOT NULL,
  `person_type` enum('DRIVER','EMPLOYEE') NOT NULL,
  `person_name` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `payment_date` date NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `advance_salary`
--

INSERT INTO `advance_salary` (`id`, `person_id`, `person_type`, `person_name`, `amount`, `reason`, `payment_date`, `payment_method`, `created_at`) VALUES
('ADV14351503', 'SLC10913062', 'EMPLOYEE', 'abshir', 200.00, 'QALIN FOOL', '2025-07-07', 'Edahab', '2025-07-14 13:28:32'),
('ADV25268192', 'SLC52095432', 'EMPLOYEE', 'maariya', 500.00, 'safar bu ku baxayey', '2025-07-09', 'Zaad', '2025-07-14 13:09:07'),
('ADV87311039', 'SLC77227512', 'DRIVER', 'lipan', 100.00, 'waxba', '2025-07-10', 'Cash', '2025-07-10 17:41:37');

-- --------------------------------------------------------

--
-- Table structure for table `cars`
--

CREATE TABLE `cars` (
  `id` varchar(11) NOT NULL,
  `number` varchar(100) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cars`
--

INSERT INTO `cars` (`id`, `number`, `status`, `created_at`) VALUES
('SLC32305935', 'W8393', 'inactive', '2025-06-12 12:21:19'),
('SLC43768947', 'Zd55', 'active', '2025-07-14 11:18:47'),
('SLC44712803', 'm111', 'inactive', '2025-06-12 12:30:18'),
('SLC45793462', 'D6778', 'active', '2025-07-14 10:51:46'),
('SLC65727945', 'D2020', 'active', '2025-07-05 12:30:07'),
('SLC65914183', 'Z8837', 'active', '2025-06-20 15:44:09'),
('SLC66337517', 'Q1818', 'inactive', '2025-06-12 12:21:32');

-- --------------------------------------------------------

--
-- Table structure for table `cities`
--

CREATE TABLE `cities` (
  `id` varchar(11) NOT NULL CHECK (`id` like 'SLC%'),
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `cities`
--

INSERT INTO `cities` (`id`, `name`, `created_at`) VALUES
('SLC21668618', 'dubai', '2025-07-05 12:29:48'),
('SLC24709927', 'borama', '2025-06-11 14:47:30'),
('SLC33125741', 'lascanod', '2025-06-11 14:47:04'),
('SLC44484597', 'garisa', '2025-07-14 11:17:45'),
('SLC47958524', 'Burco', '2025-06-11 14:45:58'),
('SLC51733672', 'ceel afwayn', '2025-06-11 15:07:39'),
('SLC52362549', 'arabsio', '2025-06-11 15:07:19'),
('SLC59473568', 'erigavo', '2025-06-11 14:46:45'),
('SLC64483022', 'magalo', '2025-07-07 08:14:10'),
('SLC68106147', 'wajale', '2025-06-11 14:46:22'),
('SLC82497751', 'Hargeisa', '2025-06-12 12:20:38'),
('SLC82717748', 'gabilay', '2025-06-11 14:46:10'),
('SLC96592983', 'jig jiga', '2025-07-07 17:46:54'),
('SLC98919544', 'Office ', '2025-07-22 07:32:26');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `full_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('unreplied','replied') DEFAULT 'unreplied'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `full_name`, `email`, `message`, `sent_at`, `status`) VALUES
(18, 'majid mohamed', 'abdimajid015@gmail.com', 'alaabtaydi  meday wll', '2025-07-06 11:19:34', 'replied'),
(19, 'majid', 'abdimajid015@gmail.com', 'wll alabtadi emdaya', '2025-07-07 08:27:20', 'replied'),
(20, 'majid', 'abdimajid015@gmail.com', 'bbbbbb', '2025-07-07 08:29:21', 'replied'),
(21, 'asma', 'abdimajid015@gmail.com', 'alaabtaydii meday wll', '2025-07-07 18:06:19', 'replied'),
(22, 'majid mohamed', 'abdimajid015@gmail.com', 'alaabtaydii meday wll', '2025-07-07 18:24:13', 'replied'),
(23, 'maariya hasan', 'subha.abdi@gmail.com1', 'waxan donayaa in alab i qadan wll', '2025-07-14 10:46:07', 'replied');

-- --------------------------------------------------------

--
-- Table structure for table `drivers`
--

CREATE TABLE `drivers` (
  `id` varchar(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `number` varchar(11) NOT NULL,
  `salary_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `drivers`
--

INSERT INTO `drivers` (`id`, `name`, `phone`, `number`, `salary_amount`, `created_at`) VALUES
('SLC22571861', 'rudwan', '8888888', 'D2020', 10000.00, '2025-12-11 07:31:26');

-- --------------------------------------------------------

--
-- Table structure for table `expense`
--

CREATE TABLE `expense` (
  `id` varchar(20) NOT NULL,
  `amount` float NOT NULL,
  `reason` varchar(255) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `expense`
--

INSERT INTO `expense` (`id`, `amount`, `reason`, `time`) VALUES
('EXP25786934', 50, 'gaadhiba lagu samynaya', '2025-07-14 20:06:28');

-- --------------------------------------------------------

--
-- Table structure for table `monthly_salary`
--

CREATE TABLE `monthly_salary` (
  `id` varchar(20) NOT NULL,
  `person_id` varchar(20) NOT NULL,
  `person_type` enum('DRIVER','EMPLOYEE') NOT NULL,
  `person_name` varchar(100) DEFAULT NULL,
  `salary_amount` decimal(10,2) NOT NULL,
  `advance_deductions` decimal(10,2) DEFAULT 0.00,
  `net_amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `for_month` date DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `monthly_salary`
--

INSERT INTO `monthly_salary` (`id`, `person_id`, `person_type`, `person_name`, `salary_amount`, `advance_deductions`, `net_amount`, `payment_date`, `for_month`, `payment_method`, `created_at`) VALUES
('SAL81630585', 'SLC77227512', 'DRIVER', 'lipan', 200.00, 100.00, 100.00, '2025-07-11', '0000-00-00', 'Edahab', '2025-07-10 17:42:10'),
('SAL37683091', 'SLC31058910', 'EMPLOYEE', 'employee', 300.00, 0.00, 300.00, '2025-07-11', '0000-00-00', 'Zaad', '2025-07-10 17:43:07'),
('SAL56349845', 'SLC74474702', 'EMPLOYEE', 'majid', 4000.00, 0.00, 4000.00, '2025-07-12', '0000-00-00', 'Zaad', '2025-07-11 14:39:48'),
('SAL62532961', 'SLC52095432', 'EMPLOYEE', 'maariya', 600.00, 500.00, 100.00, '2025-07-30', '0000-00-00', 'Zaad', '2025-07-14 13:09:49'),
('SAL70491915', 'SLC10913062', 'EMPLOYEE', 'abshir', 400.00, 200.00, 200.00, '2025-07-08', '0000-00-00', 'Edahab', '2025-07-14 13:29:53');

-- --------------------------------------------------------

--
-- Table structure for table `shipments`
--

CREATE TABLE `shipments` (
  `id` varchar(12) NOT NULL,
  `sender_name` varchar(100) NOT NULL,
  `sender_phone` varchar(20) NOT NULL,
  `sender_city_name` varchar(100) NOT NULL,
  `receiver_name` varchar(100) NOT NULL,
  `receiver_phone` varchar(20) NOT NULL,
  `receiver_city_name` varchar(100) NOT NULL,
  `goods_type` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `status` enum('process','delivered','completed') NOT NULL DEFAULT 'process',
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  `number` varchar(255) DEFAULT NULL COMMENT 'References cars.number'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `shipments`
--

INSERT INTO `shipments` (`id`, `sender_name`, `sender_phone`, `sender_city_name`, `receiver_name`, `receiver_phone`, `receiver_city_name`, `goods_type`, `price`, `status`, `created_at`, `updated_at`, `number`) VALUES
('SLC53899629', 'majid', '0617373733', 'Hargeisa', 'rudwan', '8989999', 'erigavo', 'wa alab qaliya', 20.00, 'completed', '2025-06-20 17:50:34', '2025-07-12 22:50:31', 'Q1818'),
('SLC50582279', 'subayda', '0617373733', 'borama', 'maria', '0634647474', 'wajale', 'wa dhar', 10.00, 'delivered', '2025-06-20 17:51:36', '2025-07-11 11:27:23', 'Z8837'),
('SLC36609630', 'MAJID', '0617373733', 'borama', 'majid', '0634647474', 'Hargeisa', 'wa alaab qaliya', 100.00, 'process', '2025-07-05 14:32:37', '2025-07-11 11:35:55', 'D2020'),
('SLC57504509', 'zam lii', '78999999999', 'lascanod', 'zam ali day', '0634647474', 'Burco', 'bb', 10000.00, 'delivered', '2025-07-06 22:12:20', '2025-07-11 14:11:15', 'Q1818'),
('SLC64500380', 'subayda', '78999999999', 'Burco', 'rudwan', '0634647474', 'ceel afwayn', 'b', 33.00, 'delivered', '2025-07-06 22:20:27', '2025-07-10 19:37:26', 'Z8837'),
('SLC68521484', 'subayda', '061737373345', 'wajeer', 'maria', '56789', 'magalo', 'macuun', 100.00, 'delivered', '2025-07-07 18:23:43', '2025-07-11 14:11:08', 'Q1818'),
('SLC50414732', 'NAGIIB', '0617373733', 'wajale', 'MAJID', '8989999343', 'lascanod', 'wa alaab qaliya', 100.00, 'completed', '2025-07-07 19:49:20', '2025-07-11 14:25:15', 'D2020'),
('SLC14467028', 'majid', '9000000000', 'Burco', 'majid', '063464747433', 'Hargeisa', 'wa alaab qaliya', 100.00, 'delivered', '2025-07-07 20:16:46', '2025-07-10 19:37:42', 'Z8837'),
('SLC89514457', 'zam lii', '78999999999', 'Burco', 'majid', '0634647474', 'lascanod', 'bbnb', 100.00, 'completed', '2025-07-10 15:25:49', '2025-07-11 14:10:25', 'D2020'),
('SLC26745175', 'jh', '85745747', 'ceel afwayn', 'lipan', '5475893457983', 'Hargeisa', 'uefhkh', 854.00, 'delivered', '2025-07-10 17:58:45', '2025-07-10 19:21:58', 'D2020'),
('SLC78547428', 'maariya', '12345678987654', 'Hargeisa', 'subayda', '234567890876543', 'lascanod', 'bugaag', 11.98, 'completed', '2025-07-14 12:57:21', '2025-07-14 04:03:41', 'D6778'),
('SLC18699450', 'amiin', '77880998877', 'borama', 'casha', '5566443322', 'gaalkacyo', 'dahab waLA FURAY', 20.00, 'delivered', '2025-07-14 13:23:55', '2025-07-14 04:24:59', 'Zd55'),
('SLC53116374', 'hamse', '6543476545', 'erigavo', 'subha', '343434343', 'Hargeisa', 'dhar', 23.00, 'completed', '2025-07-14 13:39:32', '2025-07-14 04:39:53', 'D2020');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` varchar(11) NOT NULL CHECK (`id` like 'SLC%'),
  `sender_name` varchar(255) NOT NULL,
  `sender_phone` varchar(20) NOT NULL,
  `sender_city_id` varchar(11) NOT NULL,
  `receiver_name` varchar(255) NOT NULL,
  `receiver_phone` varchar(20) NOT NULL,
  `receiver_city_id` varchar(11) NOT NULL,
  `goods_type` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL CHECK (`quantity` > 0),
  `price` decimal(12,2) NOT NULL CHECK (`price` >= 0),
  `status` varchar(50) NOT NULL DEFAULT 'pending' CHECK (`status` in ('pending','in_transit','delivered','cancelled')),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `employee_id` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `sender_name`, `sender_phone`, `sender_city_id`, `receiver_name`, `receiver_phone`, `receiver_city_id`, `goods_type`, `quantity`, `price`, `status`, `created_at`, `updated_at`, `employee_id`) VALUES
('SLC00000019', 'Alex Johnson', '+12223334444', 'SLC00000001', 'Maria Garcia', '+19998887777', 'SLC00000002', 'Electronics', 100, 2500.00, 'in_transit', '2025-06-11 12:11:08', '2025-06-11 12:11:08', 'SLC00000004'),
('SLC00000020', 'Tech Solutions', '+13334445555', 'SLC00000001', 'Global Imports', '+16667778888', 'SLC00000003', 'Machinery Parts', 50, 4200.00, 'pending', '2025-06-11 12:11:08', '2025-06-11 12:11:08', 'SLC00000005'),
('SLC00000021', 'Book World', '+17776665555', 'SLC00000002', 'Read More Ltd', '+18889991111', 'SLC00000001', 'Books', 500, 1500.00, 'delivered', '2025-06-11 12:11:08', '2025-06-11 12:11:08', 'SLC00000006');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` varchar(11) NOT NULL CHECK (`id` like 'SLC%'),
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `salary_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `role` varchar(20) NOT NULL DEFAULT 'employe',
  `reset_token` varchar(64) DEFAULT NULL,
  `token_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `created_at`, `salary_amount`, `role`, `reset_token`, `token_expires`) VALUES
('SLC38172671', 'majid mohamed', 'majid@gmail.com', '0000000000', '$2y$10$TIHuJ4pQ7e7kR8.yMhCfeOw.vvTymtfP7JVZEImjVrwhSHCYwoyXy', '2025-12-11 07:28:39', 1000.00, 'admin', NULL, NULL),
('SLC56945659', 'subayda', 'subayda@gmail.com', '999999999', '$2y$10$3SfiEv7AGOqVH9Wj1UyDb.Fkj3P3/ado7m6seTR.IH.Z9Q9bT/CRO', '2025-12-11 07:29:46', 2000.00, 'employee', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `advance_salary`
--
ALTER TABLE `advance_salary`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `number` (`number`),
  ADD UNIQUE KEY `id` (`id`);

--
-- Indexes for table `cities`
--
ALTER TABLE `cities`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`),
  ADD UNIQUE KEY `name_2` (`name`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `drivers`
--
ALTER TABLE `drivers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `phone` (`phone`),
  ADD UNIQUE KEY `number` (`number`),
  ADD KEY `number_2` (`number`);

--
-- Indexes for table `expense`
--
ALTER TABLE `expense`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
