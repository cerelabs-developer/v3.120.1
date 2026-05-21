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
-- Table structure for table `AdapterConfigurationCode`
--

DROP TABLE IF EXISTS `AdapterConfigurationCode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterConfigurationCode` (
  `ACC_Id` smallint NOT NULL,
  `ACC_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`ACC_Id`),
  UNIQUE KEY `ACC_Id_UNIQUE` (`ACC_Id`),
  UNIQUE KEY `ACC_Name_UNIQUE` (`ACC_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterConfigurationVariable`
--

DROP TABLE IF EXISTS `AdapterConfigurationVariable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterConfigurationVariable` (
  `ACV_Id` bigint NOT NULL AUTO_INCREMENT,
  `ATY_Id` smallint NOT NULL,
  `ACV_Variable_Name` varchar(255) NOT NULL,
  `ACV_Variable_Value` text NOT NULL,
  `ACC_Id` smallint DEFAULT NULL,
  PRIMARY KEY (`ACV_Id`),
  UNIQUE KEY `ACV_Id_UNIQUE` (`ACV_Id`),
  KEY `fk_AdapterConfigurationVariable_1_idx` (`ATY_Id`),
  KEY `fk_AdapterConfigurationVariable_2_idx` (`ACC_Id`),
  CONSTRAINT `fk_AdapterConfigurationVariable_1` FOREIGN KEY (`ATY_Id`) REFERENCES `AdapterType` (`ATY_Id`),
  CONSTRAINT `fk_AdapterConfigurationVariable_2` FOREIGN KEY (`ACC_Id`) REFERENCES `AdapterConfigurationCode` (`ACC_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterConnectionParameter`
--

DROP TABLE IF EXISTS `AdapterConnectionParameter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterConnectionParameter` (
  `ACP_Id` bigint NOT NULL AUTO_INCREMENT,
  `ATY_Id` smallint NOT NULL,
  `ACP_UUID` varchar(255) NOT NULL,
  `ACP_Access_Token` text NOT NULL,
  `ACP_Access_Token_Creation_Date_Time` datetime NOT NULL,
  `ACP_Access_Token_Last_Used_Date_Time` datetime DEFAULT NULL,
  `ACPS_Id` smallint NOT NULL,
  `ACP_Meta_Data` text,
  `ACP_Refresh_Token_UUID` VARCHAR(255) DEFAULT NULL,
  `ACP_Refresh_Token` TEXT DEFAULT NULL,
  `ACP_Refresh_Token_Creation_Date_Time` DATETIME DEFAULT NULL,
  `ACP_Refresh_Token_Last_Used_Date_Time` DATETIME DEFAULT NULL,
  PRIMARY KEY (`ACP_Id`),
  UNIQUE KEY `AAT_Id_UNIQUE` (`ACP_Id`),
  UNIQUE KEY `AAT_UUID_UNIQUE` (`ACP_UUID`),
  UNIQUE KEY `ACP_Refresh_Token_UUID_UNIQUE` (`ACP_Refresh_Token_UUID`),
  KEY `fk_AdapterConnectionParameter_1_idx` (`ATY_Id`),
  KEY `fk_AdapterConnectionParameter_2_idx` (`ACPS_Id`),
  CONSTRAINT `fk_AdapterConnectionParameter_1` FOREIGN KEY (`ATY_Id`) REFERENCES `AdapterType` (`ATY_Id`),
  CONSTRAINT `fk_AdapterConnectionParameter_2` FOREIGN KEY (`ACPS_Id`) REFERENCES `AdapterConnectionParameterStatus` (`ACPS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterConnectionParameterStatus`
--

DROP TABLE IF EXISTS `AdapterConnectionParameterStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterConnectionParameterStatus` (
  `ACPS_Id` smallint NOT NULL AUTO_INCREMENT,
  `ACPS_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ACPS_Id`),
  UNIQUE KEY `ACPS_Id_UNIQUE` (`ACPS_Id`),
  UNIQUE KEY `ACPS_Name_UNIQUE` (`ACPS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterRequest`
--

DROP TABLE IF EXISTS `AdapterRequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterRequest` (
  `AR_Id` bigint NOT NULL AUTO_INCREMENT,
  `ATY_Id` smallint NOT NULL,
  `AR_Context_Key` varchar(255) NOT NULL,
  `AR_Request_Sent_Timestamp` datetime DEFAULT NULL,
  `AR_Output_Received_Timestamp` datetime DEFAULT NULL,
  `AR_Possible_Retry` smallint DEFAULT '0',
  `AR_Metadata` text,
  PRIMARY KEY (`AR_Id`),
  UNIQUE KEY `AR_Id_UNIQUE` (`AR_Id`),
  UNIQUE KEY `AR_Context_Key_UNIQUE` (`AR_Context_Key`),
  KEY `fk_AdapterRequest_1_idx` (`ATY_Id`),
  CONSTRAINT `fk_AdapterRequest_1` FOREIGN KEY (`ATY_Id`) REFERENCES `AdapterType` (`ATY_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterRequestDataObject`
--

DROP TABLE IF EXISTS `AdapterRequestDataObject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterRequestDataObject` (
  `ARDO_Id` bigint NOT NULL AUTO_INCREMENT,
  `ATY_Id` smallint NOT NULL,
  `AR_Context_Key` varchar(255) NOT NULL,
  `ARDO_Context_Key` varchar(255) DEFAULT NULL,
  `ARDO_Data_Object_Path` TEXT DEFAULT NULL,
  `ARDO_Data_Object_Path_Hashed` VARCHAR(255) DEFAULT NULL,
  `ARDO_Data_Object_Name` varchar(255) NOT NULL,
  `ARDO_Data_Object_Format` varchar(10) NOT NULL,
  `ARDO_Data_Object_Creation_Date_Time` datetime DEFAULT NULL,
  `ARDO_Data_Object_Modified_Date_Time` datetime DEFAULT NULL,
  `ARDO_Data_Object_Access_Date_Time` datetime DEFAULT NULL,
  `ARDO_Data_Object_Meta_Data` text,
  `ARSC_Id` smallint DEFAULT '-1',
  `ARDO_Request_Sent_Timestamp` datetime DEFAULT NULL,
  `ARDO_Output_Received_Timestamp` datetime DEFAULT NULL,
  `ARDO_Possible_Retry` smallint DEFAULT NULL,
  PRIMARY KEY (`ARDO_Id`),
  UNIQUE KEY `ADO_Id_UNIQUE` (`ARDO_Id`),
  UNIQUE KEY `ARDO_Context_Key_UNIQUE` (`ARDO_Context_Key`),
  UNIQUE INDEX `ARDO_Data_Object_Path_UNIQUE` (`ARDO_Data_Object_Path_Hashed`),
  KEY `fk_AdapterRequestDataObject_1_idx` (`ATY_Id`),
  KEY `fk_AdapterRequestDataObject_2_idx` (`AR_Context_Key`),
  KEY `fk_AdapterRequestDataObject_4_idx` (`ARDO_Data_Object_Name`),
  CONSTRAINT `fk_AdapterRequestDataObject_1` FOREIGN KEY (`ATY_Id`) REFERENCES `AdapterType` (`ATY_Id`),
  CONSTRAINT `fk_AdapterRequestDataObject_2` FOREIGN KEY (`AR_Context_Key`) REFERENCES `AdapterRequest` (`AR_Context_Key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterRequestLog`
--

DROP TABLE IF EXISTS `AdapterRequestLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterRequestLog` (
  `ARL_Id` bigint NOT NULL AUTO_INCREMENT,
  `ATY_Id` smallint NOT NULL,
  `AR_Context_Key` varchar(255) NOT NULL,
  `ARDO_Id` bigint NOT NULL,
  `ARDO_Context_Key` varchar(255) NOT NULL,
  `ARSC_Id` smallint NOT NULL,
  `ARL_Timestamp` datetime NOT NULL,
  PRIMARY KEY (`ARL_Id`),
  UNIQUE KEY `ATL_Id_UNIQUE` (`ARL_Id`),
  KEY `fk_AdapterRequestLog_1_idx` (`ATY_Id`),
  KEY `fk_AdapterRequestLog_2_idx` (`AR_Context_Key`),
  KEY `fk_AdapterRequestLog_3_idx` (`ARDO_Id`),
  KEY `fk_AdapterRequestLog_4_idx` (`ARSC_Id`),
  CONSTRAINT `fk_AdapterRequestLog_1` FOREIGN KEY (`ATY_Id`) REFERENCES `AdapterType` (`ATY_Id`),
  CONSTRAINT `fk_AdapterRequestLog_2` FOREIGN KEY (`AR_Context_Key`) REFERENCES `AdapterRequest` (`AR_Context_Key`),
  CONSTRAINT `fk_AdapterRequestLog_3` FOREIGN KEY (`ARDO_Id`) REFERENCES `AdapterRequestDataObject` (`ARDO_Id`),
  CONSTRAINT `fk_AdapterRequestLog_4` FOREIGN KEY (`ARSC_Id`) REFERENCES `AdapterRequestStatusCode` (`ARSC_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterRequestStatusCode`
--

DROP TABLE IF EXISTS `AdapterRequestStatusCode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterRequestStatusCode` (
  `ARSC_Id` smallint NOT NULL AUTO_INCREMENT,
  `ATY_Id` smallint NOT NULL,
  `ARSC_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ARSC_Id`),
  UNIQUE KEY `ASC_Id_UNIQUE` (`ARSC_Id`),
  UNIQUE KEY `ASC_Name_UNIQUE` (`ARSC_Name`),
  KEY `fk_AdapterRequestStatusCode_1_idx` (`ATY_Id`),
  CONSTRAINT `fk_AdapterRequestStatusCode_1` FOREIGN KEY (`ATY_Id`) REFERENCES `AdapterType` (`ATY_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterType`
--

DROP TABLE IF EXISTS `AdapterType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterType` (
  `ATY_Id` smallint NOT NULL AUTO_INCREMENT,
  `ATY_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ATY_Id`),
  UNIQUE KEY `ATY_Id_UNIQUE` (`ATY_Id`),
  UNIQUE KEY `ATY_Name_UNIQUE` (`ATY_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'Adapter'
--
/*!50003 DROP PROCEDURE IF EXISTS `ClearAllAdapterTables` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearAllAdapterTables`()
BEGIN

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE AdapterConnectionParameter;
TRUNCATE AdapterRequest;
TRUNCATE AdapterRequestDataObject;
TRUNCATE AdapterRequestLog;
SET FOREIGN_KEY_CHECKS = 1;
    
END ;;
DELIMITER ;

DROP PROCEDURE IF EXISTS `DeleteAdapterData`;

DELIMITER //

CREATE PROCEDURE `DeleteAdapterData`(IN CK VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during Adapter data delete' AS "RESULT";
        RESIGNAL;
    END;

    START TRANSACTION;
    -- Step 2: Adapter Database
    -- AdapterRequestLog Deletion
    DELETE FROM AdapterRequestLog WHERE AR_Context_Key = CK;

    -- AdapterRequestDataObject Deletion
    DELETE FROM AdapterRequestDataObject WHERE AR_Context_Key = CK;

    -- AdapterRequest Deletion
    DELETE FROM AdapterRequest WHERE AR_Context_Key = CK;

    COMMIT;

    SELECT 'Delete Adapter data successful' AS "RESULT";
END //

DELIMITER ;

/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ClearAllFolderListenerTables` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
