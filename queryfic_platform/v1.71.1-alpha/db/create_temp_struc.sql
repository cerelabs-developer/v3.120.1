-- MySQL dump 10.13  Distrib 8.0.29, for Linux (x86_64)
--
-- Host: localhost    Database: CreateTempTable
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
-- Dumping routines for database 'CreateTempTable'
--
/*!50003 DROP PROCEDURE IF EXISTS `CreateTable` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `CreateTable`(
    IN table_name VARCHAR(255),
    IN column_names JSON
)
BEGIN
    DECLARE column_definition TEXT;
    DECLARE column_name VARCHAR(255);
    DECLARE i INT DEFAULT 0;
    DECLARE column_count INT;

    SET column_definition = '`id` INT AUTO_INCREMENT PRIMARY KEY';
    SET column_count = JSON_LENGTH(column_names);
    WHILE i < column_count DO
        SET column_name = JSON_UNQUOTE(JSON_EXTRACT(column_names, CONCAT('$[', i, ']')));
        SET column_definition = CONCAT(column_definition, ', `', column_name, '` TEXT');
        SET i = i + 1;
    END WHILE;

    SET @drop_query = CONCAT('DROP TABLE IF EXISTS ', table_name);
    PREPARE drop_stmt FROM @drop_query;
    EXECUTE drop_stmt;
    DEALLOCATE PREPARE drop_stmt;

    SET @create_query = CONCAT('CREATE TABLE ', table_name, ' (', column_definition, ') ENGINE=InnoDB DEFAULT CHARSET=utf8');
    PREPARE create_stmt FROM @create_query;
    EXECUTE create_stmt;
    DEALLOCATE PREPARE create_stmt;

    SELECT 'Table created successfully' AS Status;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `ExecuteQuery` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ExecuteQuery`(IN queryString TEXT)
BEGIN
    -- Prepare and execute the dynamic SQL query
    SET @sql = queryString;
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `InsertRows` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `InsertRows`(
    IN table_name VARCHAR(255),
    IN column_names JSON,
    IN table_data_entries JSON
)
BEGIN
    DECLARE column_list TEXT;
    DECLARE data_values TEXT;
    DECLARE i INT DEFAULT 0;
    DECLARE entry_count INT;
    DECLARE j INT DEFAULT 0;
    DECLARE column_count INT;
    
    SET column_list = '';
    SET data_values = '';
    SET entry_count = JSON_LENGTH(table_data_entries);

    WHILE i < entry_count DO
        SET data_values = CONCAT(data_values, '(');
        SET column_list = '';
        
        SET j = 0;
        SET column_count = 0;
        SET column_count = JSON_LENGTH(column_names);

        WHILE j < column_count DO
            SET column_list = CONCAT(column_list, IF(column_list = '', '', ', '), '`', JSON_UNQUOTE(JSON_EXTRACT(column_names, CONCAT('$[', j, ']'))), '`');
            SET data_values = CONCAT(data_values, IF(j = 0, '', ', '), "'", JSON_UNQUOTE(JSON_EXTRACT(table_data_entries, CONCAT('$[', i, '][', j, ']'))), "'");
            SET j = j + 1;
        END WHILE;

        SET data_values = CONCAT(data_values, ')');
        SET i = i + 1;

        SET @insert_query = CONCAT('INSERT INTO ', table_name, ' (', column_list, ') VALUES ', data_values);
        PREPARE insert_stmt FROM @insert_query;
        EXECUTE insert_stmt;
        DEALLOCATE PREPARE insert_stmt;
        
        SET data_values = '';  -- Reset data_values for the next iteration
    END WHILE;

    SELECT 'Rows inserted successfully' AS Status;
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

-- Dump completed on 2024-05-16  9:17:45
