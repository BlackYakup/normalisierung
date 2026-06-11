-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server-Version:               8.4.3 - MySQL Community Server - GPL
-- Server-Betriebssystem:        Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Exportiere Datenbank-Struktur für online_shop
CREATE DATABASE IF NOT EXISTS `online_shop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `online_shop`;

-- Exportiere Struktur von Tabelle online_shop.artikelstamm
CREATE TABLE IF NOT EXISTS `artikelstamm` (
  `artikelnummer` int NOT NULL,
  `artikelbezeichnung` text,
  `einzelpreis` float DEFAULT NULL,
  `hersteller-id` int DEFAULT NULL,
  PRIMARY KEY (`artikelnummer`),
  KEY `FK_artikelstamm_herstellerstamm` (`hersteller-id`),
  CONSTRAINT `FK_artikelstamm_herstellerstamm` FOREIGN KEY (`hersteller-id`) REFERENCES `herstellerstamm` (`hersteller-id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Daten-Export vom Benutzer nicht ausgewählt

-- Exportiere Struktur von Tabelle online_shop.bestelldetail
CREATE TABLE IF NOT EXISTS `bestelldetail` (
  `bestellposition-id` int NOT NULL DEFAULT '1',
  `bestellnummer` int DEFAULT NULL,
  `bestelldatum` date DEFAULT NULL,
  `artikelnummer` int DEFAULT NULL,
  `menge` int DEFAULT NULL,
  PRIMARY KEY (`bestellposition-id`),
  KEY `FK_bestelldetail_normalisierte_bestelldatei` (`bestellnummer`),
  KEY `FK_bestelldetail_artikelstamm` (`artikelnummer`),
  CONSTRAINT `FK_bestelldetail_artikelstamm` FOREIGN KEY (`artikelnummer`) REFERENCES `artikelstamm` (`artikelnummer`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `FK_bestelldetail_normalisierte_bestelldatei` FOREIGN KEY (`bestellnummer`) REFERENCES `normalisierte_bestelldatei` (`bestellnummer`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Daten-Export vom Benutzer nicht ausgewählt

-- Exportiere Struktur von Tabelle online_shop.herstellerstamm
CREATE TABLE IF NOT EXISTS `herstellerstamm` (
  `hersteller-id` int NOT NULL,
  `hersteller` text,
  `hersteller-land` text,
  PRIMARY KEY (`hersteller-id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Daten-Export vom Benutzer nicht ausgewählt

-- Exportiere Struktur von Tabelle online_shop.kundenstamm
CREATE TABLE IF NOT EXISTS `kundenstamm` (
  `KdNr` int NOT NULL DEFAULT '1',
  `KdVName` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `KdNName` text,
  `Straße` text,
  `PLZ` text,
  `Ort` text,
  `Land` text,
  PRIMARY KEY (`KdNr`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Daten-Export vom Benutzer nicht ausgewählt

-- Exportiere Struktur von Tabelle online_shop.normalisierte_bestelldatei
CREATE TABLE IF NOT EXISTS `normalisierte_bestelldatei` (
  `bestellnummer` int NOT NULL DEFAULT '1001',
  `KdNr` int DEFAULT NULL,
  `versandkosten` float DEFAULT NULL,
  `gesamtkosten` double DEFAULT NULL,
  PRIMARY KEY (`bestellnummer`),
  KEY `FK_normalisierte_bestelldatei_kundenstamm` (`KdNr`),
  CONSTRAINT `FK_normalisierte_bestelldatei_kundenstamm` FOREIGN KEY (`KdNr`) REFERENCES `kundenstamm` (`KdNr`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Daten-Export vom Benutzer nicht ausgewählt

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
