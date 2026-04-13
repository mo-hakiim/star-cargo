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
INSERT INTO `advance_salary` VALUES ('ADV14351503', 'SLC10913062', 'EMPLOYEE', 'abshir', '200.00', 'QALIN FOOL', '2025-07-07', 'Edahab', '2025-07-14 13:28:32');
INSERT INTO `advance_salary` VALUES ('ADV25268192', 'SLC52095432', 'EMPLOYEE', 'maariya', '500.00', 'safar bu ku baxayey', '2025-07-09', 'Zaad', '2025-07-14 13:09:07');
INSERT INTO `advance_salary` VALUES ('ADV87311039', 'SLC77227512', 'DRIVER', 'lipan', '100.00', 'waxba', '2025-07-10', 'Cash', '2025-07-10 17:41:37');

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
INSERT INTO `cars` VALUES ('SLC32305935', 'W8393', 'inactive', '2025-06-12 05:21:19');
INSERT INTO `cars` VALUES ('SLC43768947', 'Zd55', 'active', '2025-07-14 04:18:47');
INSERT INTO `cars` VALUES ('SLC44712803', 'm111', 'inactive', '2025-06-12 05:30:18');
INSERT INTO `cars` VALUES ('SLC45793462', 'D6778', 'active', '2025-07-14 03:51:46');
INSERT INTO `cars` VALUES ('SLC65727945', 'D2020', 'active', '2025-07-05 05:30:07');
INSERT INTO `cars` VALUES ('SLC65914183', 'Z8837', 'active', '2025-06-20 08:44:09');
INSERT INTO `cars` VALUES ('SLC66337517', 'Q1818', 'inactive', '2025-06-12 05:21:32');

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
INSERT INTO `cities` VALUES ('SLC17833957', 'gaalkacyo', '2025-07-14 03:51:20');
INSERT INTO `cities` VALUES ('SLC21668618', 'dubai', '2025-07-05 05:29:48');
INSERT INTO `cities` VALUES ('SLC24709927', 'borama', '2025-06-11 07:47:30');
INSERT INTO `cities` VALUES ('SLC33125741', 'lascanod', '2025-06-11 07:47:04');
INSERT INTO `cities` VALUES ('SLC44484597', 'garisa', '2025-07-14 04:17:45');
INSERT INTO `cities` VALUES ('SLC47958524', 'Burco', '2025-06-11 07:45:58');
INSERT INTO `cities` VALUES ('SLC51733672', 'ceel afwayn', '2025-06-11 08:07:39');
INSERT INTO `cities` VALUES ('SLC52362549', 'arabsio', '2025-06-11 08:07:19');
INSERT INTO `cities` VALUES ('SLC59473568', 'erigavo', '2025-06-11 07:46:45');
INSERT INTO `cities` VALUES ('SLC64483022', 'magalo', '2025-07-07 01:14:10');
INSERT INTO `cities` VALUES ('SLC68106147', 'wajale', '2025-06-11 07:46:22');
INSERT INTO `cities` VALUES ('SLC82497751', 'Hargeisa', '2025-06-12 05:20:38');
INSERT INTO `cities` VALUES ('SLC82717748', 'gabilay', '2025-06-11 07:46:10');
INSERT INTO `cities` VALUES ('SLC96592983', 'jig jiga', '2025-07-07 10:46:54');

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
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `contact_messages`
INSERT INTO `contact_messages` VALUES ('18', 'majid mohamed', 'abdimajid015@gmail.com', 'alaabtaydi  meday wll', '2025-07-06 04:19:34', 'replied');
INSERT INTO `contact_messages` VALUES ('19', 'majid', 'abdimajid015@gmail.com', 'wll alabtadi emdaya', '2025-07-07 01:27:20', 'replied');
INSERT INTO `contact_messages` VALUES ('20', 'majid', 'abdimajid015@gmail.com', 'bbbbbb', '2025-07-07 01:29:21', 'replied');
INSERT INTO `contact_messages` VALUES ('21', 'asma', 'abdimajid015@gmail.com', 'alaabtaydii meday wll', '2025-07-07 11:06:19', 'replied');
INSERT INTO `contact_messages` VALUES ('22', 'majid mohamed', 'abdimajid015@gmail.com', 'alaabtaydii meday wll', '2025-07-07 11:24:13', 'replied');
INSERT INTO `contact_messages` VALUES ('23', 'maariya hasan', 'subha.abdi@gmail.com1', 'waxan donayaa in alab i qadan wll', '2025-07-14 03:46:07', 'replied');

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
INSERT INTO `drivers` VALUES ('SLC26730020', 'xuseen', '7778899000', 'Zd55', '500.00', '2025-07-14 04:22:31');
INSERT INTO `drivers` VALUES ('SLC42073132', 'suhayb', '234567890', 'D6778', '200.00', '2025-07-14 03:55:49');
INSERT INTO `drivers` VALUES ('SLC77227512', 'lipan', '22229899', 'Q1818', '200.00', '2025-07-10 08:40:44');
INSERT INTO `drivers` VALUES ('SLC78534127', 'majid', '8888888888892', 'D2020', '1000.00', '2025-07-10 08:40:02');
INSERT INTO `drivers` VALUES ('SLC84392651', 'rudwan', '111112377', 'm111', '1000.00', '2025-07-10 08:40:23');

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

