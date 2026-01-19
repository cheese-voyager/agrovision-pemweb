-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_agrovision
CREATE DATABASE IF NOT EXISTS `db_agrovision` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_agrovision`;

-- Dumping structure for table db_agrovision.cameras
CREATE TABLE IF NOT EXISTS `cameras` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `field_id` int unsigned DEFAULT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stream_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_cameras_field` (`field_id`),
  CONSTRAINT `fk_cameras_field` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.cameras: ~0 rows (approximately)

-- Dumping structure for table db_agrovision.drones
CREATE TABLE IF NOT EXISTS `drones` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `field_id` int unsigned DEFAULT NULL,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `serial_no` varchar(80) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('active','inactive','maintenance') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'inactive',
  `last_seen` datetime DEFAULT NULL,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `target_altitude` float DEFAULT NULL,
  `last_command` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_drones_serial` (`serial_no`),
  KEY `idx_drones_field` (`field_id`),
  CONSTRAINT `fk_drones_field` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.drones: ~1 rows (approximately)
INSERT INTO `drones` (`id`, `field_id`, `name`, `serial_no`, `status`, `last_seen`, `createdAt`, `updatedAt`, `target_altitude`, `last_command`) VALUES
	(1, NULL, 'Drone A', NULL, 'active', '2026-01-18 20:18:44', '2026-01-19 01:23:24', '2026-01-18 20:18:44', NULL, NULL);

-- Dumping structure for table db_agrovision.fields
CREATE TABLE IF NOT EXISTS `fields` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area_ha` float DEFAULT NULL,
  `status` enum('Suitable','Not Suitable','Unknown') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unknown',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.fields: ~1 rows (approximately)
INSERT INTO `fields` (`id`, `name`, `location`, `area_ha`, `status`, `notes`, `createdAt`, `updatedAt`) VALUES
	(2, 'Demo Field A', 'Demo Location', 1.25, 'Unknown', 'Auto created by simulator', '2026-01-18 18:33:38', '2026-01-18 18:33:38');

-- Dumping structure for table db_agrovision.missions
CREATE TABLE IF NOT EXISTS `missions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `field_id` int unsigned NOT NULL,
  `drone_id` int unsigned NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `status` enum('planned','running','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'planned',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_missions_field` (`field_id`),
  KEY `idx_missions_drone` (`drone_id`),
  CONSTRAINT `fk_missions_drone` FOREIGN KEY (`drone_id`) REFERENCES `drones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_missions_field` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.missions: ~1 rows (approximately)
INSERT INTO `missions` (`id`, `field_id`, `drone_id`, `name`, `start_time`, `end_time`, `status`, `notes`, `createdAt`, `updatedAt`) VALUES
	(1, 2, 1, 'Mission 2:58:06 AM', '2026-01-18 19:58:06', NULL, 'running', 'Started via Control Panel', '2026-01-18 19:58:06', '2026-01-18 19:58:06');

-- Dumping structure for table db_agrovision.reports
CREATE TABLE IF NOT EXISTS `reports` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `field_id` int unsigned NOT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `result` enum('Suitable','Not Suitable','Unknown') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Unknown',
  `score` float DEFAULT NULL,
  `summary` text COLLATE utf8mb4_unicode_ci,
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_reports_field` (`field_id`),
  KEY `idx_reports_user` (`created_by`),
  CONSTRAINT `fk_reports_field` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_reports_user` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.reports: ~0 rows (approximately)

-- Dumping structure for table db_agrovision.soil_readings
CREATE TABLE IF NOT EXISTS `soil_readings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `field_id` int unsigned NOT NULL,
  `moisture` float NOT NULL DEFAULT '0',
  `temperature` float NOT NULL DEFAULT '0',
  `ph` float DEFAULT NULL,
  `timestamp` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_soil_field` (`field_id`),
  KEY `idx_soil_time` (`timestamp`),
  CONSTRAINT `fk_soil_field` FOREIGN KEY (`field_id`) REFERENCES `fields` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=170 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.soil_readings: ~0 rows (approximately)

-- Dumping structure for table db_agrovision.telemetry
CREATE TABLE IF NOT EXISTS `telemetry` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `drone_id` int unsigned NOT NULL,
  `pitch` float NOT NULL DEFAULT '0',
  `yaw` float NOT NULL DEFAULT '0',
  `roll` float NOT NULL DEFAULT '0',
  `altitude` float DEFAULT NULL,
  `battery` float DEFAULT NULL,
  `timestamp` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_telemetry_drone` (`drone_id`),
  KEY `idx_telemetry_time` (`timestamp`),
  CONSTRAINT `fk_telemetry_drone` FOREIGN KEY (`drone_id`) REFERENCES `drones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=514 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.telemetry: ~0 rows (approximately)

-- Dumping structure for table db_agrovision.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','operator') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'operator',
  `createdAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updatedAt` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_agrovision.users: ~0 rows (approximately)
INSERT INTO `users` (`id`, `name`, `username`, `password`, `role`, `createdAt`, `updatedAt`) VALUES
	(1, 'Zeegma', 'zeegma', 'zeegma123', 'admin', '2026-01-18 16:08:46', '2026-01-18 16:08:46');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
