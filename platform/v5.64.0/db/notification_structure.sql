-- MySQL dump 10.13  Distrib 8.0.27, for Linux (x86_64)
--
-- Host: localhost    Database: Notification
-- ------------------------------------------------------
-- Server version	8.0.27

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `CommunicationType`
--

DROP TABLE IF EXISTS `CommunicationType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CommunicationType` (
  `CT_Id` bigint NOT NULL AUTO_INCREMENT,
  `CT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CT_Id`),
  UNIQUE KEY `NT_Id_UNIQUE` (`CT_Id`),
  UNIQUE KEY `NT_Name_UNIQUE` (`CT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `NotificationStatus`
--

DROP TABLE IF EXISTS `NotificationStatus`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NotificationStatus` (
  `NS_Id` smallint NOT NULL AUTO_INCREMENT,
  `NS_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`NS_Id`),
  UNIQUE KEY `NS_Id_UNIQUE` (`NS_Id`),
  UNIQUE KEY `NS_Name_UNIQUE` (`NS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `NotificationFunction`
--

DROP TABLE IF EXISTS `NotificationFunction`;
/*!40101 SET @saved_cs_client = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NotificationFunction` (
  `FNT_Id` bigint NOT NULL AUTO_INCREMENT,
  `FN_Id` bigint NOT NULL DEFAULT '-1',
  `CT_Id` bigint NOT NULL DEFAULT '-1',
  `UH_Id` bigint NOT NULL DEFAULT '-1',
  PRIMARY KEY (`FNT_Id`),
  UNIQUE KEY `FNT_Id_UNIQUE` (`FNT_Id`),
  KEY `fk_NotificationFunction_1_idx` (`CT_Id`),
  KEY `fk_NotificationFunction_2_idx` (`FN_Id`),
  CONSTRAINT `fk_NotificationFunction_1` FOREIGN KEY (`CT_Id`) REFERENCES `CommunicationType` (`CT_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Notifications`
--

DROP TABLE IF EXISTS `Notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Notifications` (
  `N_Id` bigint AUTO_INCREMENT,
  `FNT_Id` bigint NOT NULL,
  `NS_Id` smallint NOT NULL,
  `N_ContextKey` varchar(255) NOT NULL DEFAULT 'NA',
  `N_Creation_Time` datetime NOT NULL,
  `N_Updation_Time` datetime NOT NULL,
  `N_Parameters` text,
  PRIMARY KEY (`N_Id`),
  UNIQUE KEY `N_Id_UNIQUE` (`N_Id`),
  UNIQUE KEY `N_ContextKey_UNIQUE` (`N_ContextKey`),
  KEY `fk_NotificationFunction_idx` (`FNT_Id`),
  CONSTRAINT `fk_NotificationFunction_idx` FOREIGN KEY (`FNT_Id`) REFERENCES `NotificationFunction` (`FNT_Id`),
  KEY `fk_NotificationStatus_idx` (`NS_Id`),
  CONSTRAINT `fk_NotificationStatus_idx` FOREIGN KEY (`NS_Id`) REFERENCES `NotificationStatus` (`NS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `NotificationLog`
--

DROP TABLE IF EXISTS `NotificationLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NotificationLog` (
  `NL_Id` bigint NOT NULL AUTO_INCREMENT,
  `N_Id` bigint NOT NULL,
  `NL_Updation_Time` datetime NOT NULL,
  PRIMARY KEY (`NL_Id`),
  UNIQUE KEY `NL_Id_UNIQUE` (`NL_Id`),
  KEY `fk_Notification_idx` (`N_Id`),
  CONSTRAINT `fk_Notification_idx` FOREIGN KEY (`N_Id`) REFERENCES `Notifications` (`N_Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
