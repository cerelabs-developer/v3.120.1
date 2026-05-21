--
-- Table structure for table `WebPageReader`
--

DROP TABLE IF EXISTS `WebPageReader`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WebPageReader` (
  `WPR_Id` int NOT NULL AUTO_INCREMENT,
  `WPR_Url_Path` varchar(255) NOT NULL,
  `WPR_Hashed_Path` varchar(255) NOT NULL,
  `AR_Context_Key` varchar(255) NOT NULL,
  `WPR_File_Sck` varchar(255) NOT NULL,
  `WPR_Parent_Hash` varchar(255) DEFAULT NULL,
  `ARSC_Id` varchar(255) NOT NULL,
  `WPR_Created_At` datetime NOT NULL,
  `WPR_Retry_Count` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`WPR_Id`),
  UNIQUE KEY `WPR_Url_Path_UNIQUE` (`WPR_Url_Path`),
  UNIQUE KEY `WPR_Hashed_Path_UNIQUE` (`WPR_Hashed_Path`),
  UNIQUE KEY `AR_Context_Key_UNIQUE` (`AR_Context_Key`),
  UNIQUE KEY `WPR_File_Sck_UNIQUE` (`WPR_File_Sck`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearWebPageReaderTable`()
BEGIN

TRUNCATE WebPageReader;
    
END ;;
DELIMITER ;