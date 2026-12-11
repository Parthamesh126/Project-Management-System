-- Project Management System | C-DAC PG-DAC, 2023
-- Table definitions only; no accounts, passwords or employee records.
-- Use a separate local database instance. Existing tables are not replaced.

CREATE DATABASE IF NOT EXISTS `signup` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `signup`;

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `email` varchar(30) NOT NULL,
  `password` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `employee` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  `email` varchar(40) NOT NULL,
  `password` varchar(120) NOT NULL,
  `address` varchar(120) NOT NULL,
  `project` varchar(60) NOT NULL,
  `image` varchar(255) NOT NULL,
  `Date of Joining` varchar(50) NOT NULL DEFAULT current_timestamp(),
  `Date of Birth` varchar(50) NOT NULL DEFAULT current_timestamp(),
  `Gender` varchar(11) NOT NULL,
  `role` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
