-- MASTER TABLES

--
-- Table structure for table `BotConnectorType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotConnectorType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotConnectorType` (
  `BTC_Type` bigint unsigned NOT NULL,
  `BTC_TypeName` varchar(255) NOT NULL,
  PRIMARY KEY (`BTC_Type`),
  UNIQUE KEY `BotConnectorType_UNIQUE` (`BTC_Type`),
  KEY `fk_BotConnectorType_1_idx` (`BTC_TypeName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotParticipantRole`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotParticipantRole`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotParticipantRole` (
  `BTP_BotRole` bigint unsigned NOT NULL,
  `BTP_BotRoleName` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`BTP_BotRole`),
  UNIQUE KEY `BTP_BotRoleName_UNIQUE` (`BTP_BotRoleName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotTypeName`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotTypeName`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotTypeName` (
  `BT_BotType` bigint unsigned NOT NULL,
  `BTN_BotTypeName` varchar(255) NOT NULL,
  PRIMARY KEY (`BT_BotType`),
  UNIQUE KEY `BTN_BotTypeName_UNIQUE` (`BTN_BotTypeName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ChannelType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ChannelType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ChannelType` (
  `CHT_Id` bigint NOT NULL,
  `CHT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CHT_Id`),
  UNIQUE KEY `CHT_Id_UNIQUE` (`CHT_Id`),
  UNIQUE KEY `CHT_Name_UNIQUE` (`CHT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ConnectorDirection`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ConnectorDirection`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConnectorDirection` (
  `CT_Direction` bigint unsigned NOT NULL,
  `CT_DirectionName` varchar(255) NOT NULL,
  PRIMARY KEY (`CT_Direction`),
  UNIQUE KEY `CT_DirectionName_UNIQUE` (`CT_DirectionName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ConnectorExtensibility`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ConnectorExtensibility`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConnectorExtensibility` (
  `CT_Type` bigint unsigned NOT NULL,
  `CT_ExtensibilityName` varchar(255) NOT NULL,
  PRIMARY KEY (`CT_Type`),
  UNIQUE KEY `CT_ExtensibilityName_UNIQUE` (`CT_ExtensibilityName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `EntityTypeName`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `EntityTypeName`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EntityTypeName` (
  `ETN_EntityTypeID` int NOT NULL,
  `ETN_EntityTypeName` varchar(255) NOT NULL,
  PRIMARY KEY (`ETN_EntityTypeID`),
  UNIQUE KEY `ETN_EntityTypeName` (`ETN_EntityTypeName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `InteractionCallForActionType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `InteractionCallForActionType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `InteractionCallForActionType` (
  `ICFAT_Id` bigint unsigned NOT NULL,
  `ICFAT_Name` text NOT NULL,
  PRIMARY KEY (`ICFAT_Id`),
  UNIQUE KEY `ICFA_Id_UNIQUE` (`ICFAT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `InteractionStatus`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `InteractionStatus`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `InteractionStatus` (
  `IS_Id` bigint unsigned NOT NULL,
  `IS_Name` text NOT NULL,
  PRIMARY KEY (`IS_Id`),
  UNIQUE KEY `IS_Id_UNIQUE` (`IS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `InteractionType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `InteractionType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `InteractionType` (
  `IT_Id` bigint unsigned NOT NULL,
  `IT_Name` text NOT NULL,
  PRIMARY KEY (`IT_Id`),
  UNIQUE KEY `IT_Id_UNIQUE` (`IT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ModuleRoleType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ModuleRoleType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ModuleRoleType` (
  `MRT_Id` bigint unsigned NOT NULL,
  `MRT_ModuleRoleName` varchar(255) NOT NULL,
  PRIMARY KEY (`MRT_Id`),
  UNIQUE KEY `MRT_ModuleRoleName_UNIQUE` (`MRT_ModuleRoleName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ModuleType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ModuleType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ModuleType` (
  `MTH_Id` smallint unsigned NOT NULL,
  `MTH_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`MTH_Id`),
  UNIQUE KEY `MTH_Name_UNIQUE` (`MTH_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Role`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Role`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role` (
  `RH_Id` bigint unsigned NOT NULL,
  `RH_RoleName` varchar(255) NOT NULL,
  `RH_Functions` text,
  PRIMARY KEY (`RH_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SequenceData`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `SequenceData`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SequenceData` (
  `sequence_name` varchar(255) NOT NULL,
  `sequence_increment` int unsigned NOT NULL DEFAULT '1',
  `sequence_min_value` int unsigned NOT NULL DEFAULT '1',
  `sequence_max_value` bigint unsigned NOT NULL DEFAULT '18446744073709551615',
  `sequence_cur_value` bigint unsigned DEFAULT '1',
  `sequence_cycle` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`sequence_name`),
  UNIQUE KEY `sequence_name_UNIQUE` (`sequence_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SourceType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `SourceType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SourceType` (
  `ST_Id` bigint unsigned NOT NULL,
  `ST_Name` text NOT NULL,
  PRIMARY KEY (`ST_Id`),
  UNIQUE KEY `S_Id_UNIQUE` (`ST_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `StatusType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `StatusType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `StatusType` (
  `STH_Id` smallint unsigned NOT NULL,
  `STH_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`STH_Id`),
  UNIQUE KEY `STH_Name_UNIQUE` (`STH_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ClientType`
--

set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ClientType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ClientType` (
  `CLT_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `CLT_ClientType` varchar(255) NOT NULL,
  PRIMARY KEY (`CLT_Id`),
  UNIQUE KEY `CT_Id_UNIQUE` (`CLT_Id`),
  UNIQUE KEY `CT_ClientType_UNIQUE` (`CLT_ClientType`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TransactionExecutionStatus`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `TransactionExecutionStatus`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TransactionExecutionStatus` (
  `TES_Id` int NOT NULL,
  `TES_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`TES_Id`),
  UNIQUE KEY `TES_Name_UNIQUE` (`TES_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotFunctionType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotFunctionType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotFunctionType` (
  `BFT_Id` bigint NOT NULL AUTO_INCREMENT,
  `BFT_BotFunction` varchar(255) NOT NULL,
  PRIMARY KEY (`BFT_Id`),
  UNIQUE KEY `BFT_Id_UNIQUE` (`BFT_Id`),
  UNIQUE KEY `BFT_BotFunction_UNIQUE` (`BFT_BotFunction`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- TEMPLATE TABLES

--
-- Table structure for table `UseCaseHeader`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `UseCaseHeader`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UseCaseHeader` (
  `UCH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `UCH_Name` varchar(255) NOT NULL DEFAULT 'NA',
  `UCH_Code` varchar(255) NOT NULL,
  PRIMARY KEY (`UCH_Id`),
  UNIQUE KEY `UCH_Id_UNIQUE` (`UCH_Id`),
  UNIQUE KEY `UCH_Code_UNIQUE` (`UCH_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotType`
--

set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotType` (
  `BT_Id` bigint NOT NULL AUTO_INCREMENT,
  `BT_BotName` varchar(255) NOT NULL,
  `UCH_Id` bigint unsigned DEFAULT NULL,
  `BT_BotType` bigint unsigned NOT NULL,
  `BT_Parameters` text,
  `BT_IsRootBot` tinyint(1) NOT NULL,
  PRIMARY KEY (`BT_Id`),
  UNIQUE KEY `BT_Id_UNIQUE` (`BT_Id`),
  UNIQUE KEY `UCH_Id_UNIQUE` (`UCH_Id`),
  KEY `fk_BotType_2` (`BT_BotType`),
  CONSTRAINT `fk_BotType_1` FOREIGN KEY (`UCH_Id`) REFERENCES `UseCaseHeader` (`UCH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_BotType_2` FOREIGN KEY (`BT_BotType`) REFERENCES `BotTypeName` (`BT_BotType`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ConnectorType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ConnectorType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConnectorType` (
  `CT_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `CT_Name` varchar(255) NOT NULL,
  `CT_Type` bigint unsigned NOT NULL,
  `CT_Direction` bigint unsigned NOT NULL,
  `CT_Parameters` text NOT NULL,
  PRIMARY KEY (`CT_Id`),
  UNIQUE KEY `CT_Id_UNIQUE` (`CT_Id`),
  UNIQUE KEY `CT_Name_UNIQUE` (`CT_Name`),
  KEY `fk_ConnectorType_1_idx` (`CT_Direction`),
  KEY `fk_ConnectorType_2_idx` (`CT_Type`),
  CONSTRAINT `fk_ConnectorType_1` FOREIGN KEY (`CT_Direction`) REFERENCES `ConnectorDirection` (`CT_Direction`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ConnectorType_2` FOREIGN KEY (`CT_Type`) REFERENCES `ConnectorExtensibility` (`CT_Type`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotTypeParticipant`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotTypeParticipant`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotTypeParticipant` (
  `BTP_Id` bigint NOT NULL AUTO_INCREMENT,
  `BT_Id` bigint NOT NULL,
  `BTP_ParticipantId` bigint DEFAULT NULL,
  `BTP_BotRole` bigint unsigned DEFAULT NULL,
  `BTP_Supported_Objects` text,
  `BFT_Id` bigint NOT NULL,
  `BTP_IsParticipantABot` bigint NOT NULL,
  PRIMARY KEY (`BTP_Id`),
  UNIQUE KEY `BTP_Id_UNIQUE` (`BTP_Id`),
  KEY `fk_BotTypeParticipants_1_idx` (`BT_Id`),
  KEY `fk_BotTypeParticipants_2_idx` (`BTP_BotRole`),
  KEY `fk_BotTypeParticipant_1_idx` (`BFT_Id`),
  CONSTRAINT `fk_BotTypeParticipant_1` FOREIGN KEY (`BFT_Id`) REFERENCES `BotFunctionType` (`BFT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_BotTypeParticipants_1` FOREIGN KEY (`BT_Id`) REFERENCES `BotType` (`BT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_BotTypeParticipants_2` FOREIGN KEY (`BTP_BotRole`) REFERENCES `BotParticipantRole` (`BTP_BotRole`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotTypeConnector`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotTypeConnector`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotTypeConnector` (
  `BTC_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `CT_Id` bigint unsigned NOT NULL,
  `BTC_Type` bigint unsigned NOT NULL,
  `BTC_RefId` bigint unsigned DEFAULT NULL,
  `BTC_From_BTP_Id` bigint DEFAULT NULL,
  `BTC_To_BTP_Id` bigint DEFAULT NULL,
  `BTC_Parameters` text,
  PRIMARY KEY (`BTC_Id`),
  UNIQUE KEY `BTC_Id_UNIQUE` (`BTC_Id`),
  KEY `fk_BotTypeConnectors_1_idx` (`CT_Id`),
  KEY `fk_BotTypeConnectors_3_idx` (`BTC_To_BTP_Id`),
  KEY `fk_BotTypeConnectors_2_idx` (`BTC_From_BTP_Id`),
  KEY `fk_BotTypeConnectors_2_idx1` (`BTC_RefId`),
  KEY `fk_BotTypeConnectors_5_idx` (`BTC_Type`),
  CONSTRAINT `fk_BotTypeConnector_1` FOREIGN KEY (`BTC_RefId`) REFERENCES `BotTypeConnector` (`BTC_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_BotTypeConnectors_1` FOREIGN KEY (`CT_Id`) REFERENCES `ConnectorType` (`CT_Id`),
  CONSTRAINT `fk_BotTypeConnectors_3` FOREIGN KEY (`BTC_From_BTP_Id`) REFERENCES `BotTypeParticipant` (`BTP_Id`),
  CONSTRAINT `fk_BotTypeConnectors_4` FOREIGN KEY (`BTC_To_BTP_Id`) REFERENCES `BotTypeParticipant` (`BTP_Id`),
  CONSTRAINT `fk_BotTypeConnectors_5` FOREIGN KEY (`BTC_Type`) REFERENCES `BotConnectorType` (`BTC_Type`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `DestinationType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `DestinationType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DestinationType` (
  `DT_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `DT_Name` text NOT NULL,
  PRIMARY KEY (`DT_Id`),
  UNIQUE KEY `DT_Id_UNIQUE` (`DT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ModuleHeader`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ModuleHeader`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ModuleHeader` (
  `MH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `MH_Name` varchar(255) NOT NULL DEFAULT 'NA',
  `MTH_Id` smallint unsigned NOT NULL,
  `MH_Parameter` text NOT NULL,
  PRIMARY KEY (`MH_Id`),
  UNIQUE KEY `MH_Id_UNIQUE` (`MH_Id`),
  KEY `fk_ModuleHeader_1_idx` (`MTH_Id`),
  CONSTRAINT `fk_ModuleHeader_1` FOREIGN KEY (`MTH_Id`) REFERENCES `ModuleType` (`MTH_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ModuleStatus`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ModuleStatus`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ModuleStatus` (
  `MS_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `MH_Id` bigint unsigned NOT NULL,
  `MS_Name` varchar(255) NOT NULL,
  `STH_Id` smallint unsigned NOT NULL,
  PRIMARY KEY (`MS_Id`),
  UNIQUE KEY `MSH_Name_UNIQUE` (`MS_Name`),
  KEY `fk_ModuleStatusHeader_1_idx` (`MH_Id`),
  KEY `fk_ModuleStatus_2_idx` (`STH_Id`),
  CONSTRAINT `fk_ModuleStatus_1` FOREIGN KEY (`MH_Id`) REFERENCES `ModuleHeader` (`MH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ModuleStatus_2` FOREIGN KEY (`STH_Id`) REFERENCES `StatusType` (`STH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `WorkflowTemplate`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `WorkflowTemplate`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkflowTemplate` (
  `WT_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WT_Name` varchar(255) DEFAULT 'NA',
  `UCH_Id` bigint unsigned NOT NULL DEFAULT '1',
  PRIMARY KEY (`WT_Id`),
  UNIQUE KEY `WT_Id_UNIQUE` (`WT_Id`),
  KEY `fk_WorkflowTemplate_1_idx` (`UCH_Id`),
  CONSTRAINT `fk_WorkflowTemplate_1` FOREIGN KEY (`UCH_Id`) REFERENCES `UseCaseHeader` (`UCH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `WorkflowTemplateModule`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `WorkflowTemplateModule`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkflowTemplateModule` (
  `WTM_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `MH_Id` bigint unsigned NOT NULL DEFAULT '0',
  `MRT_Id` bigint unsigned NOT NULL DEFAULT '0',
  `WTM_Order` int NOT NULL,
  `WT_Id` bigint unsigned NOT NULL DEFAULT '0',
  `WTM_Parameters` text NOT NULL,
  PRIMARY KEY (`WTM_Id`),
  UNIQUE KEY `WTM_Id_UNIQUE` (`WTM_Id`),
  KEY `fk_WorkflowTemplateModule_1_idx` (`MH_Id`),
  KEY `fk_WorkflowTemplateModule_2_idx` (`WT_Id`),
  KEY `fk_WorkflowTemplateModule_3_idx` (`MRT_Id`),
  CONSTRAINT `fk_WorkflowTemplateModule_1` FOREIGN KEY (`MH_Id`) REFERENCES `ModuleHeader` (`MH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_WorkflowTemplateModule_2` FOREIGN KEY (`WT_Id`) REFERENCES `WorkflowTemplate` (`WT_Id`),
  CONSTRAINT `fk_WorkflowTemplateModule_3` FOREIGN KEY (`MRT_Id`) REFERENCES `ModuleRoleType` (`MRT_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `DocumentCode`
--

set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `DocumentCode`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DocumentCode` (
  `DC_Id` bigint NOT NULL AUTO_INCREMENT,
  `DocumentCode` varchar(255) NOT NULL,
  `DocumentCalledAs` varchar(255) NOT NULL,
  PRIMARY KEY (`DC_Id`),
  UNIQUE KEY `DC_Id_UNIQUE` (`DC_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotTypeDocumentCode`
--

set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotTypeDocumentCode`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotTypeDocumentCode` (
  `BTDC_Id` bigint NOT NULL AUTO_INCREMENT,
  `BT_Id` bigint  NOT NULL,
  `DC_Id` bigint  NOT NULL,
  PRIMARY KEY (`BTDC_Id`),
  UNIQUE KEY `BTDC_Id_UNIQUE` (`BTDC_Id`),
  KEY `fk_BotTypeDocumentCode_1` (`BT_Id`),
  KEY `fk_BotTypeDocumentCode_2` (`DC_Id`),
  CONSTRAINT `fk_BotTypeDocumentCode_1` FOREIGN KEY (`BT_Id`) REFERENCES `BotType` (`BT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_BotTypeDocumentCode_2` FOREIGN KEY (`DC_Id`) REFERENCES `DocumentCode` (`DC_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `NavigationTemplate`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `NavigationTemplate`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `NavigationTemplate` (
  `NT_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WTM_Id` bigint unsigned NOT NULL DEFAULT '0',
  `NT_NavigationCode` varchar(255) NOT NULL,
  `NT_Navigate_To_WTM_Id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`NT_Id`),
  UNIQUE KEY `NT_Id_UNIQUE` (`NT_Id`),
  KEY `fk_NavigationTemplate_1` (`WTM_Id`),
  KEY `fk_NavigationTemplate_2` (`NT_Navigate_To_WTM_Id`),
  CONSTRAINT `fk_NavigationTemplate_1` FOREIGN KEY (`WTM_Id`) REFERENCES `WorkflowTemplateModule` (`WTM_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_NavigationTemplate_2` FOREIGN KEY (`NT_Navigate_To_WTM_Id`) REFERENCES `WorkflowTemplateModule` (`WTM_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `VersionInfo`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `VersionInfo`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `VersionInfo` (
  `VI_EntityID` int NOT NULL AUTO_INCREMENT,
  `VI_EntityTemplateID` int NOT NULL,
  `ETN_EntityTypeID` int NOT NULL,
  `VI_Version` varchar(255) NOT NULL,
  PRIMARY KEY (`VI_EntityID`),
  KEY `ETN_EntityTypeID` (`ETN_EntityTypeID`),
  CONSTRAINT `VersionInfo_ibfk_1` FOREIGN KEY (`ETN_EntityTypeID`) REFERENCES `EntityTypeName` (`ETN_EntityTypeID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

-- INSTANCE TABLES

--
-- Table structure for table `Bot`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Bot`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Bot` (
  `B_Id` bigint NOT NULL AUTO_INCREMENT,
  `B_Name` text NOT NULL,
  `BT_Id` bigint NOT NULL,
  `B_FriendlyName` text,
  `B_Parameters` text,
  PRIMARY KEY (`B_Id`),
  UNIQUE KEY `B_Id_UNIQUE` (`B_Id`),
  KEY `fk_Bot_1_idx` (`BT_Id`),
  CONSTRAINT `fk_Bot_1` FOREIGN KEY (`BT_Id`) REFERENCES `BotType` (`BT_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotParticipant`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotParticipant`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotParticipant` (
  `BP_Id` bigint NOT NULL AUTO_INCREMENT,
  `BP_Parent_B_Id` bigint NOT NULL,
  `BTP_Id` bigint NOT NULL,
  `BP_ParticipantId` bigint NOT NULL,
  `BP_Supported_Objects` text,
  `BFT_Id` bigint NOT NULL,
  `BP_IsParticipantABot` bigint NOT NULL,
  PRIMARY KEY (`BP_Id`),
  UNIQUE KEY `BP_Id_UNIQUE` (`BP_Id`),
  KEY `fk_BotParticipants_1_idx` (`BP_Parent_B_Id`),
  KEY `fk_BotParticipants_2_idx` (`BTP_Id`),
  KEY `fk_BotParticipant_1_idx` (`BFT_Id`),
  CONSTRAINT `fk_BotParticipant_1` FOREIGN KEY (`BFT_Id`) REFERENCES `BotFunctionType` (`BFT_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_BotParticipants_1` FOREIGN KEY (`BP_Parent_B_Id`) REFERENCES `Bot` (`B_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci CHECKSUM=1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotConnector`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotConnector`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotConnector` (
  `BC_Id` bigint NOT NULL AUTO_INCREMENT,
  `BTC_Id` bigint unsigned DEFAULT NULL,
  `BC_RefId` bigint DEFAULT NULL,
  `BC_From_BP_Id` bigint DEFAULT NULL,
  `BC_To_BP_Id` bigint DEFAULT NULL,
  `BC_Parameters` text,
  PRIMARY KEY (`BC_Id`),
  UNIQUE KEY `BC_Id_UNIQUE` (`BC_Id`),
  KEY `fk_BotConnectors_2_idx` (`BC_From_BP_Id`),
  KEY `fk_BotConnectors_3_idx` (`BC_To_BP_Id`),
  KEY `fk_BotConnectors_1_idx` (`BTC_Id`),
  CONSTRAINT `fk_BotConnectors_1` FOREIGN KEY (`BTC_Id`) REFERENCES `BotTypeConnector` (`BTC_Id`),
  CONSTRAINT `fk_BotConnectors_2` FOREIGN KEY (`BC_From_BP_Id`) REFERENCES `BotParticipant` (`BP_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_BotConnectors_3` FOREIGN KEY (`BC_To_BP_Id`) REFERENCES `BotParticipant` (`BP_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Client`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Client`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Client` (
  `CH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `CH_Name` varchar(255) NOT NULL DEFAULT 'NA',
  `CH_Code` varchar(255) NOT NULL,
  `CH_Default_UH_Id` bigint NOT NULL DEFAULT '-1',
  `CH_Mail` varchar(255) NOT NULL,
  `CLT_Id` bigint unsigned NOT NULL,
  `CH_Ip` varchar(255),
  PRIMARY KEY (`CH_Id`),
  UNIQUE KEY `CH_Id_UNIQUE` (`CH_Id`),
  UNIQUE KEY `CH_Code_UNIQUE` (`CH_Code`),
  UNIQUE KEY `CH_Name_UNIQUE` (`CH_Name`),
  UNIQUE KEY `CH_Mail_UNIQUE` (`CH_Mail`),
  KEY `fk_Client_1_idx` (`CLT_Id`),
  CONSTRAINT `fk_Client_1` FOREIGN KEY (`CLT_Id`) REFERENCES `ClientType` (`CLT_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Table structure for table `User`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `User`;
set FOREIGN_KEY_CHECKS=1;/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `User` (
  `UH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `UH_FirstName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'NA',
  `UH_LastName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'NA',
  `UH_LoginName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'NA',
  `UH_LoginPassword` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `UH_LoginCreationDateTime` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `UH_LoginExpiryDateTime` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `CH_Id` bigint unsigned NOT NULL,
  `UH_Code` varchar(255) NOT NULL,
  `UH_IsVerified` bigint NOT NULL DEFAULT -1,
  `UH_UserEmailId` varchar(255) NOT NULL DEFAULT 'NA',
  `UH_AccessToken` varchar(1023) DEFAULT NULL,
  `UH_RefreshToken` varchar(1023) DEFAULT NULL,
  `UH_AccessTokenExpireTimeInMinutes` bigint NOT NULL DEFAULT 30,
  `UH_RefreshTokenExpireTimeInDays` bigint NOT NULL DEFAULT 1,
  `UH_AuthorizationCode` varchar(1023) DEFAULT NULL,
  PRIMARY KEY (`UH_Id`),
  UNIQUE KEY `UH_Id_UNIQUE` (`UH_Id`),
  UNIQUE KEY `UH_Code_UNIQUE` (`UH_Code`),
  UNIQUE KEY `UH_LoginName_UNIQUE` (`UH_LoginName`),
  KEY `fk_User_1_idx` (`CH_Id`),
  CONSTRAINT `fk_User_1` FOREIGN KEY (`CH_Id`) REFERENCES `Client` (`CH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Table structure for table `Request`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Request`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Request` (
  `R_Id` bigint NOT NULL AUTO_INCREMENT,
  `R_Initiator_BC_Id` bigint NOT NULL DEFAULT '-1',
  `R_Dispatcher_BC_Id` bigint NOT NULL DEFAULT '-1',
  `R_Timestamp` timestamp NOT NULL,
  `R_Data` LONGTEXT,
  `R_Consolidation_Information` text,
  `R_ReferenceNumber` varchar(255) NOT NULL,
  `UH_Id` bigint unsigned NOT NULL,
  PRIMARY KEY (`R_Id`),
  UNIQUE KEY `R_Id_UNIQUE` (`R_Id`),
  UNIQUE KEY `R_ReferenceNumber_UNIQUE` (`R_ReferenceNumber`),
  KEY `fk_Request_2_idx` (`R_Dispatcher_BC_Id`),
  KEY `fk_Request_1_idx` (`UH_Id`),
  CONSTRAINT `fk_Request_1` FOREIGN KEY (`UH_Id`) REFERENCES `User` (`UH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ClientBot`
--

set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ClientBot`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ClientBot` (
  `CB_Id` bigint NOT NULL AUTO_INCREMENT,
  `CH_Id` bigint unsigned NOT NULL,
  `B_Id` bigint NOT NULL,
  PRIMARY KEY (`CB_Id`),
  UNIQUE KEY `CB_Id_UNIQUE` (`CB_Id`),
  KEY `fk_ClientBot_1_idx` (`CH_Id`),
  KEY `fk_ClientBot_2_idx` (`B_Id`),
  CONSTRAINT `fk_ClientBot_1` FOREIGN KEY (`CH_Id`) REFERENCES `Client` (`CH_Id`),
  CONSTRAINT `fk_ClientBot_2` FOREIGN KEY (`B_Id`) REFERENCES `Bot` (`B_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TransactionHeader`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `TransactionHeader`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TransactionHeader` (
  `TH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `B_Id` bigint NOT NULL,
  `BP_Id` bigint NOT NULL,
  `ParentBot_TH_Id` bigint DEFAULT NULL,
  `RootBot_TH_Id` bigint DEFAULT NULL,
  `TH_CreationDateTimestamp` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `TH_UpdationDateTimestamp` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `MS_Id` bigint NOT NULL DEFAULT '0',
  `TH_ContextKey` varchar(255) NOT NULL DEFAULT 'NA',
  `TH_Metadata` varchar(255) NOT NULL DEFAULT 'NA',
  `TH_InputData` varchar(255) NOT NULL DEFAULT 'NA',
  `TH_DisplayName` varchar(500) NOT NULL DEFAULT 'NA',
  `WFE_TR_KO_ContextCode` varchar(255) NOT NULL DEFAULT 'NA',
  `OE_TR_KO_ContextCode` varchar(255) NOT NULL DEFAULT 'NA',
  `R_Id` bigint NOT NULL,
  `TES_Id` int NOT NULL,
  `TH_ExecutionRetryCount` int DEFAULT NULL,
  `UH_Id` bigint unsigned NOT NULL,
  `ParticipantBot_Tr_Context_Key` varchar(255) NOT NULL DEFAULT 'NA',
  PRIMARY KEY (`TH_Id`),
  UNIQUE KEY `TH_Id_UNIQUE` (`TH_Id`),
  KEY `fk_TransactionHeader_1_idx` (`B_Id`),
  KEY `fk_RootBot_TH_Id_2_idx` (`RootBot_TH_Id`),
  KEY `fk_TH_Context_Key_3_idx` (`TH_ContextKey`),
  KEY `fk_TransactionHeader_2_idx` (`R_Id`),
  KEY `fk_TransactionHeader_3_idx` (`TES_Id`),
  KEY `fk_TransactionHeader_4` (`UH_Id`),
  CONSTRAINT `fk_TransactionHeader_1` FOREIGN KEY (`B_Id`) REFERENCES `Bot` (`B_Id`),
  CONSTRAINT `fk_TransactionHeader_2` FOREIGN KEY (`R_Id`) REFERENCES `Request` (`R_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_TransactionHeader_3` FOREIGN KEY (`TES_Id`) REFERENCES `TransactionExecutionStatus` (`TES_Id`),
  CONSTRAINT `fk_TransactionHeader_4` FOREIGN KEY (`UH_Id`) REFERENCES `User` (`UH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ChannelAssignmentLog`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ChannelAssignmentLog`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ChannelAssignmentLog` (
  `CAL_Id` bigint NOT NULL AUTO_INCREMENT,
  `TH_Id` bigint unsigned NOT NULL,
  `CAL_Reason` text,
  `CAL_Timestamp` datetime NOT NULL,
  `CHT_Id` bigint NOT NULL,
  PRIMARY KEY (`CAL_Id`),
  UNIQUE KEY `CAL_Id_UNIQUE` (`CAL_Id`),
  KEY `fk_ChannelAssignmentLog_1_idx` (`CHT_Id`),
  KEY `fk_ChannelAssignmentLog_2_idx` (`TH_Id`),
  CONSTRAINT `fk_ChannelAssignmentLog_1` FOREIGN KEY (`CHT_Id`) REFERENCES `ChannelType` (`CHT_Id`),
  CONSTRAINT `fk_ChannelAssignmentLog_2` FOREIGN KEY (`TH_Id`) REFERENCES `TransactionHeader` (`TH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Interaction`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Interaction`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Interaction` (
  `I_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `I_Title` text NOT NULL,
  `I_Message` text NOT NULL,
  `I_Content` text NOT NULL,
  `I_CreationTime` timestamp NOT NULL,
  `I_UpdationTime` timestamp NOT NULL,
  `I_CurrentStatus` bigint unsigned NOT NULL,
  `ST_Id` bigint unsigned NOT NULL,
  `I_SourceId` bigint unsigned NOT NULL,
  `I_Type` bigint unsigned NOT NULL,
  `ICFAT_Id` bigint unsigned NOT NULL,
  `I_ContextKey` varchar(255) NOT NULL,
  `I_IsOpened` bigint NOT NULL,
  `TH_Id` bigint unsigned NOT NULL,
  `I_Parameters` text NOT NULL,
  PRIMARY KEY (`I_Id`),
  UNIQUE KEY `I_Id_UNIQUE` (`I_Id`),
  KEY `fk_Interaction_1_idx` (`I_CurrentStatus`),
  KEY `fk_Interaction_2_idx` (`ST_Id`),
  KEY `fk_Interaction_3_idx` (`I_Type`),
  KEY `fk_Interaction_4_idx` (`ICFAT_Id`),
  KEY `fk_Interaction_5_idx` (`TH_Id`),
  CONSTRAINT `fk_Interaction_1` FOREIGN KEY (`I_CurrentStatus`) REFERENCES `InteractionStatus` (`IS_Id`),
  CONSTRAINT `fk_Interaction_2` FOREIGN KEY (`ST_Id`) REFERENCES `SourceType` (`ST_Id`),
  CONSTRAINT `fk_Interaction_3` FOREIGN KEY (`I_Type`) REFERENCES `InteractionType` (`IT_Id`),
  CONSTRAINT `fk_Interaction_4` FOREIGN KEY (`ICFAT_Id`) REFERENCES `InteractionCallForActionType` (`ICFAT_Id`),
  CONSTRAINT `fk_Interaction_5` FOREIGN KEY (`TH_Id`) REFERENCES `TransactionHeader` (`TH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Destination`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Destination`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Destination` (
  `D_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `I_Id` bigint unsigned NOT NULL,
  `DT_Id` bigint unsigned NOT NULL,
  PRIMARY KEY (`D_Id`),
  UNIQUE KEY `D_Id_UNIQUE` (`D_Id`),
  KEY `fk_Destination_1_idx` (`I_Id`),
  KEY `fk_Destination_2_idx` (`DT_Id`),
  CONSTRAINT `fk_Destination_1` FOREIGN KEY (`I_Id`) REFERENCES `Interaction` (`I_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Destination_2` FOREIGN KEY (`DT_Id`) REFERENCES `DestinationType` (`DT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `InteractionLog`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `InteractionLog`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `InteractionLog` (
  `IL_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `I_Id` bigint unsigned NOT NULL,
  `I_FromStatus` bigint unsigned NOT NULL,
  `I_ToStatus` bigint unsigned NOT NULL,
  `IL_CreationTime` timestamp NOT NULL,
  PRIMARY KEY (`IL_Id`),
  UNIQUE KEY `IL_Id_UNIQUE` (`IL_Id`),
  KEY `fk_InteractionLog_1_idx` (`I_Id`),
  KEY `fk_InteractionLog_2_idx` (`I_FromStatus`),
  KEY `fk_InteractionLog_3_idx` (`I_ToStatus`),
  CONSTRAINT `fk_InteractionLog_1` FOREIGN KEY (`I_Id`) REFERENCES `Interaction` (`I_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_InteractionLog_2` FOREIGN KEY (`I_FromStatus`) REFERENCES `InteractionStatus` (`IS_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_InteractionLog_3` FOREIGN KEY (`I_ToStatus`) REFERENCES `InteractionStatus` (`IS_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `WorkflowHeader`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `WorkflowHeader`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkflowHeader` (
  `WH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `CH_Id` bigint unsigned NOT NULL DEFAULT '0',
  `WH_Name` varchar(255) NOT NULL DEFAULT 'NA',
  `WT_Id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`WH_Id`),
  UNIQUE KEY `WH_Id_UNIQUE` (`WH_Id`),
  KEY `fk_WorkflowHeader_1_idx` (`CH_Id`),
  KEY `fk_WorkflowHeader_2_idx` (`WT_Id`),
  CONSTRAINT `fk_WorkflowHeader_1` FOREIGN KEY (`CH_Id`) REFERENCES `Client` (`CH_Id`),
  CONSTRAINT `fk_WorkflowHeader_2` FOREIGN KEY (`WT_Id`) REFERENCES `WorkflowTemplate` (`WT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci DELAY_KEY_WRITE=1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `WorkflowModule`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `WorkflowModule`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkflowModule` (
  `WM_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WTM_Id` bigint unsigned NOT NULL DEFAULT '0',
  `WM_Order` int NOT NULL DEFAULT '0',
  `WH_Id` bigint unsigned NOT NULL DEFAULT '0',
  `WM_Parameters` text NOT NULL,
  PRIMARY KEY (`WM_Id`),
  UNIQUE KEY `WM_Id_UNIQUE` (`WM_Id`),
  KEY `fk_WorkflowModule_2_idx` (`WTM_Id`),
  KEY `fk_WorkflowModule_1_idx` (`WH_Id`),
  CONSTRAINT `fk_WorkflowModule_1` FOREIGN KEY (`WH_Id`) REFERENCES `WorkflowHeader` (`WH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_WorkflowModule_2` FOREIGN KEY (`WTM_Id`) REFERENCES `WorkflowTemplateModule` (`WTM_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `Navigation`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Navigation`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Navigation` (
  `N_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WM_Id` bigint unsigned NOT NULL DEFAULT '0',
  `N_NavigationCode` varchar(255) NOT NULL,
  `N_Navigate_To_WM_Id` bigint unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`N_Id`),
  UNIQUE KEY `N_Id_UNIQUE` (`N_Id`),
  KEY `fk_Navigation_1` (`WM_Id`),
  KEY `fk_Navigation_2` (`N_Navigate_To_WM_Id`),
  CONSTRAINT `fk_Navigation_1` FOREIGN KEY (`WM_Id`) REFERENCES `WorkflowModule` (`WM_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Navigation_2` FOREIGN KEY (`N_Navigate_To_WM_Id`) REFERENCES `WorkflowModule` (`WM_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `RequestLog`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `RequestLog`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RequestLog` (
  `RL_Id` bigint NOT NULL AUTO_INCREMENT,
  `R_Id` bigint NOT NULL,
  `BC_Id` bigint NOT NULL,
  `RL_Status` varchar(255) NOT NULL,
  `RL_Attempt_Count` bigint DEFAULT NULL,
  `RL_Timestamp` timestamp NOT NULL,
  `RL_Data` text,
  PRIMARY KEY (`RL_Id`),
  UNIQUE KEY `RL_Id_UNIQUE` (`RL_Id`),
  KEY `fk_RequestLog_1_idx` (`R_Id`),
  KEY `fk_RequestLog_2_idx` (`BC_Id`),
  CONSTRAINT `fk_RequestLog_1` FOREIGN KEY (`R_Id`) REFERENCES `Request` (`R_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_RequestLog_2` FOREIGN KEY (`BC_Id`) REFERENCES `BotConnector` (`BC_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SpringSession`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `SpringSession`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SpringSession` (
  `PRIMARY_ID` char(36) NOT NULL,
  `SESSION_ID` char(36) NOT NULL,
  `CREATION_TIME` bigint NOT NULL,
  `LAST_ACCESS_TIME` bigint NOT NULL,
  `MAX_INACTIVE_INTERVAL` int NOT NULL,
  `EXPIRY_TIME` bigint NOT NULL,
  `PRINCIPAL_NAME` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PRIMARY_ID`),
  UNIQUE KEY `SPRING_SESSION_IX1` (`SESSION_ID`),
  KEY `SPRING_SESSION_IX2` (`EXPIRY_TIME`),
  KEY `SPRING_SESSION_IX3` (`PRINCIPAL_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SpringSession_ATTRIBUTES`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `SpringSession_ATTRIBUTES`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SpringSession_ATTRIBUTES` (
  `SESSION_PRIMARY_ID` char(36) NOT NULL,
  `ATTRIBUTE_NAME` varchar(255) NOT NULL,
  `ATTRIBUTE_BYTES` blob NOT NULL,
  PRIMARY KEY (`SESSION_PRIMARY_ID`,`ATTRIBUTE_NAME`),
  CONSTRAINT `SPRING_SESSION_ATTRIBUTES_FK` FOREIGN KEY (`SESSION_PRIMARY_ID`) REFERENCES `SpringSession` (`PRIMARY_ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TransactionLog`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `TransactionLog`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TransactionLog` (
  `TL_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `TH_Id` bigint unsigned NOT NULL,
  `WM_Id` bigint unsigned NOT NULL,
  `MS_Id` bigint unsigned NOT NULL,
  `TL_StatusChangeTime` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  PRIMARY KEY (`TL_Id`),
  KEY `fk_TransactionLog_1_idx` (`MS_Id`),
  KEY `fk_TransactionLog_2_idx` (`TH_Id`),
  KEY `fk_TransactionLog_3_idx` (`WM_Id`),
  CONSTRAINT `fk_TransactionLog_1` FOREIGN KEY (`MS_Id`) REFERENCES `ModuleStatus` (`MS_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_TransactionLog_2` FOREIGN KEY (`TH_Id`) REFERENCES `TransactionHeader` (`TH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_TransactionLog_3` FOREIGN KEY (`WM_Id`) REFERENCES `WorkflowModule` (`WM_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `UserRole`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `UserRole`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserRole` (
  `UR_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `RH_Id` bigint unsigned NOT NULL,
  `UH_Id` bigint unsigned NOT NULL,
  PRIMARY KEY (`UR_Id`),
  UNIQUE KEY `UR_Id_UNIQUE` (`UR_Id`),
  KEY `fk_UserRole_1_idx` (`RH_Id`),
  KEY `fk_UserRole_2_idx` (`UH_Id`),
  CONSTRAINT `fk_UserRole_1` FOREIGN KEY (`RH_Id`) REFERENCES `Role` (`RH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_UserRole_2` FOREIGN KEY (`UH_Id`) REFERENCES `User` (`UH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `WorkflowModuleUser`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `WorkflowModuleUser`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `WorkflowModuleUser` (
  `WMU_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `WM_Id` bigint unsigned NOT NULL,
  `UH_Id` bigint unsigned NOT NULL,
  PRIMARY KEY (`WMU_Id`),
  KEY `fk_WorkflowModuleUser_2_idx` (`WM_Id`),
  KEY `fk_WorkflowModuleUser_1_idx` (`UH_Id`),
  CONSTRAINT `fk_WorkflowModuleUser_1` FOREIGN KEY (`UH_Id`) REFERENCES `User` (`UH_Id`),
  CONSTRAINT `fk_WorkflowModuleUser_2` FOREIGN KEY (`WM_Id`) REFERENCES `WorkflowModule` (`WM_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci DELAY_KEY_WRITE=1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TransactionsObject`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `TransactionsObject`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TransactionsObject` (
  `TO_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `Object_Creation_Timestamp` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `RootBot_TH_Id` bigint NOT NULL,
  `Root_Tr_Context_Key` varchar(255) NOT NULL,
  `ParentBot_TH_Id` bigint NOT NULL,
  `TH_Id` bigint unsigned NOT NULL,
  `Tr_Context_Key` varchar(255) NOT NULL,
  `BP_Id` bigint NOT NULL,
  `B_Id` bigint NOT NULL,
  `Object_Name` varchar(255) NOT NULL,
  `Object_File_SCK` varchar(255) NOT NULL,
  `Object_Code` varchar(255) NOT NULL,
  `Object_Context_Key` varchar(255) NOT NULL,
  `Object_Format` varchar(255) NOT NULL,
  `Object_Status` varchar(255) NOT NULL,
  PRIMARY KEY (`TO_Id`),
  UNIQUE KEY `TO_Id_UNIQUE` (`TO_Id`),
  KEY `fk_TransactionsObject_1_idx` (`TH_Id`),
  CONSTRAINT `fk_TransactionsObject_1` FOREIGN KEY (`TH_Id`) REFERENCES `TransactionHeader` (`TH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BotConnectorTransactionsObject`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `BotConnectorTransactionsObject`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BotConnectorTransactionsObject` (
  `BCTO_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `BC_Id` bigint DEFAULT NULL,
  `TO_Id` bigint unsigned DEFAULT NULL,
  `RootBot_TH_Id` bigint DEFAULT NULL,
  PRIMARY KEY (`BCTO_Id`),
  KEY `fk_BotConnectorTransactionsObject_1_idx` (`BC_Id`),
  KEY `fk_BotConnectorTransactionsObject_2_idx` (`TO_Id`),
  CONSTRAINT `fk_BotConnectorTransactionsObject_1` FOREIGN KEY (`BC_Id`) REFERENCES `BotConnector` (`BC_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_BotConnectorTransactionsObject_2` FOREIGN KEY (`TO_Id`) REFERENCES `TransactionsObject` (`TO_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `FunctionCommunicationTypeConfig`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `FunctionCommunicationTypeConfig`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FunctionCommunicationTypeConfig` (
  `FCTC_Id` int NOT NULL AUTO_INCREMENT,
  `Function_Name` varchar(255) NOT NULL,
  `Communication_Type` varchar(255) NOT NULL,
  `FCTC_Key` varchar(255) NOT NULL,
  `FCTC_Value` varchar(255) NOT NULL,
  PRIMARY KEY (`FCTC_Id`),
  UNIQUE KEY `FCCC_Id_UNIQUE` (`FCTC_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database
--

DELIMITER ;;
drop FUNCTION if exists `nextval`;
CREATE DEFINER=`root`@`%` FUNCTION `nextval`(`seq_name` varchar(255)) RETURNS bigint
    READS SQL DATA
BEGIN
DECLARE cur_val bigint(20);

SELECT
	sequence_cur_value INTO cur_val
FROM
	`SequenceData`
WHERE
	sequence_name = seq_name;

IF cur_val IS NOT NULL THEN
UPDATE
	`SequenceData`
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

DELIMITER ;;
drop procedure if exists CheckIfTransactionIsPending;
CREATE DEFINER=`root`@`%` PROCEDURE `CheckIfTransactionIsPending`(
IN Input_BP_Id bigint(20), IN Input_WH_Id bigint(20), IN Input_TH_Id bigint(20))
BEGIN

drop table if exists workflow_dummy;
CREATE TEMPORARY TABLE workflow_dummy AS
SELECT * FROM TransactionHeader
WHERE TH_ID = Input_TH_Id and BP_Id = Input_BP_Id AND MS_Id not in
(SELECT MS_ID FROM ModuleStatus ms WHERE ms.MH_Id in
(SELECT MH_ID FROM UseCaseModule ucm WHERE ucm.UCM_Id in
(SELECT UCM_ID FROM WorkflowModule wm WHERE wm.WH_Id = Input_WH_Id AND WM_ORDER in
(SELECT max(WM_ORDER) FROM WorkflowModule WHERE WH_ID = Input_WH_Id))));

drop table if exists workflow_dummy1;
CREATE TEMPORARY TABLE workflow_dummy1 AS
select wd.*, ms.MH_Id from workflow_dummy wd inner join ModuleStatus ms
on(wd.MS_Id = ms.MS_Id) inner join StatusTypeHeader sth on (ms.STH_Id = sth.STH_Id)
where sth.STH_Name = "Success";

drop table if exists workflow_dummy2;
CREATE TEMPORARY TABLE workflow_dummy2 AS
select wd1.*, ucm.UCM_Id from workflow_dummy1 wd1 inner join UseCaseModule ucm
on(wd1.MH_Id = ucm.MH_Id)
where ucm.UCH_Id = (SELECT UCH_Id from WorkflowTemplate wt where wt.WT_Id =
(SELECT WT_Id from WorkflowHeader wh where wh.WH_Id = Input_WH_Id));

/*
workflow_dummy3 Table contains TH_Id, MS_Id, TH_ContextKey column (of
pending transaction of provided WH_Id) from Workflow_dummy2 and WM_Id (of
pending transaction of provided WH_Id) from WorkflowModule.
*/
/*-about query.
joining Workflow_dummy2 with WorkflowModule on UCM_Id.
Using The Provided WH_Id, WM_Id is fetched from WorkflowModule.
*/
drop table if exists workflow_dummy3;
CREATE TEMPORARY TABLE workflow_dummy3 AS
select TH_ID, MS_Id, TH_ContextKey, wm.WM_ID from workflow_dummy2 wd2 inner join WorkflowModule wm
on(wd2.UCM_Id = wm.UCM_Id)
where WH_Id = Input_WH_Id;

select * from workflow_dummy3;

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists ClearAllTransactions;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearAllTransactions`()
BEGIN

/* here it first truncate below mentioned table and update the sequence_cur_value=1
in SequenceData table for the below mentioned table */

SET FOREIGN_KEY_CHECKS = 0; 
TRUNCATE TransactionLog;
TRUNCATE TransactionHeader;
TRUNCATE Destination;
TRUNCATE InteractionLog;
TRUNCATE Interaction;
TRUNCATE RequestLog;
TRUNCATE Request;
TRUNCATE ChannelAssignmentLog;

SET FOREIGN_KEY_CHECKS = 1; 

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists ClearAllBotInstances;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearAllBotInstances`()
BEGIN
SET FOREIGN_KEY_CHECKS = 0; 
TRUNCATE table Bot; 
TRUNCATE table BotConnector;
TRUNCATE table BotParticipant;
TRUNCATE table Navigation;
TRUNCATE table WorkflowHeader;
TRUNCATE table WorkflowModule;
TRUNCATE table WorkflowModuleUser;
SET FOREIGN_KEY_CHECKS = 1;
CALL `ClearAllTransactions`();
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists ClearTransaction;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearTransaction`(IN TH_Id BIGINT(20))
BEGIN

Delete from Request r where r.R_Id = (SELECT R_Id from TransactionHeader th where th.TH_Id = TH_Id);
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetAllModulesForWorkflow;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllModulesForWorkflow`(IN WH_Id BIGINT(20))
BEGIN

/* returns all the modules required for Workflow for the given WH_Id */

SELECT wm.WM_Id,mh.MH_Name,wm.WM_Order,mh.MH_Parameter,wm.WM_Parameters,mth.MTH_Name,wmr.MRT_ModuleRoleName FROM WorkflowModule wm 
inner join WorkflowTemplateModule wtm 
on(wm.WTM_Id=wtm.WTM_Id)
inner join ModuleHeader mh 
on(wtm.MH_Id=mh.MH_Id)
inner join ModuleType mth
on(mh.MTH_Id=mth.MTH_Id)
inner join WorkflowHeader wh
on(wm.WH_Id=wh.WH_Id)
inner join WorkflowTemplateModule wtm2
on(wh.WT_Id=wtm2.WT_Id and wm.WTM_Id=wtm2.WTM_Id and wm.WM_Order=wtm2.WTM_Order)
inner join ModuleRoleType wmr
on(wtm2.MRT_Id=wmr.MRT_Id)
where wm.WH_Id=WH_Id
order by wm.WM_Order;
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetAllPendingRequests;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllPendingRequests`(IN BC_Id BIGINT(20))
BEGIN
  SELECT * FROM Request WHERE Request.R_Id IN 
  (SELECT DISTINCT (req.R_Id)
  FROM Request req
  INNER JOIN RequestLog rl
  ON(req.R_Id=rl.R_Id)
  WHERE rl.BC_Id = BC_Id AND rl.RL_Status = "ProcessingAckNotRecd");
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetBotListForParticularUserOrClient;
CREATE DEFINER=`root`@`%` PROCEDURE `GetBotListForParticularUserOrClient`(
IN UH_Id INT(20),IN CH_Id INT(20)
)
BEGIN

/* to run this procedure we need to put either of CH_Id or UH_Id to -1 */

   IF UH_Id > 0 AND CH_Id = -1 THEN /* return WorkflowHeader(WH_Id,WH_Name,CH_Id,WT_Id) for respective 
UserHeader(UH_Id) from UH_Id present in ClientUser */

      select uh.UH_Id, wh.* ,wt.WT_Name
      from UserHeader uh inner join ClientUser cu on(uh.UH_Id=cu.UH_Id)
      inner join WorkflowHeader  wh on (cu.CH_Id=wh.CH_Id) inner join WorkflowTemplate wt on(wh.WT_Id=wt.WT_Id) where uh.UH_Id = UH_Id;



   ELSEIF CH_Id > 0 AND UH_Id = -1 THEN 
/* return WorkflowHeader(WH_Id,WH_Name,CH_Id,WT_Id) for respective 
ClientHeader(CH_Id) */

      select  wh.*,wt.WT_Name
      from WorkflowHeader wh  inner join WorkflowTemplate wt on(wh.WT_Id=wt.WT_Id) where wh.CH_Id = CH_Id;
      
	END IF;

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetParticipantBots;
CREATE DEFINER=`root`@`%` PROCEDURE `GetParticipantBots`(IN Input_B_Id bigint)
BEGIN
select bp.BP_ParticipantId
from BotParticipant bp
where bp.BP_Parent_B_Id = Input_B_Id;

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetTransactionDetail;
CREATE DEFINER=`root`@`%` PROCEDURE `GetTransactionDetail`(
IN Input_BP_Id bigint(20), IN Input_WH_Id bigint(20), IN Input_TH_Id bigint(20))
BEGIN

drop table if exists workflow_dummy;
CREATE TEMPORARY TABLE workflow_dummy AS
SELECT * FROM TransactionHeader
WHERE TH_ID = Input_TH_Id and BP_Id = Input_BP_Id;

drop table if exists workflow_dummy1;
CREATE TEMPORARY TABLE workflow_dummy1 AS
select wd.*, ms.MH_Id from workflow_dummy wd inner join ModuleStatus ms
on(wd.MS_Id = ms.MS_Id) inner join StatusType sth on (ms.STH_Id = sth.STH_Id)
where sth.STH_Name = "Success";

drop table if exists workflow_dummy2;
CREATE TEMPORARY TABLE workflow_dummy2 AS
select wd1.*, ucm.UCM_Id from workflow_dummy1 wd1 inner join UseCaseModule ucm
on(wd1.MH_Id = ucm.MH_Id)
where ucm.UCH_Id = (SELECT UCH_Id from WorkflowTemplate wt where wt.WT_Id =
(SELECT WT_Id from WorkflowHeader wh where wh.WH_Id = Input_WH_Id));

/*
workflow_dummy3 Table contains TH_Id, MS_Id, TH_ContextKey column (of
pending transaction of provided WH_Id) from Workflow_dummy2 and WM_Id (of
pending transaction of provided WH_Id) from WorkflowModule.
*/
/*-about query.
joining Workflow_dummy2 with WorkflowModule on UCM_Id.
Using The Provided WH_Id, WM_Id is fetched from WorkflowModule.
*/
drop table if exists workflow_dummy3;
CREATE TEMPORARY TABLE workflow_dummy3 AS
select TH_ID, MS_Id, TH_ContextKey, wm.WM_ID from workflow_dummy2 wd2 inner join WorkflowModule wm
on(wd2.UCM_Id = wm.UCM_Id)
where WH_Id = Input_WH_Id;

select * from workflow_dummy3;

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetUserDetails;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUserDetails`(IN username varchar(255))
BEGIN

SELECT uh.UH_Id, UH_LoginName, UH_LoginPassword, 
UH_LoginExpiryDateTime, RH_RoleName FROM User uh 
inner join UserRole ur 
inner join Role rh 
on (uh.UH_Id=ur.UH_Id) and (ur.RH_Id=rh.RH_Id)
where UH_LoginName=username;
 
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetUsersForClient;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUsersForClient`(IN CH_Id BIGINT(20))
BEGIN

/* return all columns from UserHeader(UH_Id,UH_FirstName,UH_LastName,UH_LoginName,
UH_LoginPassword,UH_CreationDateTime,UH_ActiveStatus,UH_ActivationDateTime) */

SELECT * FROM User uh where uh.CH_Id = CH_Id;
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetWMParameter;
CREATE DEFINER=`root`@`%` PROCEDURE `GetWMParameter`(
IN Input_WH_Id bigint(20), IN Input_MH_Name  varchar(255))
BEGIN
DECLARE UCH_ID bigint DEFAULT 0;

select wt.UCH_Id from WorkflowTemplate wt where wt.WT_Id = 
(select wh.WT_Id from WorkflowHeader wh where wh.WH_Id = Input_WH_Id) INTO UCH_ID;

select wm.WM_Id, wm.WM_Parameters from WorkflowModule wm where wm.WH_Id = Input_WH_Id and 
wm.WTM_Id in (select wtm.WTM_Id from WorkflowTemplateModule wtm where wtm.MH_Id = 
(select mh.MH_Id from ModuleHeader mh where mh.MH_Name = Input_MH_Name));

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetWMParametersOfModuleForAllBots;
CREATE DEFINER=`root`@`%` PROCEDURE `GetWMParametersOfModuleForAllBots`(IN Input_MH_Name varchar(255))
BEGIN
    select wm.WH_Id, wm.WM_Id, wm.WM_parameters from WorkflowModule wm, ModuleHeader mh,
WorkflowTemplateModule wtm where mh.MH_Name = Input_MH_Name and
mh.MH_Id = wtm.MH_Id and wtm.WTM_Id = wm.WTM_Id;
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetAllRequestsForUser;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllRequestsForUser`(IN pUH_Id BIGINT,
pLastTimestamp Timestamp, pCurrentTimestamp Timestamp)
BEGIN
	 DECLARE is_done INTEGER DEFAULT 0;
	 DECLARE r_status VARCHAR(255);
	 DECLARE r_referencenumber VARCHAR(255);
	 DECLARE r_id BIGINT default 0;
	 DECLARE r_timestamp TIMESTAMP;
	 
	 DECLARE request_cursor CURSOR FOR SELECT Request.R_Id, Request.R_ReferenceNumber,
	 Request.R_Timestamp FROM Request where Request.UH_Id = pUH_Id;
     
	 DECLARE CONTINUE HANDLER FOR NOT FOUND SET is_done = 1;
     
	 DROP TABLE IF EXISTS RequestTemp;
     CREATE TEMPORARY TABLE RequestTemp(R_Id BIGINT, R_ReferenceNumber varchar(255), 
     R_Status varchar(255), R_Timestamp Timestamp);

     OPEN request_cursor;
    	get_request : LOOP
			
            FETCH NEXT FROM request_cursor INTO r_id, r_referencenumber, r_timestamp;
            
            IF EXISTS (SELECT RL_Status FROM RequestLog WHERE RequestLog.R_Id = r_id AND 
			RequestLog.RL_Timestamp BETWEEN pLastTimestamp AND pCurrentTimestamp 
			ORDER BY RL_Timestamp DESC LIMIT 1) THEN 
				SELECT CASE 
					WHEN RL_Status = "ProcessingRequested" THEN "Pending"
					WHEN RL_Status = "Pending" THEN "Pending"
					WHEN RL_Status = "ProcessingAckRecd" THEN "In-Progress"
					WHEN RL_Status = "DispatchAttempted" THEN "In-Progress"
					WHEN RL_Status = "ProcessingCompleted" THEN "In-Progress"
					WHEN RL_Status = "ProcessingError" THEN "In-Error"
					WHEN RL_Status = "ProcessingACKNotRecd" THEN "In-Error"
					WHEN RL_Status = "DispatchSuccess" THEN "In-Progress"
                    WHEN RL_Status = "DispatchError" THEN "In-Progress"
					ELSE NULL
				END into r_status FROM RequestLog WHERE RequestLog.R_Id = r_id AND 
				RequestLog.RL_Timestamp BETWEEN pLastTimestamp AND pCurrentTimestamp 
				ORDER BY RL_Timestamp DESC LIMIT 1;
			ELSE 
				SELECT NULL INTO r_status;
			END IF;
			
			IF r_status IS NOT NULL THEN
				IF NOT EXISTS (SELECT R_Id FROM RequestTemp WHERE RequestTemp.R_Id = r_id) THEN
					INSERT INTO RequestTemp VALUES(r_id, r_referencenumber, r_status, r_timestamp);
				END IF;
			END IF;
            
            IF is_done = 1 THEN
				LEAVE get_request;
			END IF;
            
		END LOOP get_request;
        
	CLOSE request_cursor;
    
    SELECT * FROM RequestTemp;
    
    DROP TABLE IF EXISTS Dtect.RequestTemp;

END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetAssignedBotsToClient;
CREATE DEFINER=`root`@`localhost` PROCEDURE `GetAssignedBotsToClient`(IN pUH_Id BIGINT)
BEGIN
	
    #Declare ClientType and initialize with Consumer(2)
    DECLARE client_type BIGINT DEFAULT 3;
    
    #Get assigned bot to the client
    IF (SELECT CLT_Id FROM Client WHERE CH_Id = (SELECT CH_Id FROM User 
    WHERE User.UH_Id = pUH_Id)) = client_type THEN
		SELECT DISTINCT CB.B_Id FROM ClientBot as CB
		INNER JOIN TransactionHeader as TH ON CB.B_Id = TH.B_Id
		WHERE TH.ParentBot_TH_Id = -1 and TH.RootBot_TH_Id = -1 and TH.UH_Id = pUH_Id;
    END IF;
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists AssignBotsToClient;
CREATE DEFINER=`root`@`%` PROCEDURE `AssignBotsToClient`(IN Bot_Name TEXT, IN Client_Name VARCHAR(255))
BEGIN
	  DECLARE b_id BIGINT;
    DECLARE ch_id BIGINT;
    
    SELECT Bot.B_Id INTO b_id FROM Bot WHERE Bot.B_Name = Bot_Name;
    SELECT Client.CH_Id INTO ch_id FROM Client WHERE Client.CH_Name = Client_Name;
  
    IF b_id IS NOT NULL AND ch_id IS NOT NULL THEN
    IF NOT EXISTS (SELECT * FROM ClientBot WHERE ClientBot.CH_Id = ch_id 
        AND ClientBot.B_Id = b_id) THEN
      INSERT INTO ClientBot(CH_Id, B_Id) VALUES(ch_id, b_id);
    END IF;
  END IF;
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetUseCaseCodeForClient;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUseCaseCodeForClient`(IN CH_Id BIGINT)
BEGIN
	SELECT UseCaseHeader.UCH_Code FROM UseCaseHeader WHERE UCH_Id IN
	(SELECT BotType.UCH_Id FROM BotType WHERE BotType.BT_Id IN 
	(SELECT BT_Id FROM Bot INNER JOIN ClientBot ON Bot.B_Id = ClientBot.B_Id 
	WHERE ClientBot.CH_Id = CH_Id));
END ;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetRootTransactions;
CREATE DEFINER=`root`@`%` PROCEDURE `GetRootTransactions`(in pUH_Id bigint)
begin
  
 
   DECLARE CLIENT_TYPE_SELF BIGINT DEFAULT 1;
   SET @lTransaction_Completed = 2;
   SET @lTransaction_Status_Valid = 1;
   SET @lTransaction_Status_Invalid = 0;
   SET @lParentBot_TH_Id = -1;
   SET @lRootBot_TH_Id = -1;
   SET SQL_SAFE_UPDATES = 0;

  DROP TABLE IF EXISTS temp_user_transactions;
   create TEMPORARY table temp_user_transactions
   (
      TH_Id bigint,
      TH_CreationDateTimestamp datetime,
      ParentBot_TH_Id bigint,
      RootBot_TH_Id bigint,
      TH_DisplayName varchar(500),
      T_Status bigint,
      B_FriendlyName text,
      CHT_Id bigint default 0,
      B_Id bigint,
      TH_ContextKey VARCHAR(255),
      MH_Name VARCHAR(255),
      TES_Id bigint
   );
   
   DROP TABLE IF EXISTS temp_transaction_interactions;
   create TEMPORARY table temp_transaction_interactions
   (
   I_Id bigint,
   I_Title text,
   I_Message text,
   I_Content text,
   I_Parameters text,
   I_CreationTime timestamp,
   I_CurrentStatus bigint,
   I_SourceId bigint,
   I_Type bigint,
   ICFAT_Id bigint,
   ST_Id bigint,
   TH_Id bigint,
   TTH_Id bigint
   );
 
   truncate table temp_user_transactions;
     
   truncate table temp_transaction_interactions;  
    
   IF (SELECT CLT_Id FROM Client WHERE CH_Id = (SELECT CH_Id FROM User
   WHERE User.UH_Id = pUH_Id)) = CLIENT_TYPE_SELF THEN
       insert into temp_user_transactions SELECT TH.TH_Id, TH.TH_CreationDateTimestamp, TH.ParentBot_TH_Id, TH.RootBot_TH_Id, TH.TH_DisplayName, IF(TH.TES_Id = @lTransaction_Completed,@lTransaction_Status_Valid,@lTransaction_Status_Invalid) as T_Status, B.B_FriendlyName, TH.MS_Id, TH.B_Id, TH.TH_ContextKey, (SELECT MH_Name from ModuleHeader where ModuleHeader.MH_Id = (SELECT MH_Id from ModuleStatus where ModuleStatus.MS_Id = TH.MS_Id)), TH.TES_Id from TransactionHeader as TH
       INNER JOIN Bot as B ON TH.B_Id = B.B_Id
       WHERE TH.ParentBot_TH_Id = @lParentBot_TH_Id and TH.RootBot_TH_Id = @lRootBot_TH_Id order by TH_Id;
   else
       insert into temp_user_transactions SELECT TH.TH_Id, TH.TH_CreationDateTimestamp, TH.ParentBot_TH_Id, TH.RootBot_TH_Id, TH.TH_DisplayName, IF(TH.TES_Id = @lTransaction_Completed,@lTransaction_Status_Valid,@lTransaction_Status_Invalid) as T_Status, B.B_FriendlyName, TH.MS_Id, TH.B_Id, TH.TH_ContextKey, (SELECT MH_Name from ModuleHeader where ModuleHeader.MH_Id = (SELECT MH_Id from ModuleStatus where ModuleStatus.MS_Id = TH.MS_Id)), TH.TES_Id from TransactionHeader as TH
       INNER JOIN Bot as B ON TH.B_Id = B.B_Id
       where TH.B_Id in (
       SELECT distinct(B_Id) from ClientBot where CH_Id =(
       SELECT CH_Id from User
       WHERE UH_Id = pUH_Id)) and UH_Id = pUH_Id order by TH_Id;
   END IF;
  
   begin
       declare is_done int default 0;
       declare sTH_Id bigint;
       declare c1 cursor for select TH_Id from temp_user_transactions;
       declare continue handler for not found set is_done = 1;
       open c1;
  
   getdata:loop
       fetch c1 into sTH_Id;
      
       if is_done = 1 then
           leave getdata;
       end if;
       if sTH_Id <> 0 then
       update temp_user_transactions set CHT_Id = (SELECT CHT_Id FROM ChannelAssignmentLog WHERE TH_Id = sTH_Id order by CAL_Timestamp desc limit 1)
       where TH_Id = sTH_Id;
       end if;   
      
       call GetAllTransactionInteractions(sTH_Id);
      
  end loop;
  select * from temp_user_transactions;
  close c1;
  end;
end;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetAllTransactionInteractions;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllTransactionInteractions`(in pTH_Id bigint)
begin
 
declare is_done int default 0;
declare sTH_Id bigint;
declare V_I_Id bigint;
declare V_I_Title text;
declare V_I_Message text;
declare V_I_Content text;
declare V_I_Parameters text;
declare V_I_CreationTime datetime;
declare V_I_CurrentStatus bigint;
declare V_I_SourceId bigint;
declare V_I_Type bigint;
declare V_ICFAT_Id bigint;
declare V_ST_Id bigint;
declare V_TH_Id bigint;
declare c1 cursor for select TH_Id from TransactionHeader where RootBot_TH_Id = pTH_Id;
declare continue handler for not found set is_done = 1;
 
open c1;
 
getdata:loop
       fetch c1 into sTH_Id;
      
      
      
       if is_done = 1 then
           leave getdata;
       end if;
      
       if sTH_Id > 0 then
       insert into temp_transaction_interactions select I_Id, I_Title, I_Message, I_Content, I_Parameters, I_CreationTime, I_CurrentStatus, I_SourceId, I_Type, ICFAT_Id, ST_Id, TH_Id,I_IsOpened  from Interaction where TH_Id = sTH_Id;
      
       end if;
       if sTH_Id > 0 then
       update temp_transaction_interactions set TTH_Id = pTH_Id where TH_Id = sTH_Id;
       end if;
      
end loop;
end;;
DELIMITER ;

DELIMITER ;;
drop procedure if exists GetAllInteractions;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllInteractions`()
begin
select * from temp_transaction_interactions;
End;;
DELIMITER ;

DROP PROCEDURE IF EXISTS `DeleteDtectData`;

DELIMITER //

CREATE PROCEDURE `DeleteDtectData`(IN p_CK VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during Dtect data delete' AS "RESULT";
        RESIGNAL;
    END;

    START TRANSACTION;
    -- Step 4: Dtect Database
    -- TransactionHeader Deletion
    DELETE FROM TransactionHeader WHERE TH_ContextKey = p_CK;

    -- Request Deletion
    DELETE FROM Request WHERE R_ReferenceNumber = p_CK;
    
    COMMIT;

    SELECT 'Delete Dtect data successful' AS "RESULT";
END //

DELIMITER ;




-- Dump completed on 2022-11-21 13:02:51
