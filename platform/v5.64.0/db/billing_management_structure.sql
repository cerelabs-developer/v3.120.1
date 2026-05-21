-- MySQL dump 10.13  Distrib 8.0.23, for Linux (x86_64)
--
-- Host: 10.10.1.55    Database: BillingManagement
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
-- Table structure for table `AccountUserMapping`
--

DROP TABLE IF EXISTS `AccountUserMapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AccountUserMapping` (
  `AU_Id` int NOT NULL AUTO_INCREMENT,
  `UH_Id` int NOT NULL,
  `KB_Account_Id` varchar(45) NOT NULL,
  PRIMARY KEY (`AU_Id`),
  UNIQUE KEY `AU_Id_UNIQUE` (`AU_Id`),
  UNIQUE KEY `UH_Id_UNIQUE` (`UH_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `FunctionMetric`
--

DROP TABLE IF EXISTS `FunctionMetric`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FunctionMetric` (
  `FM_Id` int NOT NULL AUTO_INCREMENT,
  `F_Id` int NOT NULL,
  `M_Id` int NOT NULL,
  PRIMARY KEY (`FM_Id`),
  UNIQUE KEY `FM_Id_UNIQUE` (`FM_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=328 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `FunctionMetricSubscriptionHeader`
--

DROP TABLE IF EXISTS `FunctionMetricSubscriptionHeader`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FunctionMetricSubscriptionHeader` (
  `FMSH_Id` int NOT NULL AUTO_INCREMENT,
  `FM_Id` int NOT NULL,
  `KB_Metric_Max_Allocation` int NOT NULL,
  `SH_Id` int NOT NULL,
  PRIMARY KEY (`FMSH_Id`),
  UNIQUE KEY `FMSH_Id_UNIQUE` (`FMSH_Id`),
  KEY `fk_FunctionMetricSubscriptionHeader_1_idx` (`SH_Id`),
  CONSTRAINT `fk_FunctionMetricSubscriptionHeader_1` FOREIGN KEY (`SH_Id`) REFERENCES `SubscriptionHeader` (`SH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `KB_Plan`
--

DROP TABLE IF EXISTS `KB_Plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `KB_Plan` (
  `KB_Plan_Id` int NOT NULL AUTO_INCREMENT,
  `KB_Plan_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`KB_Plan_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `KB_Product`
--

DROP TABLE IF EXISTS `KB_Product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `KB_Product` (
  `KB_P_Id` int NOT NULL AUTO_INCREMENT,
  `KB_P_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`KB_P_Id`),
  UNIQUE KEY `KB_P_Id_UNIQUE` (`KB_P_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Metric`
--

DROP TABLE IF EXISTS `Metric`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Metric` (
  `M_Id` int NOT NULL AUTO_INCREMENT,
  `KB_M_Name` varchar(45) NOT NULL,
  `M_Name` longtext NOT NULL,
  PRIMARY KEY (`M_Id`),
  UNIQUE KEY `M_Id_UNIQUE` (`M_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `MetricSource`
--

DROP TABLE IF EXISTS `MetricSource`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MetricSource` (
  `MES_Id` int NOT NULL AUTO_INCREMENT,
  `MES_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`MES_Id`),
  UNIQUE KEY `MES_Id_UNIQUE` (`MES_Id`),
  UNIQUE KEY `MES_Name_UNIQUE` (`MES_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `MetricType`
--

DROP TABLE IF EXISTS `MetricType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MetricType` (
  `MT_Id` int NOT NULL AUTO_INCREMENT,
  `MT_Unit` longtext NOT NULL,
  PRIMARY KEY (`MT_Id`),
  UNIQUE KEY `MT_Id_UNIQUE` (`MT_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `NotificationPurpose`
--

DROP TABLE IF EXISTS `NotificationPurpose`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NotificationPurpose` (
  `NP_Id` int NOT NULL AUTO_INCREMENT,
  `NP_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`NP_Id`),
  UNIQUE KEY `NP_Id_UNIQUE` (`NP_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ProductBusinessUsecase`
--

DROP TABLE IF EXISTS `ProductBusinessUsecase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProductBusinessUsecase` (
  `PBU_Id` int NOT NULL AUTO_INCREMENT,
  `KB_P_Id` int NOT NULL,
  `BU_Id` int NOT NULL,
  PRIMARY KEY (`PBU_Id`),
  UNIQUE KEY `PBU_Id_UNIQUE` (`PBU_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SubscriptionHeader`
--

DROP TABLE IF EXISTS `SubscriptionHeader`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SubscriptionHeader` (
  `SH_Id` int NOT NULL AUTO_INCREMENT,
  `KB_Subscription_Id` varchar(255) NOT NULL,
  `AU_Id` int NOT NULL,
  `PBU_Id` int NOT NULL,
  `KB_StartDate` datetime NOT NULL,
  `KB_EndDate` datetime NOT NULL,
  `KB_Plan_Id` int NOT NULL,
  PRIMARY KEY (`SH_Id`),
  UNIQUE KEY `SH_Id_UNIQUE` (`SH_Id`),
  KEY `fk_SubscriptionHeader_1_idx` (`AU_Id`),
  CONSTRAINT `fk_SubscriptionHeader_1` FOREIGN KEY (`AU_Id`) REFERENCES `AccountUserMapping` (`AU_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TaskMetricUsageRecord`
--

DROP TABLE IF EXISTS `TaskMetricUsageRecord`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TaskMetricUsageRecord` (
  `TUR_Id` int NOT NULL AUTO_INCREMENT,
  `FMSH_Id` int NOT NULL,
  `TUR_UnitConsumed` int NOT NULL,
  `TUR_TotalUnitConsumed` int NOT NULL,
  `TUR_CreationTime` datetime NOT NULL,
  `Task_Id` int NOT NULL,
  `MES_Id` bigint NOT NULL DEFAULT '-1',
  `TUR_Metadata` text,
  PRIMARY KEY (`TUR_Id`),
  UNIQUE KEY `TRL_Id_UNIQUE` (`TUR_Id`),
  KEY `fk_TaskMetricUsageRecord_1_idx` (`FMSH_Id`),
  CONSTRAINT `fk_TaskMetricUsageRecord_1` FOREIGN KEY (`FMSH_Id`) REFERENCES `FunctionMetricSubscriptionHeader` (`FMSH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `UserAccountNotification`
--

DROP TABLE IF EXISTS `UserAccountNotification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserAccountNotification` (
  `UAN_Id` int NOT NULL AUTO_INCREMENT,
  `SH_Id` int NOT NULL,
  `NP_Id` int NOT NULL,
  `UAN_CreationTime` datetime NOT NULL,
  PRIMARY KEY (`UAN_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'BillingManagement'
--

--
-- Dumping routines for database 'BillingManagement'
--
/*!50003 DROP PROCEDURE IF EXISTS `ClearTableRows` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearTableRows`(IN tableName VARCHAR(255))
BEGIN
	-- Check if the table exists
    IF EXISTS (SELECT table_name FROM information_schema.tables WHERE table_name = tableName) THEN
        -- Truncate the table to remove all rows
        SET @truncateQuery = CONCAT('TRUNCATE TABLE ', tableName);
        PREPARE truncateStatement FROM @truncateQuery;
        EXECUTE truncateStatement;
        DEALLOCATE PREPARE truncateStatement;

        SELECT CONCAT('Rows cleared from ', tableName) AS result;
    ELSE
        SELECT CONCAT('Table ', tableName, ' does not exist') AS result;
    END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `InsertIntoFunctionMetric` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `InsertIntoFunctionMetric`()
BEGIN
    INSERT INTO BillingManagement.FunctionMetric (F_Id, M_Id)
    SELECT f.FN_Id, m.M_Id
    FROM AuthServer.Functions f
    CROSS JOIN BillingManagement.Metric m
    WHERE NOT EXISTS (
        SELECT 1
        FROM BillingManagement.FunctionMetric bm
        WHERE bm.F_Id = f.FN_Id
          AND bm.M_Id = m.M_Id
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
