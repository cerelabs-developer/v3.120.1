-- MySQL dump 10.13  Distrib 8.0.41, for Linux (x86_64)
--
-- Host: 10.10.1.55    Database: Conversation
-- ------------------------------------------------------
-- Server version	8.0.22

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
-- Table structure for table `Conversation`
--

DROP TABLE IF EXISTS `Conversation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Conversation` (
  `C_Id` int NOT NULL AUTO_INCREMENT,
  `C_Query_Root` varchar(255) DEFAULT NULL,
  `Conversation_UUID` varchar(255) DEFAULT NULL,
  `AgentName` varchar(255) DEFAULT NULL,
  `UH_Id` int DEFAULT NULL,
  `Conversation_SCK` varchar(255) DEFAULT NULL,
  `CS_Id` bigint DEFAULT '1',
  `CD_ST_Id` bigint DEFAULT NULL,
  PRIMARY KEY (`C_Id`),
  UNIQUE KEY `C_Id_UNIQUE` (`C_Id`),
  UNIQUE KEY `Conversation_UUID_UNIQUE` (`Conversation_UUID`),
  KEY `index4` (`C_Query_Root`),
  KEY `fk_Conversation_1_idx` (`CS_Id`),
  KEY `idx_cd_st_id` (`CD_ST_Id`),
  CONSTRAINT `fk_Conversation_1` FOREIGN KEY (`CS_Id`) REFERENCES `ConversationStatus` (`CS_Id`),
  CONSTRAINT `fk_Conversation_2` FOREIGN KEY (`CD_ST_Id`) REFERENCES `ConversationDataSourceType` (`CD_ST_Id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ConversationDataSourceType`
--

DROP TABLE IF EXISTS `ConversationDataSourceType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConversationDataSourceType` (
  `ID` int NOT NULL DEFAULT '1',
  `CD_ST_Name` varchar(45) DEFAULT 'Define Folder',
  `CD_ST_Id` bigint DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `CD_ST_Id_UNIQUE` (`CD_ST_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ConversationStatus`
--

DROP TABLE IF EXISTS `ConversationStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConversationStatus` (
  `CS_Id` bigint NOT NULL AUTO_INCREMENT,
  `CS_Name` varchar(45) NOT NULL,
  `CS_Friendly_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`CS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ConversationTask`
--

DROP TABLE IF EXISTS `ConversationTask`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConversationTask` (
  `CT_Id` int NOT NULL AUTO_INCREMENT,
  `C_Id` int NOT NULL,
  `T_Context_key` varchar(255) NOT NULL,
  `CT_Start_Time` datetime NOT NULL,
  `CT_End_Time` datetime DEFAULT NULL,
  PRIMARY KEY (`CT_Id`),
  UNIQUE KEY `CT_Id_UNIQUE` (`CT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'Conversation'
--

--
-- Dumping routines for database 'Conversation'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-15 14:16:20
