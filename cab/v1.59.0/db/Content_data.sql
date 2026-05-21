--
-- Dumping data for table `ContentRenderType`
--

LOCK TABLES `ContentRenderType` WRITE;
/*!40000 ALTER TABLE `ContentRenderType` DISABLE KEYS */;
INSERT INTO `ContentRenderType` (`CRT_Name`) VALUES ('odt');
/*!40000 ALTER TABLE `ContentRenderType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Alter `ContentType` table
--

LOCK TABLES `ContentType` WRITE;
/*!40000 ALTER TABLE `ContentType` DISABLE KEYS */;
ALTER TABLE `ContentType` 
ADD COLUMN `CT_Display_In_Card` TINYINT NOT NULL DEFAULT 1 AFTER `CT_Friendly_Name`;
/*!40000 ALTER TABLE `ContentType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ContentType`
--

LOCK TABLES `ContentType` WRITE;
/*!40000 ALTER TABLE `ContentType` DISABLE KEYS */;
INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('non_rag', 'Non Rag', '1');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('excel_qa', 'Question & Answer on Excel', '1');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('extract_information_using_predefined_questions', 'Extract Information using Predefined Questions', '1');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('sop_hygiene_check', 'SOP Hygiene Check', '1');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('document_preview', 'Document Preview', '1');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('sop_hygiene_check_correction_report', 'SOP Hygiene Check Correction Report', '0');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('sop_hygiene_check_correction_json', 'SOP Hygiene Check Correction Json', '0');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('sop_hygiene_check_correction_save_draft', 'SOP Hygiene Check Correction Save Draft', '0');

INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`, `CT_Display_In_Card`) VALUES ('batch_mode', 'Batch Mode', '1');
/*!40000 ALTER TABLE `ContentType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'Content'
--
DELIMITER ;;

CREATE DEFINER=`root`@`%` PROCEDURE `GetPreviewContentOfDataObject`(
    IN data_object_uuid VARCHAR(255),
    IN knowledge_schema_name VARCHAR(255),
    IN content_schema_name VARCHAR(255)
)
BEGIN
    SET @dataobjectuuid = data_object_uuid;

    SET @sql = CONCAT(
        'SELECT contentHub.C_ID, contentHub.CH_Filename, contentHub.CH_File_Sck
         FROM ', knowledge_schema_name, '.Topic AS topicName
         INNER JOIN ', content_schema_name, '.TopicContent AS topicContent ON topicName.T_Id = topicContent.T_Id
         INNER JOIN ', content_schema_name, '.Content AS contentTable ON topicContent.C_Id = contentTable.C_Id
         INNER JOIN ', content_schema_name, '.ContentType AS contentType ON contentTable.CT_Id = contentType.CT_Id
         INNER JOIN ', content_schema_name, '.Content_Hub AS contentHub ON contentTable.C_Id = contentHub.C_Id
         WHERE topicName.T_Name = ? 
           AND contentType.CT_Name = ''document_preview'''
    );

    PREPARE stmt FROM @sql;
    EXECUTE stmt USING @dataobjectuuid;
    DEALLOCATE PREPARE stmt;
END ;;

DELIMITER ;
