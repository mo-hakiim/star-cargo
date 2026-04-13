-- Table structure for `advance_salary`
DROP TABLE IF EXISTS `advance_salary`;
CREATE TABLE `advance_salary` (
  `id` varchar(20) NOT NULL,
  `person_id` varchar(20) NOT NULL,
  `person_type` enum('DRIVER','EMPLOYEE') NOT NULL,
  `person_name` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reason` varchar(255) DEFAULT NULL,
  `payment_date` date NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `advance_salary`
INSERT INTO `advance_salary` VALUES ('ADV56695866', 'SLC54671643', 'EMPLOYEE', 'me', '30.00', 'gaas', '2025-07-09', 'Cash', '2025-07-08 20:11:26');
INSERT INTO `advance_salary` VALUES ('ADV68090519', 'SLC13326503', 'EMPLOYEE', 'majid', '100.00', 'gaas ayuu', '2025-07-09', 'Zaad', '2025-07-08 20:05:39');
INSERT INTO `advance_salary` VALUES ('ADV74234559', 'SLC41258106', 'EMPLOYEE', 'subayda', '299.00', 'gaas', '2025-07-10', 'Cash', '2025-07-08 20:15:14');

-- Table structure for `cars`
DROP TABLE IF EXISTS `cars`;
CREATE TABLE `cars` (
  `id` varchar(11) NOT NULL,
  `number` varchar(100) NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `number` (`number`),
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `cars`
INSERT INTO `cars` VALUES ('SLC32305935', 'W8393', 'inactive', '2025-06-12 15:21:19');
INSERT INTO `cars` VALUES ('SLC44712803', 'm111', 'inactive', '2025-06-12 15:30:18');
INSERT INTO `cars` VALUES ('SLC65727945', 'D2020', 'active', '2025-07-05 15:30:07');
INSERT INTO `cars` VALUES ('SLC65914183', 'Z8837', 'active', '2025-06-20 18:44:09');
INSERT INTO `cars` VALUES ('SLC66337517', 'Q1818', 'inactive', '2025-06-12 15:21:32');

-- Table structure for `cities`
DROP TABLE IF EXISTS `cities`;
CREATE TABLE `cities` (
  `id` varchar(11) NOT NULL CHECK (`id` like 'SLC%'),
  `name` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `name_2` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `cities`
INSERT INTO `cities` VALUES ('SLC21668618', 'wajeer', '2025-07-05 15:29:48');
INSERT INTO `cities` VALUES ('SLC24709927', 'borama', '2025-06-11 17:47:30');
INSERT INTO `cities` VALUES ('SLC33125741', 'lascanod', '2025-06-11 17:47:04');
INSERT INTO `cities` VALUES ('SLC47958524', 'Burco', '2025-06-11 17:45:58');
INSERT INTO `cities` VALUES ('SLC51733672', 'ceel afwayn', '2025-06-11 18:07:39');
INSERT INTO `cities` VALUES ('SLC52362549', 'arabsio', '2025-06-11 18:07:19');
INSERT INTO `cities` VALUES ('SLC59473568', 'erigavo', '2025-06-11 17:46:45');
INSERT INTO `cities` VALUES ('SLC64483022', 'magalo', '2025-07-07 11:14:10');
INSERT INTO `cities` VALUES ('SLC68106147', 'wajale', '2025-06-11 17:46:22');
INSERT INTO `cities` VALUES ('SLC82497751', 'Hargeisa', '2025-06-12 15:20:38');
INSERT INTO `cities` VALUES ('SLC82717748', 'gabilay', '2025-06-11 17:46:10');
INSERT INTO `cities` VALUES ('SLC96592983', 'jig jiga', '2025-07-07 20:46:54');

-- Table structure for `cities_id_seq`
DROP TABLE IF EXISTS `cities_id_seq`;
CREATE TABLE `cities_id_seq` (
  `next_not_cached_value` bigint(21) NOT NULL,
  `minimum_value` bigint(21) NOT NULL,
  `maximum_value` bigint(21) NOT NULL,
  `start_value` bigint(21) NOT NULL COMMENT 'start value when sequences is created or value if RESTART is used',
  `increment` bigint(21) NOT NULL COMMENT 'increment value',
  `cache_size` bigint(21) unsigned NOT NULL,
  `cycle_option` tinyint(1) unsigned NOT NULL COMMENT '0 if no cycles are allowed, 1 if the sequence should begin a new cycle when maximum_value is passed',
  `cycle_count` bigint(21) NOT NULL COMMENT 'How many cycles have been done'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `cities_id_seq`
INSERT INTO `cities_id_seq` VALUES ('10000000', '1', '9223372036854775806', '10000000', '1', '1000', '0', '0');

-- Table structure for `contact_messages`
DROP TABLE IF EXISTS `contact_messages`;
CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `sent_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('unreplied','replied') DEFAULT 'unreplied',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `contact_messages`
INSERT INTO `contact_messages` VALUES ('18', 'majid mohamed', 'abdimajid015@gmail.com', 'alaabtaydi  meday wll', '2025-07-06 14:19:34', 'replied');
INSERT INTO `contact_messages` VALUES ('19', 'majid', 'abdimajid015@gmail.com', 'wll alabtadi emdaya', '2025-07-07 11:27:20', 'replied');
INSERT INTO `contact_messages` VALUES ('20', 'majid', 'abdimajid015@gmail.com', 'bbbbbb', '2025-07-07 11:29:21', 'replied');
INSERT INTO `contact_messages` VALUES ('21', 'asma', 'abdimajid015@gmail.com', 'alaabtaydii meday wll', '2025-07-07 21:06:19', 'replied');
INSERT INTO `contact_messages` VALUES ('22', 'majid mohamed', 'abdimajid015@gmail.com', 'alaabtaydii meday wll', '2025-07-07 21:24:13', 'replied');

-- Table structure for `drivers`
DROP TABLE IF EXISTS `drivers`;
CREATE TABLE `drivers` (
  `id` varchar(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `number` varchar(11) NOT NULL,
  `salary_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `phone` (`phone`),
  UNIQUE KEY `number` (`number`),
  KEY `number_2` (`number`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `drivers`
INSERT INTO `drivers` VALUES ('SLC32671779', 'majid', '063000000054', 'D2020', '100.00', '2025-07-05 15:31:45');
INSERT INTO `drivers` VALUES ('SLC41028007', 'liban', '0634588551', 'W8393', '300.00', '2025-06-12 16:14:26');
INSERT INTO `drivers` VALUES ('SLC63516509', 'rudwan', '0630000122', 'Z8837', '300.00', '2025-06-20 18:49:30');

-- Table structure for `drivers_id_seq`
DROP TABLE IF EXISTS `drivers_id_seq`;
CREATE TABLE `drivers_id_seq` (
  `next_not_cached_value` bigint(21) NOT NULL,
  `minimum_value` bigint(21) NOT NULL,
  `maximum_value` bigint(21) NOT NULL,
  `start_value` bigint(21) NOT NULL COMMENT 'start value when sequences is created or value if RESTART is used',
  `increment` bigint(21) NOT NULL COMMENT 'increment value',
  `cache_size` bigint(21) unsigned NOT NULL,
  `cycle_option` tinyint(1) unsigned NOT NULL COMMENT '0 if no cycles are allowed, 1 if the sequence should begin a new cycle when maximum_value is passed',
  `cycle_count` bigint(21) NOT NULL COMMENT 'How many cycles have been done'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `drivers_id_seq`
INSERT INTO `drivers_id_seq` VALUES ('10000000', '1', '9223372036854775806', '10000000', '1', '1000', '0', '0');

-- Table structure for `expense`
DROP TABLE IF EXISTS `expense`;
CREATE TABLE `expense` (
  `id` varchar(20) NOT NULL,
  `amount` float NOT NULL,
  `reason` varchar(255) NOT NULL,
  `time` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Table structure for `monthly_salary`
DROP TABLE IF EXISTS `monthly_salary`;
CREATE TABLE `monthly_salary` (
  `id` varchar(20) NOT NULL,
  `person_id` varchar(20) NOT NULL,
  `person_type` enum('DRIVER','EMPLOYEE') NOT NULL,
  `person_name` varchar(100) DEFAULT NULL,
  `salary_amount` decimal(10,2) NOT NULL,
  `advance_deductions` decimal(10,2) DEFAULT 0.00,
  `net_amount` decimal(10,2) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `monthly_salary`
INSERT INTO `monthly_salary` VALUES ('SAL31218899', 'SLC50981718', 'EMPLOYEE', 'majid', '1000.00', '0.00', '1000.00', '2025-07-08', 'Cash', '2025-07-08 19:17:02');
INSERT INTO `monthly_salary` VALUES ('SAL43483726', 'SLC63516509', 'DRIVER', 'rudwan', '300.00', '0.00', '300.00', '2025-07-08', 'Edahab', '2025-07-08 19:17:41');
INSERT INTO `monthly_salary` VALUES ('SAL54350926', 'SLC41258106', 'EMPLOYEE', 'subayda', '1000.00', '800.00', '200.00', '2025-07-17', 'Cash', '2025-07-08 20:01:37');
INSERT INTO `monthly_salary` VALUES ('SAL13922362', 'SLC13326503', 'EMPLOYEE', 'majid', '100.00', '130.00', '0.00', '2025-07-17', 'Zaad', '2025-07-08 20:06:33');
INSERT INTO `monthly_salary` VALUES ('SAL78898914', 'SLC54671643', 'EMPLOYEE', 'me', '80.00', '30.00', '50.00', '2025-07-24', 'Zaad', '2025-07-08 20:12:31');

-- Table structure for `notifications_id_seq`
DROP TABLE IF EXISTS `notifications_id_seq`;
CREATE TABLE `notifications_id_seq` (
  `next_not_cached_value` bigint(21) NOT NULL,
  `minimum_value` bigint(21) NOT NULL,
  `maximum_value` bigint(21) NOT NULL,
  `start_value` bigint(21) NOT NULL COMMENT 'start value when sequences is created or value if RESTART is used',
  `increment` bigint(21) NOT NULL COMMENT 'increment value',
  `cache_size` bigint(21) unsigned NOT NULL,
  `cycle_option` tinyint(1) unsigned NOT NULL COMMENT '0 if no cycles are allowed, 1 if the sequence should begin a new cycle when maximum_value is passed',
  `cycle_count` bigint(21) NOT NULL COMMENT 'How many cycles have been done'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `notifications_id_seq`
INSERT INTO `notifications_id_seq` VALUES ('10000000', '1', '9223372036854775806', '10000000', '1', '1000', '0', '0');

-- Table structure for `salary_id_seq`
DROP TABLE IF EXISTS `salary_id_seq`;
CREATE TABLE `salary_id_seq` (
  `next_not_cached_value` bigint(21) NOT NULL,
  `minimum_value` bigint(21) NOT NULL,
  `maximum_value` bigint(21) NOT NULL,
  `start_value` bigint(21) NOT NULL COMMENT 'start value when sequences is created or value if RESTART is used',
  `increment` bigint(21) NOT NULL COMMENT 'increment value',
  `cache_size` bigint(21) unsigned NOT NULL,
  `cycle_option` tinyint(1) unsigned NOT NULL COMMENT '0 if no cycles are allowed, 1 if the sequence should begin a new cycle when maximum_value is passed',
  `cycle_count` bigint(21) NOT NULL COMMENT 'How many cycles have been done'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `salary_id_seq`
INSERT INTO `salary_id_seq` VALUES ('10000000', '1', '9223372036854775806', '10000000', '1', '1000', '0', '0');

-- Table structure for `shipments`
DROP TABLE IF EXISTS `shipments`;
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

-- Data for table `shipments`
INSERT INTO `shipments` VALUES ('SLC53899629', 'majid', '0617373733', 'Hargeisa', 'rudwan', '8989999', 'erigavo', 'wa alab qaliya', '20.00', 'process', '2025-06-20 17:50:34', '2025-07-07 19:22:10', 'Q1818');
INSERT INTO `shipments` VALUES ('SLC50582279', 'subayda', '0617373733', 'borama', 'maria', '0634647474', 'wajale', 'wa dhar', '10.00', 'delivered', '2025-06-20 17:51:36', '2025-07-07 19:22:23', 'Z8837');
INSERT INTO `shipments` VALUES ('SLC36609630', 'MAJID', '0617373733', 'borama', 'majid', '0634647474', 'Hargeisa', 'wa alaab qaliya', '100.00', 'process', '2025-07-05 14:32:37', '2025-07-08 19:23:37', 'D2020');
INSERT INTO `shipments` VALUES ('SLC57504509', 'zam lii', '78999999999', 'lascanod', 'zam ali day', '0634647474', 'Burco', 'bb', '10000.00', 'completed', '2025-07-06 22:12:20', '2025-07-07 21:22:39', 'Q1818');
INSERT INTO `shipments` VALUES ('SLC64500380', 'subayda', '78999999999', 'Burco', 'rudwan', '0634647474', 'ceel afwayn', 'b', '33.00', 'completed', '2025-07-06 22:20:27', '2025-07-07 19:20:01', 'Z8837');
INSERT INTO `shipments` VALUES ('SLC68521484', 'subayda', '061737373345', 'wajeer', 'maria', '56789', 'magalo', 'macuun', '100.00', 'delivered', '2025-07-07 18:23:43', '2025-07-07 21:00:58', 'Q1818');
INSERT INTO `shipments` VALUES ('SLC50414732', 'NAGIIB', '0617373733', 'wajale', 'MAJID', '8989999343', 'lascanod', 'wa alaab qaliya', '100.00', 'completed', '2025-07-07 19:49:20', '2025-07-07 20:49:44', 'D2020');
INSERT INTO `shipments` VALUES ('SLC14467028', 'majid', '9000000000', 'Burco', 'majid', '063464747433', 'Hargeisa', 'wa alaab qaliya', '100.00', 'completed', '2025-07-07 20:16:46', '2025-07-07 21:17:07', 'Z8837');

-- Table structure for `transactions`
DROP TABLE IF EXISTS `transactions`;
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

-- Data for table `transactions`
INSERT INTO `transactions` VALUES ('SLC00000019', 'Alex Johnson', '+12223334444', 'SLC00000001', 'Maria Garcia', '+19998887777', 'SLC00000002', 'Electronics', '100', '2500.00', 'in_transit', '2025-06-11 15:11:08', '2025-06-11 15:11:08', 'SLC00000004');
INSERT INTO `transactions` VALUES ('SLC00000020', 'Tech Solutions', '+13334445555', 'SLC00000001', 'Global Imports', '+16667778888', 'SLC00000003', 'Machinery Parts', '50', '4200.00', 'pending', '2025-06-11 15:11:08', '2025-06-11 15:11:08', 'SLC00000005');
INSERT INTO `transactions` VALUES ('SLC00000021', 'Book World', '+17776665555', 'SLC00000002', 'Read More Ltd', '+18889991111', 'SLC00000001', 'Books', '500', '1500.00', 'delivered', '2025-06-11 15:11:08', '2025-06-11 15:11:08', 'SLC00000006');

-- Table structure for `transactions_id_seq`
DROP TABLE IF EXISTS `transactions_id_seq`;
CREATE TABLE `transactions_id_seq` (
  `next_not_cached_value` bigint(21) NOT NULL,
  `minimum_value` bigint(21) NOT NULL,
  `maximum_value` bigint(21) NOT NULL,
  `start_value` bigint(21) NOT NULL COMMENT 'start value when sequences is created or value if RESTART is used',
  `increment` bigint(21) NOT NULL COMMENT 'increment value',
  `cache_size` bigint(21) unsigned NOT NULL,
  `cycle_option` tinyint(1) unsigned NOT NULL COMMENT '0 if no cycles are allowed, 1 if the sequence should begin a new cycle when maximum_value is passed',
  `cycle_count` bigint(21) NOT NULL COMMENT 'How many cycles have been done'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `transactions_id_seq`
INSERT INTO `transactions_id_seq` VALUES ('10000000', '1', '9223372036854775806', '10000000', '1', '1000', '0', '0');

-- Table structure for `users`
DROP TABLE IF EXISTS `users`;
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

-- Data for table `users`
INSERT INTO `users` VALUES ('SLC41258106', 'subayda', 'subayda@gmail.com', '0633322112', '$2y$10$wlnHyUnloST.j0.14SwJsOuGNc6R/ufkp05FBifLC4uAnmtlJzSBm', '2025-06-18 21:00:55', '1000.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC63558275', 'mariya ', 'mariya@gmail.com', '06347484844', '$2y$10$Z4QyWm3.GRAbT63ufUG/mOLjeX1G9zFnzki.VZZyTEXU206EONogy', '2025-06-20 18:48:03', '600.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC13326503', 'majid', 'majid@gmail.com', '0630000000', '$2y$10$bu.i2Jy4yqzMDLUzp5hCWej3jYcNm86NwZ7UlBtC6DE4E84tE.AAq', '2025-07-04 14:15:10', '100.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC17299622', 'rudwan ', 'rudwan@gmail.com', '8888888888', '$2y$10$VoPJzruU3/ss3xwW3k7v/es3gWW/S0CHCpfXhNvbv/QNYV/3KpjeK', '2025-07-04 14:15:55', '1000.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC50981718', 'majid', 'abdimajid015@gmail.com', '1111133333333', '$2y$10$yY4fVegvZbBZHLh8EXLafO64Ls8yvxpKOTZaEW1v8kl2lUu9GCAS6', '2025-07-07 18:11:55', '1000.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC67273735', 'Majid', 'admin@gmail.com', '99999999999999999992', '$2y$10$O0eklIaZ6/DMRpUd.fVlpuKld0FoWDoJYn03S5Ryd7TXqpk1QWKK6', '2025-07-07 20:54:51', '1000.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC30296511', 'Rudwan', 'employee@gmail.com', '22223232', '$2y$10$dfdMJ.AgDzzv/T5GIec3D.6/7r/XxxnglMFSSdphN.hs5yU2u5rGK', '2025-07-07 20:55:42', '1000.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC54671643', 'me', 'merudwan@gmail.com', '878787879', '$2y$10$mo9OGykixa6Ec4jJikt54.LzhPNCZt1MWvgAonINl99ZJdHfYEFh2', '2025-07-08 19:34:23', '80.00', 'employee', NULL, NULL);

-- Table structure for `users_id_seq`
DROP TABLE IF EXISTS `users_id_seq`;
CREATE TABLE `users_id_seq` (
  `next_not_cached_value` bigint(21) NOT NULL,
  `minimum_value` bigint(21) NOT NULL,
  `maximum_value` bigint(21) NOT NULL,
  `start_value` bigint(21) NOT NULL COMMENT 'start value when sequences is created or value if RESTART is used',
  `increment` bigint(21) NOT NULL COMMENT 'increment value',
  `cache_size` bigint(21) unsigned NOT NULL,
  `cycle_option` tinyint(1) unsigned NOT NULL COMMENT '0 if no cycles are allowed, 1 if the sequence should begin a new cycle when maximum_value is passed',
  `cycle_count` bigint(21) NOT NULL COMMENT 'How many cycles have been done'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `users_id_seq`
INSERT INTO `users_id_seq` VALUES ('10000000', '1', '9223372036854775806', '10000000', '1', '1000', '0', '0');

