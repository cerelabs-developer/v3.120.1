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
-- Dumping data for table `KB_Plan`
--

LOCK TABLES `KB_Plan` WRITE;
/*!40000 ALTER TABLE `KB_Plan` DISABLE KEYS */;
INSERT INTO `KB_Plan` VALUES (1,'GenericBusinessUsecase-Basic-Monthly'),(2,'GenericBusinessUsecase-Basic-Yearly'),(3,'GenericBusinessUsecase-Advanced-Monthly'),(4,'GenericBusinessUsecase-Advanced-Yearly');
/*!40000 ALTER TABLE `KB_Plan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `KB_Product`
--

LOCK TABLES `KB_Product` WRITE;
/*!40000 ALTER TABLE `KB_Product` DISABLE KEYS */;
INSERT INTO `KB_Product` VALUES (1,'GenericBusinessUsecase');
/*!40000 ALTER TABLE `KB_Product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `Metric`
--

LOCK TABLES `Metric` WRITE;
/*!40000 ALTER TABLE `Metric` DISABLE KEYS */;
INSERT INTO `Metric` VALUES (1,'No_Of_Tokens','');
INSERT INTO `Metric` VALUES (2,'No_Of_Pages','');
INSERT INTO `Metric` VALUES (3,'No_Of_Summary','');
/*!40000 ALTER TABLE `Metric` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `MetricSource`
--

LOCK TABLES `MetricSource` WRITE;
/*!40000 ALTER TABLE `MetricSource` DISABLE KEYS */;
INSERT INTO `MetricSource` VALUES (2,'gpt 3_5'),(1,'gpt 4'),(7,'gpt 4 turbo'),(3,'gpt 4-o'),(4,'gpt 4-o-mini'),(6,'llama 3.1-8b-fp16'),(5,'llama 3.1-8b-q4'),(8,'text-embedding-ada-002');
/*!40000 ALTER TABLE `MetricSource` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `MetricType`
--

LOCK TABLES `MetricType` WRITE;
/*!40000 ALTER TABLE `MetricType` DISABLE KEYS */;
INSERT INTO `MetricType` VALUES (1,'BillingUnit'),(2,'CostUnit');
/*!40000 ALTER TABLE `MetricType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ProductBusinessUsecase`
--

LOCK TABLES `ProductBusinessUsecase` WRITE;
/*!40000 ALTER TABLE `ProductBusinessUsecase` DISABLE KEYS */;
INSERT INTO `ProductBusinessUsecase` VALUES (1,1,1);
/*!40000 ALTER TABLE `ProductBusinessUsecase` ENABLE KEYS */;
UNLOCK TABLES;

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