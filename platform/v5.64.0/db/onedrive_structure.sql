--
-- Table structure for table `OneDriveFolder`
--

DROP TABLE IF EXISTS `OneDriveFolder`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OneDriveFolder` (
  `ODF_Id` BIGINT NOT NULL AUTO_INCREMENT,
  `ODF_Parent_Folder_Id` VARCHAR(255) NOT NULL DEFAULT '-1',
  `ATY_Id` SMALLINT NOT NULL,
  `ODF_Folder_Id` VARCHAR(255) NOT NULL,
  `ODF_Folder_Name` VARCHAR(255) NOT NULL,
  `ODF_Folder_Path` TEXT NOT NULL,
  `ODF_Folder_Path_Hashed` VARCHAR(255) NOT NULL,
  `ODF_Folder_Creation_Date_Time` DATETIME NULL DEFAULT NULL,
  `ODF_Folder_Modified_Date_Time` DATETIME NULL DEFAULT NULL,
  `ODF_Folder_Access_Date_Time` DATETIME NULL DEFAULT NULL,
  `ODF_Folder_Metadata` BLOB NULL DEFAULT NULL,
  PRIMARY KEY (`ODF_Id`),
  UNIQUE KEY `ODF_Folder_Id_UNIQUE` (`ODF_Folder_Id` ASC) VISIBLE,
  UNIQUE KEY `ODF_Folder_Path_Hashed_UNIQUE` (`ODF_Folder_Path_Hashed` ASC) VISIBLE,
  KEY `ATY_Id_idx` (`ATY_Id` ASC) VISIBLE,
  CONSTRAINT `ATY_Id`
    FOREIGN KEY (`ATY_Id`)
    REFERENCES `AdapterType` (`ATY_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `OneDriveDataObject`
--

DROP TABLE IF EXISTS `OneDriveDataObject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OneDriveDataObject` (
  `ODDO_Id` BIGINT NOT NULL AUTO_INCREMENT,
  `ODDO_Data_Object_Id` VARCHAR(255) NOT NULL,
  `ODDO_Data_Object_Name` VARCHAR(255) NOT NULL,
  `ODDO_Data_Object_Format` VARCHAR(255) NOT NULL,
  `ODDO_Data_Object_Path` TEXT NOT NULL,
  `ODDO_Data_Object_Path_Hashed` VARCHAR(255) NOT NULL,
  `ODDO_Data_Object_Creation_Date_Time` DATETIME NULL DEFAULT NULL,
  `ODDO_Data_Object_Modified_Date_Time` DATETIME NULL DEFAULT NULL,
  `ODDO_Data_Object_Access_Date_Time` DATETIME NULL DEFAULT NULL,
  `ODDO_Data_Object_Parent_Folder_Id` VARCHAR(255) NULL DEFAULT NULL,
  `ODDO_Data_Object_Meta_Data` TEXT NULL DEFAULT NULL,
  `AR_Context_Key` VARCHAR(255) NULL DEFAULT NULL,
  `ARSC_Id` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`ODDO_Id`),
  UNIQUE KEY `ODDO_Id_UNIQUE` (`ODDO_Id` ASC) VISIBLE,
  UNIQUE KEY `ODDO_Data_Object_Id_UNIQUE` (`ODDO_Data_Object_Id` ASC) VISIBLE,
  UNIQUE KEY `ODDO_Data_Object_Path_Hashed_UNIQUE` (`ODDO_Data_Object_Path_Hashed` ASC) VISIBLE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `OneDriveDataObject`
--

DROP TABLE IF EXISTS `OneDriveDeltaToken`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OneDriveDeltaToken` (
  `ODDT_Id` BIGINT NOT NULL AUTO_INCREMENT,
  `ODDT_URL` TEXT NOT NULL,
  `ODDT_Timestamp` DATETIME NOT NULL,
  PRIMARY KEY (`ODDT_Id`),
  UNIQUE INDEX `ODDT_Id_UNIQUE` (`ODDT_Id` ASC) VISIBLE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearAllOneDriveAdapterTables`()
BEGIN

TRUNCATE OneDriveFolder;
TRUNCATE OneDriveDataObject;
TRUNCATE OneDriveDeltaToken;
    
END ;;
DELIMITER ;