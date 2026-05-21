--
-- Table structure for table `Content_Template`
--

DROP TABLE IF EXISTS `Content_Template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_Template` (
  `CTemplate_Id` bigint NOT NULL AUTO_INCREMENT,
  `CTemplate_Name` varchar(255) NOT NULL,
  `CTemplate_Data` varchar(255) NOT NULL,
  PRIMARY KEY (`CTemplate_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ContentStatus`
--

DROP TABLE IF EXISTS `ContentStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContentStatus` (
  `CS_Id` bigint NOT NULL AUTO_INCREMENT,
  `CS_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CS_Id`),
  UNIQUE KEY `CS_Id_UNIQUE` (`CS_Id`),
  UNIQUE KEY `CS_Name_UNIQUE` (`CS_Name`),
  KEY `CS_Id_INDEX` (`CS_Id`),
  KEY `CS_Name_INDEX` (`CS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ContentType`
--

DROP TABLE IF EXISTS `ContentType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContentType` (
  `CT_Id` bigint NOT NULL AUTO_INCREMENT,
  `CT_Name` varchar(255) NOT NULL,
  `CT_Friendly_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CT_Id`),
  UNIQUE KEY `CT_Id_UNIQUE` (`CT_Id`),
  UNIQUE KEY `CT_Name_UNIQUE` (`CT_Name`),
  UNIQUE KEY `CT_Friendly_Name_UNIQUE` (`CT_Friendly_Name`),
  KEY `CT_Id_INDEX` (`CT_Id`),
  KEY `CT_Name_INDEX` (`CT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ContentRenderType`
--

DROP TABLE IF EXISTS `ContentRenderType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContentRenderType` (
  `CRT_Id` bigint NOT NULL AUTO_INCREMENT,
  `CRT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CRT_Id`),
  UNIQUE KEY `CRT_Id_UNIQUE` (`CRT_Id`),
  UNIQUE KEY `CRT_Name_UNIQUE` (`CRT_Name`),
  KEY `CRT_Id_INDEX` (`CRT_Id`),
  KEY `CRT_Name_INDEX` (`CRT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content`
--

DROP TABLE IF EXISTS `Content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content` (
  `C_Id` bigint NOT NULL AUTO_INCREMENT,
  `UH_Id` bigint DEFAULT NULL,
  `CS_Id` bigint NOT NULL,
  `CT_Id` bigint NOT NULL,
  `CRT_Id` bigint NOT NULL,
  `C_Created_Timestamp` datetime NOT NULL,
  `C_Last_Updated_Timestamp` datetime DEFAULT NULL,
  `C_Version` bigint NOT NULL,
  `C_Root_C_Id` bigint DEFAULT NULL,
  `CTemplate_Id` bigint DEFAULT NULL,
  PRIMARY KEY (`C_Id`),
  UNIQUE KEY `C_Id_UNIQUE` (`C_Id`),
  KEY `C_Id_INDEX` (`C_Id`),
  KEY `CS_Id_INDEX` (`CS_Id`),
  KEY `CT_Id_INDEX` (`CT_Id`),
  KEY `CRT_Id_INDEX` (`CRT_Id`),
  KEY `C_Creation_Timestamp_INDEX` (`C_Created_Timestamp`),
  KEY `C_Version_INDEX` (`C_Version`),
  KEY `C_Root_C_Id_INDEX` (`C_Root_C_Id`),
  KEY `C_Last_Updated_Timestamp_INDEX` (`C_Last_Updated_Timestamp`),
  KEY `fk_Content_4_idx` (`CTemplate_Id`),
  CONSTRAINT `fk_Content_1` FOREIGN KEY (`CS_Id`) REFERENCES `ContentStatus` (`CS_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Content_2` FOREIGN KEY (`CT_Id`) REFERENCES `ContentType` (`CT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Content_3` FOREIGN KEY (`CRT_Id`) REFERENCES `ContentRenderType` (`CRT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Content_4` FOREIGN KEY (`CTemplate_Id`) REFERENCES `Content_Template` (`CTemplate_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ContentLog`
--

DROP TABLE IF EXISTS `ContentLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContentLog` (
  `CL_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_Id` bigint NOT NULL,
  `CS_Id` bigint NOT NULL,
  `CL_Timestamp` datetime NOT NULL,
  PRIMARY KEY (`CL_Id`),
  UNIQUE KEY `CL_Id_UNIQUE` (`CL_Id`),
  KEY `CL_Id_INDEX` (`CL_Id`),
  KEY `C_Id_INDEX` (`C_Id`),
  KEY `CL_Timestamp_INDEX` (`CL_Timestamp`),
  KEY `fk_ContentLog_1_idx` (`CS_Id`),
  CONSTRAINT `fk_ContentLog_1` FOREIGN KEY (`CS_Id`) REFERENCES `ContentStatus` (`CS_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ContentLog_2` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_Qna`
--

DROP TABLE IF EXISTS `Content_Qna`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_Qna` (
  `CQ_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_Id` bigint NOT NULL,
  `CQ_File_Name` varchar(255) NOT NULL,
  `CQ_File_Format` varchar(255) NOT NULL,
  `CQ_Filename_With_Extension` varchar(255) NOT NULL,
  `CQ_File_Sck` varchar(255) NOT NULL,
  `CQ_Created_Timestamp` datetime NOT NULL,
  `CQ_Last_Updated_Timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`CQ_Id`),
  UNIQUE KEY `CQ_Id_UNIQUE` (`CQ_Id`),
  UNIQUE KEY `C_Id_UNIQUE` (`C_Id`),
  UNIQUE KEY `CQ_File_Sck_UNIQUE` (`CQ_File_Sck`),
  KEY `CQ_Id_INDEX` (`CQ_Id`),
  KEY `C_Id_INDEX` (`C_Id`),
  KEY `CQ_File_Sck_INDEX` (`CQ_File_Sck`),
  KEY `CQ_Created_Timestamp_INDEX` (`CQ_Created_Timestamp`),
  KEY `CQ_Last_Updated_Timestmap_INDEX` (`CQ_Last_Updated_Timestamp`),
  CONSTRAINT `fk_Content_Qna_1` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_QnaLogStatus`
--

DROP TABLE IF EXISTS `Content_QnaLogStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_QnaLogStatus` (
  `CQLS_Id` bigint NOT NULL AUTO_INCREMENT,
  `CQLS_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CQLS_Id`),
  UNIQUE KEY `CQLS_Id_UNIQUE` (`CQLS_Id`),
  UNIQUE KEY `CQLS_Name_UNIQUE` (`CQLS_Name`),
  KEY `CQLS_Id_INDEX` (`CQLS_Id`),
  KEY `CQLS_Name_INDEX` (`CQLS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_QnaLog`
--

DROP TABLE IF EXISTS `Content_QnaLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_QnaLog` (
  `CQL_Id` bigint NOT NULL AUTO_INCREMENT,
  `CQ_Id` bigint NOT NULL,
  `CQLS_Id` bigint NOT NULL,
  `CRL_Timestamp` datetime NOT NULL,
  PRIMARY KEY (`CQL_Id`),
  UNIQUE KEY `CQL_Id_UNIQUE` (`CQL_Id`),
  KEY `CQL_Id_INDEX` (`CQL_Id`),
  KEY `CQ_Id_INDEX` (`CQ_Id`),
  KEY `CQLS_Id_INDEX` (`CQLS_Id`),
  KEY `CRL_Timestamp_INDEX` (`CRL_Timestamp`),
  CONSTRAINT `fk_Content_QnaLog_1` FOREIGN KEY (`CQ_Id`) REFERENCES `Content_Qna` (`CQ_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Content_QnaLog_2` FOREIGN KEY (`CQLS_Id`) REFERENCES `Content_QnaLogStatus` (`CQLS_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_ReportType`
--

DROP TABLE IF EXISTS `Content_ReportType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_ReportType` (
  `CRTY_Id` bigint NOT NULL AUTO_INCREMENT,
  `CRTY_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CRTY_Id`),
  UNIQUE KEY `CRTY_Id_UNIQUE` (`CRTY_Id`),
  UNIQUE KEY `CRTY_Name_UNIQUE` (`CRTY_Name`),
  KEY `CRTY_Id_INDEX` (`CRTY_Id`),
  KEY `CRTY_Name_INDEX` (`CRTY_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_Report`
--

DROP TABLE IF EXISTS `Content_Report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_Report` (
  `CR_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_Id` bigint NOT NULL,
  `CR_File_Name` varchar(255) NOT NULL,
  `CR_File_Format` varchar(255) NOT NULL,
  `CR_Filename_With_Extension` varchar(255) NOT NULL,
  `CR_File_Sck` varchar(255) NOT NULL,
  `CR_Title` varchar(255) DEFAULT NULL,
  `CR_Description` varchar(255) DEFAULT NULL,
  `CRTY_Id` bigint NOT NULL,
  `CRTY_Created_Timestamp` datetime NOT NULL,
  `CRTY_Last_Updated_Timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`CR_Id`),
  UNIQUE KEY `CR_Id_UNIQUE` (`CR_Id`),
  UNIQUE KEY `CR_File_Sck_UNIQUE` (`CR_File_Sck`),
  KEY `CR_Id_INDEX` (`CR_Id`),
  KEY `C_Id_INDEX` (`C_Id`),
  KEY `CR_File_Sck_INDEX` (`CR_File_Sck`),
  KEY `CRTY_Id_INDEX` (`CRTY_Id`),
  KEY `CRTY_Creation_Timestamp_INDEX` (`CRTY_Created_Timestamp`),
  KEY `CRTY_Last_Updated_Timestamp_INDEX` (`CRTY_Last_Updated_Timestamp`),
  CONSTRAINT `fk_Content_Report_1` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Content_Report_2` FOREIGN KEY (`CRTY_Id`) REFERENCES `Content_ReportType` (`CRTY_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_ReportLogStatus`
--

DROP TABLE IF EXISTS `Content_ReportLogStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_ReportLogStatus` (
  `CRLS_Id` bigint NOT NULL AUTO_INCREMENT,
  `CRLS_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CRLS_Id`),
  UNIQUE KEY `CRLS_Id_UNIQUE` (`CRLS_Id`),
  UNIQUE KEY `CRLS_Name_UNIQUE` (`CRLS_Name`),
  KEY `CRLS_Id_INDEX` (`CRLS_Id`),
  KEY `CRLS_Name_INDEX` (`CRLS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Content_ReportLog`
--

DROP TABLE IF EXISTS `Content_ReportLog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_ReportLog` (
  `CRL_Id` bigint NOT NULL AUTO_INCREMENT,
  `CR_Id` bigint NOT NULL,
  `CRLS_Id` bigint NOT NULL,
  `CRL_Timestamp` datetime NOT NULL,
  PRIMARY KEY (`CRL_Id`),
  UNIQUE KEY `CRL_Id_UNIQUE` (`CRL_Id`),
  KEY `CRL_Id_INDEX` (`CRL_Id`),
  KEY `CR_Id_INDEX` (`CR_Id`),
  KEY `CRLS_Id_INDEX` (`CRLS_Id`),
  KEY `CRL_Timestamp_INDEX` (`CRL_Timestamp`),
  CONSTRAINT `fk_Content_ReportLog_1` FOREIGN KEY (`CR_Id`) REFERENCES `Content_Report` (`CR_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Content_ReportLog_2` FOREIGN KEY (`CRLS_Id`) REFERENCES `Content_ReportLogStatus` (`CRLS_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `TopicContent`
--

DROP TABLE IF EXISTS `TopicContent`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TopicContent` (
  `TC_Id` bigint NOT NULL AUTO_INCREMENT,
  `T_Id` bigint NOT NULL,
  `C_Id` bigint NOT NULL,
  PRIMARY KEY (`TC_Id`),
  UNIQUE KEY `TC_Id_UNIQUE` (`TC_Id`),
  KEY `TC_Id_INDEX` (`TC_Id`),
  KEY `T_Id_INDEX` (`T_Id`),
  KEY `C_Id_INDEX` (`C_Id`),
  CONSTRAINT `fk_TopicContent_1` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Content_Hub`
--

DROP TABLE IF EXISTS `Content_Hub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_Hub` (
  `CH_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_Id` bigint NOT NULL,
  `CH_Filename` varchar(255) NOT NULL,
  `CH_File_Sck` varchar(255) NOT NULL,
  `CH_Context_Key` varchar(255) NOT NULL,
  `CH_Prompt_Code` varchar(255) NOT NULL,
  `CH_Created_Timestamp` datetime NOT NULL,
  `CH_Last_Updated_Timestamp` datetime DEFAULT NULL,
  PRIMARY KEY (`CH_Id`),
  UNIQUE KEY `CH_File_Sck` (`CH_File_Sck`),
  UNIQUE KEY `CH_Id_UNIQUE` (`CH_Id`),
  CONSTRAINT `Content_Hub_ibfk_1` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ContentVariable`
--

DROP TABLE IF EXISTS `ContentVariable`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ContentVariable` (
  `CV_Id` bigint NOT NULL AUTO_INCREMENT,
  `CV_Name` varchar(255) NOT NULL,
  `C_Id` bigint NOT NULL,
  PRIMARY KEY (`CV_Id`),
  UNIQUE KEY `CV_Id_UNIQUE` (`CV_Id`),
  UNIQUE KEY `CV_Name_UNIQUE` (`CV_Name`),
  UNIQUE KEY `C_Id_UNIQUE` (`C_Id`),
  CONSTRAINT `fk_ContentVariable_1` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SourceType`
--

DROP TABLE IF EXISTS `SourceType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SourceType` (
  `ST_Id` smallint NOT NULL AUTO_INCREMENT,
  `ST_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ST_Id`),
  UNIQUE KEY `ST_Id_UNIQUE` (`ST_Id`),
  UNIQUE KEY `ST_Name_UNIQUE` (`ST_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Content_Source`
--

DROP TABLE IF EXISTS `Content_Source`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Content_Source` (
  `CSC_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_Id` bigint NOT NULL,
  `CSC_Name` varchar(255) NOT NULL,
  `ST_Id` smallint NOT NULL,
  PRIMARY KEY (`CSC_Id`),
  UNIQUE KEY `CSC_Id_UNIQUE` (`CSC_Id`),
  KEY `fk_ContentSource_1_idx` (`C_Id`),
  KEY `fk_ContentSource_2_idx` (`ST_Id`),
  CONSTRAINT `fk_ContentSource_1` FOREIGN KEY (`C_Id`) REFERENCES `Content` (`C_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ContentSource_2` FOREIGN KEY (`ST_Id`) REFERENCES `SourceType` (`ST_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Dumping routines for database 'Content'


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `CheckContentExists`(
    IN topic_id INT,
    IN content_type_id INT,
    OUT content_exists BOOLEAN,
    OUT latest_content_id INT,
    OUT latest_content_version INT
)
BEGIN
    DECLARE content_exists_in_content_table INT;
    DECLARE content_exists_in_topiccontent_table INT;

    SELECT
        COUNT(*)
    INTO
        content_exists_in_content_table
    FROM
        Content
    WHERE
        CT_Id = content_type_id
        AND C_Id IN (SELECT C_Id FROM TopicContent WHERE T_Id = topic_id);

    SELECT
        COUNT(*)
    INTO
        content_exists_in_topiccontent_table
    FROM
        TopicContent
    WHERE
        T_Id = topic_id
        AND C_Id IN (SELECT C_Id FROM Content WHERE CT_Id = content_type_id);

    SET content_exists = (content_exists_in_content_table > 0 AND content_exists_in_topiccontent_table > 0);

    IF content_exists THEN
        -- Get the latest row from the Content table
        SELECT
            C_Id,
            C_Version
        INTO
            latest_content_id,
            latest_content_version
        FROM
            Content
        WHERE
            CT_Id = content_type_id
            AND C_Id IN (SELECT C_Id FROM TopicContent WHERE T_Id = topic_id)
        ORDER BY
            C_Version DESC
        LIMIT 1;
    ELSE
        SET latest_content_id = NULL;
        SET latest_content_version = NULL;
    END IF;
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByContentId`(IN content_id INT)
BEGIN
    SELECT C.C_Id, C.UH_Id, CT.CT_Name, CS.CS_Name, CRT.CRT_Name, C.C_Created_Timestamp, C.C_Last_Updated_Timestamp, C.C_Version, C.C_Root_C_Id
    FROM Content C
    JOIN ContentType CT ON C.CT_Id = CT.CT_Id
    JOIN ContentStatus CS ON C.CS_Id = CS.CS_Id
    JOIN ContentRenderType CRT ON C.CRT_Id = CRT.CRT_Id
    WHERE C.C_Id = content_id;
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByTopicId`(IN topic_id INT)
BEGIN
    SELECT C.C_Id, C.UH_Id, CT.CT_Name, CS.CS_Name, CRT.CRT_Name, C.C_Created_Timestamp, C.C_Last_Updated_Timestamp, C.C_Version, C.C_Root_C_Id
    FROM Content C
    JOIN ContentType CT ON C.CT_Id = CT.CT_Id
    JOIN ContentStatus CS ON C.CS_Id = CS.CS_Id
    JOIN ContentRenderType CRT ON C.CRT_Id = CRT.CRT_Id
    WHERE C.C_Id IN (SELECT C_Id FROM TopicContent WHERE T_Id = topic_id);
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByTopicIdAndContentType`(IN topic_id INT, IN content_type VARCHAR(255))
BEGIN
	SELECT C.C_Id, CS.CS_Name, CRT.CRT_Name, C.C_Created_Timestamp, C.C_Last_Updated_Timestamp, C.C_Version, C.C_Root_C_Id
	FROM Content C
	JOIN ContentType CT ON C.CT_Id = CT.CT_Id
	JOIN ContentStatus CS ON C.CS_Id = CS.CS_Id
	JOIN ContentRenderType CRT ON C.CRT_Id = CRT.CRT_Id
	WHERE C.CT_Id = (SELECT CT.CT_Id FROM ContentType CT WHERE CT.CT_Name = content_type) 
	AND C.C_Id IN (SELECT TC.C_Id FROM TopicContent TC WHERE TC.T_Id = topic_id);
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByTopicIdContentTypeAndUserId`(IN topic_id INT, IN content_type VARCHAR(255), IN user_id INT)
BEGIN
	SELECT C.C_Id, C.UH_Id, CS.CS_Name, CRT.CRT_Name, C.C_Created_Timestamp, C.C_Last_Updated_Timestamp, C.C_Version, C.C_Root_C_Id
	FROM Content C
	JOIN ContentType CT ON C.CT_Id = CT.CT_Id
	JOIN ContentStatus CS ON C.CS_Id = CS.CS_Id
	JOIN ContentRenderType CRT ON C.CRT_Id = CRT.CRT_Id
	WHERE C.CT_Id = (SELECT CT.CT_Id FROM ContentType CT WHERE CT.CT_Name = content_type) 
	AND C.C_Id IN (SELECT TC.C_Id FROM TopicContent TC WHERE TC.T_Id = topic_id) 
	AND C.UH_Id = user_id;
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByUserId`(IN user_id INT)
BEGIN
    SELECT C.C_Id, TC.T_Id, CT.CT_Name, CS.CS_Name, CRT.CRT_Name, 
       C.C_Created_Timestamp, C.C_Last_Updated_Timestamp, C.C_Version, C.C_Root_C_Id 
	FROM Content C 
	JOIN ContentType CT ON C.CT_Id = CT.CT_Id
	JOIN ContentStatus CS ON C.CS_Id = CS.CS_Id
	JOIN ContentRenderType CRT ON C.CRT_Id = CRT.CRT_Id
	JOIN TopicContent TC ON C.C_Id = TC.C_Id 
	WHERE UH_Id = user_id;
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByUserIdAndTopicId`(IN topic_id INT, IN user_id INT)
BEGIN
	SELECT C.C_Id, C.UH_Id, CT.CT_Name, CS.CS_Name, CRT.CRT_Name, C.C_Created_Timestamp, C.C_Last_Updated_Timestamp, C.C_Version, C.C_Root_C_Id
	FROM Content C
	JOIN ContentType CT ON C.CT_Id = CT.CT_Id
	JOIN ContentStatus CS ON C.CS_Id = CS.CS_Id
	JOIN ContentRenderType CRT ON C.CRT_Id = CRT.CRT_Id
	WHERE C.C_Id IN (SELECT TC.C_Id FROM TopicContent TC WHERE TC.T_Id = topic_id) AND C.UH_Id = user_id;
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentReportUsingTopicIdAndContentReportType`(
    IN topic_id INT,
    IN content_report_type VARCHAR(255)
)
BEGIN
    SELECT CR.CR_File_Name, CR.CR_File_Format, CR.CR_Filename_With_Extension, CR.CR_File_Sck 
    FROM Content_Report CR
    INNER JOIN TopicContent TC ON CR.C_Id = TC.C_Id
    INNER JOIN Content_ReportType CRTY ON CR.CRTY_Id = CRTY.CRTY_Id
    WHERE TC.T_Id = topic_id
    AND CRTY.CRTY_Name = content_report_type;
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByTopicNameAndOrgNameForProjectData`(
  IN root_folder_id VARCHAR(255),
  IN organization_name VARCHAR(255),
  IN auth_server_schema VARCHAR(255),
  IN knowledge_schema VARCHAR(255),
  IN content_schema VARCHAR(255)
)
BEGIN
    DECLARE user_list VARCHAR(255);
        
    -- Construct the query to get all user IDs for the provided organization
    SET @user_query = CONCAT(
      'SELECT GROUP_CONCAT(UH_Id SEPARATOR \',\') INTO @user_list FROM ', 
      auth_server_schema, '.User JOIN ', 
      auth_server_schema, '.Organization ON User.OH_Id = Organization.OH_Id WHERE Organization.OH_Name = ?'
    );

    -- Debug: Print the user_query
    SELECT @user_query;

    PREPARE stmt FROM @user_query;
    SET @org_name = organization_name;
    EXECUTE stmt USING @org_name;
    DEALLOCATE PREPARE stmt;
    
    -- Fetch the result into user_list variable
    SELECT @user_list INTO user_list;

    -- Perform the final query to get the required data using the input schema names
    SELECT 
		Content.C_Id,
		Content_Hub.CH_Context_Key,
        Content_Hub.CH_File_Sck,
        Content_Hub.CH_Prompt_Code,
        ContentType.CT_Name,
        ContentStatus.CS_Name,
        ContentRenderType.CRT_Name,
        Content.C_Version,
        Content.UH_Id,
        ContentVariable.CV_Name
	FROM Content.Content AS Content
    LEFT JOIN Content.Content_Hub AS Content_Hub ON Content_Hub.C_Id = Content.C_Id
    LEFT JOIN Content.ContentVariable AS ContentVariable ON ContentVariable.C_Id = Content.C_Id
    LEFT JOIN Content.ContentType AS ContentType ON ContentType.CT_Id = Content.CT_Id
    LEFT JOIN Content.ContentStatus AS ContentStatus ON ContentStatus.CS_Id = Content.CS_Id
    LEFT JOIN Content.ContentRenderType AS ContentRenderType ON ContentRenderType.CRT_Id = Content.CRT_Id
    LEFT JOIN Content.TopicContent AS TopicContent ON TopicContent.C_Id = Content.C_Id
    LEFT JOIN Knowledge.Topic AS Topic ON Topic.T_Id = TopicContent.T_Id
    WHERE 
		FIND_IN_SET(Content.UH_Id, user_list) AND 
        Topic.T_Name = root_folder_id AND 
        ContentStatus.CS_Name = 'completed' AND
        ContentVariable.CV_Name IS NOT NULL;
    
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentDetailsByContextKeyAndType`(
    IN p_context_key VARCHAR(255),
    IN p_content_type VARCHAR(255),
    IN p_content_status VARCHAR(255)
)
BEGIN
    SELECT 
        content.C_Id,
        content_hub.CH_Filename AS CH_Name,
        content_hub.CH_File_Sck,
        content_hub.CH_Context_Key,
        content_status.CS_Name,
        content_type.CT_Name
    FROM 
        Content_Hub content_hub
    INNER JOIN 
        Content content ON content_hub.C_Id = content.C_Id
    INNER JOIN 
        ContentType content_type ON content.CT_Id = content_type.CT_Id
    INNER JOIN 
        ContentStatus content_status ON content.CS_Id = content_status.CS_Id
    WHERE 
        content_hub.CH_Context_Key = p_context_key
        AND content_type.CT_Name = p_content_type
        AND content_status.CS_Name = p_content_status;
END ;;
DELIMITER ;