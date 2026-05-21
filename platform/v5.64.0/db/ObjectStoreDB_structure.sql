-- MASTER TABLES

--
-- Table structure for table `ObjectStatusMaster`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ObjectStatusMaster`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ObjectStatusMaster` (
  `OSM_Id` bigint unsigned NOT NULL,
  `OSM_Name` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`OSM_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `StorageTypeMaster`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `StorageTypeMaster`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `StorageTypeMaster` (
  `STM_Id` bigint unsigned NOT NULL,
  `STM_Name` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`STM_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `sequence_data`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `sequence_data`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sequence_data` (
  `sequence_name` varchar(255) NOT NULL,
  `sequence_increment` int unsigned NOT NULL DEFAULT '1',
  `sequence_min_value` int unsigned NOT NULL DEFAULT '1',
  `sequence_max_value` bigint unsigned NOT NULL DEFAULT '18446744073709551615',
  `sequence_cur_value` bigint unsigned DEFAULT '1',
  `sequence_cycle` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`sequence_name`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;


-- INSTANCE TABLES

--
-- Table structure for table `ObjectHeader`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ObjectHeader`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ObjectHeader` (
  `OH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `OH_Uuid` char(36) NOT NULL,
  `OH_Type` varchar(200) DEFAULT NULL,
  `OH_Timestamp` datetime DEFAULT NULL,
  `OH_SourceFileName` TEXT DEFAULT NULL,
  `OH_SysFileName` varchar(200) DEFAULT NULL,
  `STM_Id` bigint unsigned NOT NULL DEFAULT '0',
  `OSM_Id` bigint unsigned NOT NULL DEFAULT '0',
  `OH_ObjectContextKey` TEXT DEFAULT NULL,
  PRIMARY KEY (`OH_Id`),
  KEY `idx_OH_Uuid` (`OH_Uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'ObjectStoreDB'
--

DELIMITER ;;
DROP FUNCTION IF EXISTS `nextval`;
CREATE DEFINER=`root`@`localhost` FUNCTION `nextval`(`seq_name` varchar(100)) RETURNS bigint
    READS SQL DATA
BEGIN
DECLARE cur_val bigint(20);

SELECT
	sequence_cur_value INTO cur_val
FROM
	sequence_data
WHERE
	sequence_name = seq_name;

IF cur_val IS NOT NULL THEN
UPDATE
	sequence_data
SET
	sequence_cur_value = IF (
		(sequence_cur_value + sequence_increment) > sequence_max_value,
		IF (
			sequence_cycle = TRUE,
			sequence_min_value,
			NULL
			),
		sequence_cur_value + sequence_increment
		)
WHERE
	sequence_name = seq_name;
END IF;

RETURN cur_val;

END ;;
DELIMITER ;

DROP PROCEDURE IF EXISTS `DeleteObjectStoreData`;

DELIMITER //

CREATE PROCEDURE DeleteObjectStoreData(IN p_ck VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during OSS data delete' AS "RESULT";
        RESIGNAL;
    END;

    START TRANSACTION;
    -- Step 5: ObjectStoreTable
    -- ObjectHeader Deletion
    DELETE FROM ObjectHeader WHERE STM_Id = 5 OR OH_ObjectContextKey = p_ck;
    
    COMMIT;

    SELECT 'Delete OSS data successful' AS "RESULT";
END //

DELIMITER ;


-- Dump completed on 2021-03-10 18:59:09