-- Data for table `expense`
INSERT INTO `expense` VALUES ('EXP25786934', '50', 'gaadhiba lagu samynaya', '2025-07-14 13:06:28');
INSERT INTO `expense` VALUES ('EXP55871292', '500', 'BIRA LA DALNY', '2025-07-14 13:26:23');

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
  `for_month` date DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Data for table `monthly_salary`
INSERT INTO `monthly_salary` VALUES ('SAL81630585', 'SLC77227512', 'DRIVER', 'lipan', '200.00', '100.00', '100.00', '2025-07-11', '0000-00-00', 'Edahab', '2025-07-10 17:42:10');
INSERT INTO `monthly_salary` VALUES ('SAL37683091', 'SLC31058910', 'EMPLOYEE', 'employee', '300.00', '0.00', '300.00', '2025-07-11', '0000-00-00', 'Zaad', '2025-07-10 17:43:07');
INSERT INTO `monthly_salary` VALUES ('SAL56349845', 'SLC74474702', 'EMPLOYEE', 'majid', '4000.00', '0.00', '4000.00', '2025-07-12', '0000-00-00', 'Zaad', '2025-07-11 14:39:48');
INSERT INTO `monthly_salary` VALUES ('SAL62532961', 'SLC52095432', 'EMPLOYEE', 'maariya', '600.00', '500.00', '100.00', '2025-07-30', '0000-00-00', 'Zaad', '2025-07-14 13:09:49');
INSERT INTO `monthly_salary` VALUES ('SAL70491915', 'SLC10913062', 'EMPLOYEE', 'abshir', '400.00', '200.00', '200.00', '2025-07-08', '0000-00-00', 'Edahab', '2025-07-14 13:29:53');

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
INSERT INTO `shipments` VALUES ('SLC53899629', 'majid', '0617373733', 'Hargeisa', 'rudwan', '8989999', 'erigavo', 'wa alab qaliya', '20.00', 'completed', '2025-06-20 17:50:34', '2025-07-12 22:50:31', 'Q1818');
INSERT INTO `shipments` VALUES ('SLC50582279', 'subayda', '0617373733', 'borama', 'maria', '0634647474', 'wajale', 'wa dhar', '10.00', 'delivered', '2025-06-20 17:51:36', '2025-07-11 11:27:23', 'Z8837');
INSERT INTO `shipments` VALUES ('SLC36609630', 'MAJID', '0617373733', 'borama', 'majid', '0634647474', 'Hargeisa', 'wa alaab qaliya', '100.00', 'process', '2025-07-05 14:32:37', '2025-07-11 11:35:55', 'D2020');
INSERT INTO `shipments` VALUES ('SLC57504509', 'zam lii', '78999999999', 'lascanod', 'zam ali day', '0634647474', 'Burco', 'bb', '10000.00', 'delivered', '2025-07-06 22:12:20', '2025-07-11 14:11:15', 'Q1818');
INSERT INTO `shipments` VALUES ('SLC64500380', 'subayda', '78999999999', 'Burco', 'rudwan', '0634647474', 'ceel afwayn', 'b', '33.00', 'delivered', '2025-07-06 22:20:27', '2025-07-10 19:37:26', 'Z8837');
INSERT INTO `shipments` VALUES ('SLC68521484', 'subayda', '061737373345', 'wajeer', 'maria', '56789', 'magalo', 'macuun', '100.00', 'delivered', '2025-07-07 18:23:43', '2025-07-11 14:11:08', 'Q1818');
INSERT INTO `shipments` VALUES ('SLC50414732', 'NAGIIB', '0617373733', 'wajale', 'MAJID', '8989999343', 'lascanod', 'wa alaab qaliya', '100.00', 'completed', '2025-07-07 19:49:20', '2025-07-11 14:25:15', 'D2020');
INSERT INTO `shipments` VALUES ('SLC14467028', 'majid', '9000000000', 'Burco', 'majid', '063464747433', 'Hargeisa', 'wa alaab qaliya', '100.00', 'delivered', '2025-07-07 20:16:46', '2025-07-10 19:37:42', 'Z8837');
INSERT INTO `shipments` VALUES ('SLC89514457', 'zam lii', '78999999999', 'Burco', 'majid', '0634647474', 'lascanod', 'bbnb', '100.00', 'completed', '2025-07-10 15:25:49', '2025-07-11 14:10:25', 'D2020');
INSERT INTO `shipments` VALUES ('SLC26745175', 'jh', '85745747', 'ceel afwayn', 'lipan', '5475893457983', 'Hargeisa', 'uefhkh', '854.00', 'delivered', '2025-07-10 17:58:45', '2025-07-10 19:21:58', 'D2020');
INSERT INTO `shipments` VALUES ('SLC78547428', 'maariya', '12345678987654', 'Hargeisa', 'subayda', '234567890876543', 'lascanod', 'bugaag', '11.98', 'completed', '2025-07-14 12:57:21', '2025-07-14 04:03:41', 'D6778');
INSERT INTO `shipments` VALUES ('SLC18699450', 'amiin', '77880998877', 'borama', 'casha', '5566443322', 'gaalkacyo', 'dahab waLA FURAY', '20.00', 'delivered', '2025-07-14 13:23:55', '2025-07-14 04:24:59', 'Zd55');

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
INSERT INTO `transactions` VALUES ('SLC00000019', 'Alex Johnson', '+12223334444', 'SLC00000001', 'Maria Garcia', '+19998887777', 'SLC00000002', 'Electronics', '100', '2500.00', 'in_transit', '2025-06-11 05:11:08', '2025-06-11 05:11:08', 'SLC00000004');
INSERT INTO `transactions` VALUES ('SLC00000020', 'Tech Solutions', '+13334445555', 'SLC00000001', 'Global Imports', '+16667778888', 'SLC00000003', 'Machinery Parts', '50', '4200.00', 'pending', '2025-06-11 05:11:08', '2025-06-11 05:11:08', 'SLC00000005');
INSERT INTO `transactions` VALUES ('SLC00000021', 'Book World', '+17776665555', 'SLC00000002', 'Read More Ltd', '+18889991111', 'SLC00000001', 'Books', '500', '1500.00', 'delivered', '2025-06-11 05:11:08', '2025-06-11 05:11:08', 'SLC00000006');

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
INSERT INTO `users` VALUES ('SLC19975346', 'admin', 'admin@gmail.com', '888888888823', '$2y$10$hgCwLsTDG/kuFmWrqKM/..Hn1SI.ACfv49t2s1mVBolerLqNP/aCG', '2025-07-10 08:38:15', '4000.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC31058910', 'employee', 'employee@gmail.com', '7792892', '$2y$10$YrhqWn1NgjIiCGRqalzokeOQa6sLy4IIdS2OgmEhC3.X7QVVlvhGe', '2025-07-10 08:39:32', '300.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC74474702', 'majid', 'majid@gmail.com', '3653456453', '$2y$10$OBrj3OOop46o54jpWKVet.Ago1/BAhpO6b4XTlnvBqFy9GgmKhI.i', '2025-07-11 05:38:42', '4000.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC98066563', 'Hargeisa', 'majid@gmail.comd', '0630000000989', '$2y$10$We/7ok4aySoN5lGQSLkxDuYGg3RzDgB3VX1uVxu33ElAEQQ7lnQZa', '2025-07-11 05:59:29', '100000.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC85030141', 'Office ', 'zaam@gmail.comj', '888888888890', '$2y$10$pmo84COyqL1tmEtlb1HAY.SDD9qPdC2bYVum/mJgqWmgMAgR2MqRq', '2025-07-11 06:24:12', '90000.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC91227936', 'subha', 'subha.abdi@gmail.com', '4567890', '$2y$10$.hhZ6ZH5BNTHulQTyh5kJuYIS5ZFLc2BXdkTfButE8DlGswUR0gIO', '2025-07-12 22:40:55', '1000.00', 'admin', NULL, NULL);
INSERT INTO `users` VALUES ('SLC98149394', 'cali', 'abdulimited@gmail.com', '12312345', '$2y$10$cI7ZkGWnADN7OhlBp2toqOOxJszgp3MQ7nIM9B3gmYbIYQcGsC3Ra', '2025-07-12 22:46:54', '4000.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC52095432', 'maariya', 'maariya@gmail.com', '45678912', '$2y$10$YspIbHYu.Y4NlSAHCKZq3.Mxub30VfngOIOAcuivLshR3H51US/su', '2025-07-14 03:47:56', '600.00', 'employee', NULL, NULL);
INSERT INTO `users` VALUES ('SLC10913062', 'abshir', 'abshir@gmail.com', '678900000', '$2y$10$AHNQ3tKvn.XmP3R5ZVbsaOnxZ65HDdwVcBKZOJy2s5ZvVGSfLZXRa', '2025-07-14 04:21:21', '400.00', 'employee', NULL, NULL);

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

