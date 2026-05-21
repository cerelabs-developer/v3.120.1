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
-- Dumping data for table `ConversationDataSourceType`
--

LOCK TABLES `ConversationDataSourceType` WRITE;
/*!40000 ALTER TABLE `ConversationDataSourceType` DISABLE KEYS */;
INSERT INTO `ConversationDataSourceType` VALUES (1,'Defined Folder',1),(2,'Set of Files',2),(3,'Knowledge Base',3);
/*!40000 ALTER TABLE `ConversationDataSourceType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `ConversationStatus`
--

LOCK TABLES `ConversationStatus` WRITE;
/*!40000 ALTER TABLE `ConversationStatus` DISABLE KEYS */;
INSERT INTO `ConversationStatus` VALUES (1,'active','Active'),(2,'deleted','Deleted');
/*!40000 ALTER TABLE `ConversationStatus` ENABLE KEYS */;
UNLOCK TABLES;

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

-- Dump completed on 2025-09-15 14:16:51
