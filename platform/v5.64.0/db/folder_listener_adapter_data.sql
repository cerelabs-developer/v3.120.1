-- MySQL dump 10.13  Distrib 8.0.27, for Linux (x86_64)
--
-- Host: localhost    Database: Adapter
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
-- Dumping data for table `AdapterConfigurationVariable`
--

LOCK TABLES `AdapterConfigurationVariable` WRITE, `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterConfigurationVariable` DISABLE KEYS */;
/*!40000 ALTER TABLE `AdapterType` DISABLE KEYS */;
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'SEND_INPUT_TO','1');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'NO_OF_WORKERS_FOR_READING_FILES_FROM_FOLDER','1');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'BATCH_SIZE_FOR_READING_FILES','2');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'SLEEP_TIME_BETWEEN_BATCH_FOR_READING_FILES_IN_SECONDS','20');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'SLEEP_TIME_BETWEEN_FILES_FOR_READING_IN_SECONDS','180');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'NO_OF_WORKERS_FOR_OBSERVER','1');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'READ_ENVIRONMENT_VARIABLES_AGAIN_IN_SECONDS','30');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'START_TIME','09:00:00');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'END_TIME','19:00:00');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'SLEEP_TIME_FOR_CHECKING_SCHEDULE_TIME_IN_SECONDS','300');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'TASK_ADAPTER_API_URL','http://dtect-task-adapter:5011');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'USER_ID','1');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'USER_ACCESS_TOKEN','2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5BkzK8q0JzWOpAe+b4aatLJvGdjXQ8IsVHgqzzJePaT+6vpGmnL1krzvTFrGGD1RFJUMiBtrTJx0pknYH7i4fKvnUFudt6eOSqVjSPLwBzQQUOOdBIzSmJX/xTs4tZWm7znmT3gJk3WWdVP2wk3fwT/XgHohWrV8SuNjfROWuUlk=');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'FLA_FOLDER_TYPE','Other');

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`,`ACV_Variable_Name`,`ACV_Variable_Value`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'),'READ_NESTED_FOLDERS','True');

/*!40000 ALTER TABLE `AdapterConfigurationVariable` ENABLE KEYS */;
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;