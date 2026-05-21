--
-- Table structure for table `FolderListenerAdapterFolder`
--

DROP TABLE IF EXISTS `FolderListenerAdapterFolder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FolderListenerAdapterFolder` (
  `FLAF_Id` bigint NOT NULL AUTO_INCREMENT,
  `FLAF_Parent_Folder_FLAF_Id` bigint NOT NULL,
  `FLAF_Folder_Name` varchar(255) NOT NULL,
  `FLAF_Folder_Path` text NOT NULL,
  `FLAF_Folder_Path_Hashed` varchar(255) NOT NULL,
  `FLAF_Folder_Creation_Date_Time` datetime DEFAULT NULL,
  `FLAF_Folder_Modified_Date_Time` datetime DEFAULT NULL,
  `FLAF_Folder_Access_Date_Time` datetime DEFAULT NULL,
  `FLAF_Meta_Data` text,
  PRIMARY KEY (`FLAF_Id`),
  UNIQUE KEY `FLAF_Id_UNIQUE` (`FLAF_Id`),
  UNIQUE KEY `FLAF_Folder_Path_Hashed_UNIQUE` (`FLAF_Folder_Path_Hashed`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AdapterRequestDataObject_FolderListenerAdapter`
--

DROP TABLE IF EXISTS `AdapterRequestDataObject_FolderListenerAdapter`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AdapterRequestDataObject_FolderListenerAdapter` (
  `ARDO_Id` bigint NOT NULL AUTO_INCREMENT,
  `FLAF_Id` bigint NOT NULL,
  `ARDO_Context_Key` varchar(255) DEFAULT NULL,
  `ARDO_Data_Object_Name` varchar(255) NOT NULL,
  `ARDO_Data_Object_Format` varchar(10) NOT NULL,
  `ARDOFLA_Data_Object_Path` text NOT NULL,
  `ARDOFLA_Data_Object_Path_Hashed` varchar(255) NOT NULL,
  `ARDO_Data_Object_Creation_Date_Time` datetime DEFAULT NULL,
  `ARDO_Data_Object_Modified_Date_Time` datetime DEFAULT NULL,
  `ARDO_Data_Object_Access_Date_Time` datetime DEFAULT NULL,
  `ARDOFLA_Meta_Data` text,
  `ARSC_Id` smallint DEFAULT '-1',
  `ARDOFLA_Request_Sent_Timestamp` datetime DEFAULT NULL,
  `ARDOFLA_Output_Received_Timestamp` datetime DEFAULT NULL,
  `ARDOFLA_Possible_Retry` smallint DEFAULT NULL,
  PRIMARY KEY (`ARDO_Id`),
  UNIQUE KEY `ARDOFLA_Data_Object_Path_Hashed_UNIQUE` (`ARDOFLA_Data_Object_Path_Hashed`),
  UNIQUE KEY `ARDO_Id_UNIQUE` (`ARDO_Id`),
  UNIQUE KEY `ARDO_Context_Key_UNIQUE` (`ARDO_Context_Key`),
  KEY `fk_AdapterRequestDataObject_FolderListenerAdapter_1_idx` (`FLAF_Id`),
  CONSTRAINT `fk_AdapterRequestDataObject_FolderListenerAdapter_1` FOREIGN KEY (`FLAF_Id`) REFERENCES `FolderListenerAdapterFolder` (`FLAF_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearAllFolderListenerTables`()
BEGIN

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE AdapterRequestDataObject_FolderListenerAdapter;
TRUNCATE FolderListenerAdapterFolder;
SET FOREIGN_KEY_CHECKS = 1;
    
END ;;
DELIMITER ;