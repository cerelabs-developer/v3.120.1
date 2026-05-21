-- TEMPLATE TABLES

--
-- Table structure for table `ksl`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ksl`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ksl` (
  `ksl_id` int NOT NULL AUTO_INCREMENT,
  `ksl_name` varchar(1000) DEFAULT NULL,
  PRIMARY KEY (`ksl_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `version`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `version`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `version` (
  `version_id` int NOT NULL AUTO_INCREMENT,
  `ksl_id` int DEFAULT NULL,
  `version_name` varchar(1000) NOT NULL,
  `ksl_file` longblob,
  `version_code` varchar(36) NOT NULL,
  `creation_date` datetime NOT NULL,
  PRIMARY KEY (`version_id`),
  KEY `ksl_id` (`ksl_id`),
  CONSTRAINT `version_ibfk_1` FOREIGN KEY (`ksl_id`) REFERENCES `ksl` (`ksl_id`),
  KEY `index6` (`version_code`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- INSTANCE TABLES

--
-- Table structure for table `KO_Header`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `KO_Header`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `KO_Header` (
  `KH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `KO_ContextCode` varchar(255) NOT NULL DEFAULT 'NA',
  `KH_OSS_SCK` varchar(255) NOT NULL DEFAULT 'NA',
  `KH_KslVersionCode` varchar(255) NOT NULL DEFAULT 'NA',
  `KH_UpdatedTimeStamp` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  PRIMARY KEY (`KH_Id`),
  UNIQUE KEY `KH_Id_UNIQUE` (`KH_Id`),
  KEY `index3` (`KO_ContextCode`) USING BTREE,
  KEY `index4` (`KH_OSS_SCK`),
  KEY `index5` (`KH_KslVersionCode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- STORED PROCEDURES

DELIMITER ;;
DROP PROCEDURE IF EXISTS ClearNonNamedKOs;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearNonNamedKOs`()
BEGIN
	DECLARE running_inferences_ksl_vc varchar(255) default "66688ddd-1a27-4684-be33-53cd80d0ebea";
  DECLARE wfe_tl_ksl_vc varchar(255) default "b53019ad-bfec-4eb3-a6c5-9997687120d6";
  DECLARE oe_tl_ksl_vc varchar(255) default "4b9211b8-f85a-4bda-8948-aab23fcd5d8a";
  DELETE FROM KO_Header WHERE KH_KslVersionCode not 
    in (running_inferences_ksl_vc,wfe_tl_ksl_vc,oe_tl_ksl_vc);
END;;
DELIMITER ;