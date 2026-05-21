-- MySQL dump 10.13  Distrib 8.0.42, for Linux (x86_64)
--
-- Host: 10.10.1.55    Database: Queryfic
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
-- Table structure for table `App`
--

DROP TABLE IF EXISTS `App`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `App` (
  `A_Id` bigint NOT NULL AUTO_INCREMENT,
  `A_Name` varchar(255) NOT NULL,
  `A_Icon` varchar(255) NOT NULL,
  `A_Description` varchar(255) DEFAULT NULL,
  `A_Type` bigint NOT NULL,
  `A_Metadata` varchar(255) DEFAULT NULL,
  `A_Code` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`A_Id`),
  UNIQUE KEY `A_Name` (`A_Name`),
  UNIQUE KEY `A_Code_UNIQUE` (`A_Code`),
  KEY `fk_app_apptype` (`A_Type`),
  CONSTRAINT `fk_app_apptype` FOREIGN KEY (`A_Type`) REFERENCES `AppType` (`AT_Id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AppFunctions`
--

DROP TABLE IF EXISTS `AppFunctions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AppFunctions` (
  `AF_Id` bigint NOT NULL AUTO_INCREMENT,
  `A_Id` bigint NOT NULL,
  `FN_Id` bigint NOT NULL,
  PRIMARY KEY (`AF_Id`),
  KEY `fk_appfunctions_app` (`A_Id`),
  CONSTRAINT `fk_appfunctions_app` FOREIGN KEY (`A_Id`) REFERENCES `App` (`A_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `AppType`
--

DROP TABLE IF EXISTS `AppType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AppType` (
  `AT_Id` bigint NOT NULL AUTO_INCREMENT,
  `AT_Name` varchar(255) NOT NULL,
  `AT_Metadata_Template` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`AT_Id`),
  UNIQUE KEY `AT_Name` (`AT_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `DocumentTypeFunctions`
--

DROP TABLE IF EXISTS `DocumentTypeFunctions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DocumentTypeFunctions` (
  `DTF_Id` bigint NOT NULL AUTO_INCREMENT,
  `DT_Id` bigint NOT NULL,
  `FN_Id` bigint NOT NULL,
  PRIMARY KEY (`DTF_Id`),
  UNIQUE KEY `DTF_Id_UNIQUE` (`DTF_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `LLMHelper`
--

DROP TABLE IF EXISTS `LLMHelper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LLMHelper` (
  `LLMH_Id` smallint NOT NULL AUTO_INCREMENT,
  `LLMH_Module_Name` varchar(255) NOT NULL,
  `LLMH_Class_Name` varchar(255) NOT NULL,
  `LLMH_Functions_Name` text NOT NULL,
  PRIMARY KEY (`LLMH_Id`),
  UNIQUE KEY `LLMH_Id_UNIQUE` (`LLMH_Id`),
  UNIQUE KEY `LLMH_Module_Name_UNIQUE` (`LLMH_Module_Name`),
  UNIQUE KEY `LLMH_Class_Name_UNIQUE` (`LLMH_Class_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `LLMProvider`
--

DROP TABLE IF EXISTS `LLMProvider`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LLMProvider` (
  `LLMP_Id` smallint NOT NULL AUTO_INCREMENT,
  `LLMP_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`LLMP_Id`),
  UNIQUE KEY `LLMP_Id_UNIQUE` (`LLMP_Id`),
  UNIQUE KEY `LLMP_Name_UNIQUE` (`LLMP_Name`),
  KEY `LLMP_Id_Index` (`LLMP_Id`),
  KEY `LLMP_Name_Index` (`LLMP_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `LLMStatus`
--

DROP TABLE IF EXISTS `LLMStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LLMStatus` (
  `LLMS_Id` smallint NOT NULL AUTO_INCREMENT,
  `LLMS_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`LLMS_Id`),
  UNIQUE KEY `LLMS_Id_UNIQUE` (`LLMS_Id`),
  UNIQUE KEY `LLMS_Name_UNIQUE` (`LLMS_Name`),
  KEY `LLMS_Id_Index` (`LLMS_Id`),
  KEY `LLMS_Name_Index` (`LLMS_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `LargeLanguageModel`
--

DROP TABLE IF EXISTS `LargeLanguageModel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `LargeLanguageModel` (
  `LLM_Id` bigint NOT NULL AUTO_INCREMENT,
  `LLM_Name` varchar(255) NOT NULL,
  `LLM_Friendly_Name` varchar(45) NOT NULL,
  `LLMP_Id` smallint NOT NULL,
  `LLM_Version` varchar(45) NOT NULL,
  `LLM_Endpoint` varchar(255) NOT NULL,
  `LLM_Api_Key` varchar(255) DEFAULT NULL,
  `LLM_Parameters` blob NOT NULL,
  `LLM_Created_On` datetime NOT NULL,
  `LLM_Updated_On` datetime DEFAULT NULL,
  `LLM_Expiry_Date` datetime DEFAULT NULL,
  `LLMS_Id` smallint NOT NULL,
  `LLMH_Id` smallint NOT NULL,
  PRIMARY KEY (`LLM_Id`),
  UNIQUE KEY `LLM_Id_UNIQUE` (`LLM_Id`),
  UNIQUE KEY `LLM_Friendly_Name_UNIQUE` (`LLM_Friendly_Name`),
  KEY `fk_LargeLanguageModel_1_idx` (`LLMP_Id`),
  KEY `fk_LargeLanguageModel_2_idx` (`LLMS_Id`),
  KEY `LLM_Id_Index` (`LLM_Id`),
  KEY `LLM_Name_Index` (`LLM_Name`),
  KEY `LLM_Friendly_Name_Index` (`LLM_Friendly_Name`),
  KEY `fk_LargeLanguageModel_3_idx` (`LLMH_Id`),
  CONSTRAINT `fk_LargeLanguageModel_1` FOREIGN KEY (`LLMP_Id`) REFERENCES `LLMProvider` (`LLMP_Id`),
  CONSTRAINT `fk_LargeLanguageModel_2` FOREIGN KEY (`LLMS_Id`) REFERENCES `LLMStatus` (`LLMS_Id`),
  CONSTRAINT `fk_LargeLanguageModel_3` FOREIGN KEY (`LLMH_Id`) REFERENCES `LLMHelper` (`LLMH_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `MetaDataMaster`
--

DROP TABLE IF EXISTS `MetaDataMaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MetaDataMaster` (
  `MDM_Id` bigint NOT NULL AUTO_INCREMENT,
  `MDM_Name` varchar(45) NOT NULL,
  PRIMARY KEY (`MDM_Id`),
  UNIQUE KEY `MDM_Id_UNIQUE` (`MDM_Id`),
  UNIQUE KEY `MDM_Name_UNIQUE` (`MDM_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `MetadataClientType`
--

DROP TABLE IF EXISTS `MetadataClientType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MetadataClientType` (
  `MDCT_Id` bigint NOT NULL AUTO_INCREMENT,
  `MDCT_Name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_Synonyms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_Description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_File_Name` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_Type_Of_Business_Function` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_Industry` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_Nature_Of_Assignment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `MDCT_Client_Problem_Statement` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  PRIMARY KEY (`MDCT_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `MetadataDocumentType`
--

DROP TABLE IF EXISTS `MetadataDocumentType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MetadataDocumentType` (
  `MDDT_Id` bigint NOT NULL AUTO_INCREMENT,
  `MDDT_Name` varchar(255) DEFAULT NULL,
  `MDDT_Synonyms` text,
  PRIMARY KEY (`MDDT_Id`),
  UNIQUE KEY `MDDT_Id_UNIQUE` (`MDDT_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `MetadataIndustryType`
--

DROP TABLE IF EXISTS `MetadataIndustryType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MetadataIndustryType` (
  `MDIT_Id` bigint NOT NULL AUTO_INCREMENT,
  `MDIT_Name` varchar(255) DEFAULT NULL,
  `MDIT_Synonyms` text,
  PRIMARY KEY (`MDIT_Id`),
  UNIQUE KEY `MDIT_Id_UNIQUE` (`MDIT_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ObjectMetaDataStore`
--

DROP TABLE IF EXISTS `ObjectMetaDataStore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ObjectMetaDataStore` (
  `OMDS_Id` bigint NOT NULL AUTO_INCREMENT,
  `QDO_Id` bigint NOT NULL,
  `MDM_Id` bigint NOT NULL,
  `OMS_Value` text NOT NULL,
  PRIMARY KEY (`OMDS_Id`),
  UNIQUE KEY `OMDS_Id_UNIQUE` (`OMDS_Id`),
  KEY `QDO_Id_idx` (`QDO_Id`),
  KEY `MDM_Id_idx` (`MDM_Id`),
  CONSTRAINT `fk_ObjectMetaDataStore_MDM_Id` FOREIGN KEY (`MDM_Id`) REFERENCES `MetaDataMaster` (`MDM_Id`),
  CONSTRAINT `fk_ObjectMetaDataStore_QDO_Id` FOREIGN KEY (`QDO_Id`) REFERENCES `QDataObject` (`QDO_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `OrganizationContentLlmMapping`
--

DROP TABLE IF EXISTS `OrganizationContentLlmMapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrganizationContentLlmMapping` (
  `OCLM_Id` bigint NOT NULL AUTO_INCREMENT,
  `OH_Id` bigint NOT NULL,
  `CT_Id` bigint NOT NULL,
  `LLM_Id` bigint NOT NULL,
  PRIMARY KEY (`OCLM_Id`),
  UNIQUE KEY `OCLM_Id_UNIQUE` (`OCLM_Id`),
  KEY `OCLM_Id_Index` (`OCLM_Id`),
  KEY `OH_Id_Index` (`OH_Id`),
  KEY `CT_Id_Index` (`CT_Id`),
  KEY `LLM_Id_Index` (`LLM_Id`),
  CONSTRAINT `fk_OrganizationContentLlmMapping_1` FOREIGN KEY (`LLM_Id`) REFERENCES `LargeLanguageModel` (`LLM_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QBatch`
--

DROP TABLE IF EXISTS `QBatch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QBatch` (
  `QB_Id` bigint NOT NULL AUTO_INCREMENT,
  `QB_Code` varchar(255) DEFAULT NULL,
  `QB_Start_Timestamp` datetime DEFAULT NULL,
  `QB_End_Timestamp` datetime DEFAULT NULL,
  `QPS_Id` bigint NOT NULL,
  `QB_Input_File_SCK` varchar(255) DEFAULT NULL,
  `QB_Output_File_SCK` varchar(255) DEFAULT NULL,
  `LLM_Id` bigint NOT NULL,
  PRIMARY KEY (`QB_Id`),
  UNIQUE KEY `QB_Code` (`QB_Code`),
  KEY `fk_QBatch_1_idx` (`LLM_Id`),
  KEY `fk_qbatch_qps` (`QPS_Id`),
  CONSTRAINT `fk_QBatch_1` FOREIGN KEY (`LLM_Id`) REFERENCES `LargeLanguageModel` (`LLM_Id`),
  CONSTRAINT `fk_qbatch_qps` FOREIGN KEY (`QPS_Id`) REFERENCES `QProcessingStatus` (`QPS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QChannel`
--

DROP TABLE IF EXISTS `QChannel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QChannel` (
  `QCH_Id` int NOT NULL AUTO_INCREMENT,
  `QCH_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`QCH_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QChannelConfiguration`
--

DROP TABLE IF EXISTS `QChannelConfiguration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QChannelConfiguration` (
  `QCC_Id` bigint NOT NULL AUTO_INCREMENT,
  `QCC_Variable_Name` varchar(255) NOT NULL,
  `QCC_Variable_Value` varchar(255) NOT NULL,
  `QCH_Id` int NOT NULL,
  `QCCC_Id` int DEFAULT NULL,
  PRIMARY KEY (`QCC_Id`),
  KEY `QCH_Id` (`QCH_Id`),
  KEY `QCCC_Id` (`QCCC_Id`),
  CONSTRAINT `QChannelConfiguration_ibfk_1` FOREIGN KEY (`QCH_Id`) REFERENCES `QChannel` (`QCH_Id`),
  CONSTRAINT `QChannelConfiguration_ibfk_2` FOREIGN KEY (`QCCC_Id`) REFERENCES `QChannelConfigurationCode` (`QCCC_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QChannelConfigurationCode`
--

DROP TABLE IF EXISTS `QChannelConfigurationCode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QChannelConfigurationCode` (
  `QCCC_Id` int NOT NULL AUTO_INCREMENT,
  `QCCC_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`QCCC_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QCollection`
--

DROP TABLE IF EXISTS `QCollection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QCollection` (
  `QC_Id` bigint NOT NULL AUTO_INCREMENT,
  `QC_CollectionName` varchar(255) NOT NULL,
  `QC_CollectionUUID` varchar(255) NOT NULL,
  `TEM_Id` smallint NOT NULL,
  `OH_Id` bigint NOT NULL,
  PRIMARY KEY (`QC_Id`,`QC_CollectionName`,`QC_CollectionUUID`,`OH_Id`),
  UNIQUE KEY `QC_Id_UNIQUE` (`QC_Id`),
  UNIQUE KEY `Collection_Name_UNIQUE` (`QC_CollectionName`),
  UNIQUE KEY `Collection_UUID_UNIQUE` (`QC_CollectionUUID`),
  UNIQUE KEY `OH_Id_UNIQUE` (`OH_Id`),
  KEY `QC_Id_Index` (`QC_Id`),
  KEY `QC_CollectionName_Index` (`QC_CollectionName`),
  KEY `QC_CollectionUUID_Index` (`QC_CollectionUUID`),
  KEY `fk_QCollection_1_idx` (`TEM_Id`),
  CONSTRAINT `fk_QCollection_1` FOREIGN KEY (`TEM_Id`) REFERENCES `TextEmbeddingModel` (`TEM_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QDataObject`
--

DROP TABLE IF EXISTS `QDataObject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QDataObject` (
  `QDO_Id` bigint NOT NULL AUTO_INCREMENT,
  `UH_Id` bigint NOT NULL,
  `QDO_DataObjectUUID` varchar(255) NOT NULL,
  `QDO_DataObjectInputSCK` varchar(255) NOT NULL,
  `QDO_DataObjectFormat` varchar(255) DEFAULT NULL,
  `QDO_DataObjectName` varchar(255) DEFAULT NULL,
  `QDO_DataObjectInformation` text,
  `QDO_DataObjectPreviewSCK` varchar(255) DEFAULT NULL,
  `QDO_DataObjectRenderType` varchar(255) DEFAULT NULL,
  `QDO_HashedPath` varchar(255) DEFAULT NULL,
  `QDO_DocumentTitle` varchar(255) DEFAULT NULL,
  `QDO_Request_Timestamp` datetime DEFAULT NULL,
  `DT_Id` bigint NOT NULL,
  `QDO_FilePath` text,
  PRIMARY KEY (`QDO_Id`),
  UNIQUE KEY `QDO_Id_UNIQUE` (`QDO_Id`),
  UNIQUE KEY `QDO_DataObjectUUID_UNIQUE` (`QDO_DataObjectUUID`)
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QDataObjectPages`
--

DROP TABLE IF EXISTS `QDataObjectPages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QDataObjectPages` (
  `QDOP_Id` bigint NOT NULL AUTO_INCREMENT,
  `QC_Id` bigint NOT NULL,
  `QDO_Id` bigint NOT NULL,
  `QDOP_PageNo` bigint NOT NULL,
  `QDOP_PageUUID` varchar(255) NOT NULL,
  `QDOP_PageImageSCK` varchar(255) NOT NULL,
  PRIMARY KEY (`QDOP_Id`),
  UNIQUE KEY `QDP_Id_UNIQUE` (`QDOP_Id`),
  UNIQUE KEY `QDP_PageUUID_UNIQUE` (`QDOP_PageUUID`),
  KEY `QDOP_Id_Index` (`QDOP_Id`),
  KEY `QC_Id_Index` (`QC_Id`),
  KEY `QCDO_Id_Index` (`QDO_Id`),
  CONSTRAINT `fk_QDataObjectPages_1` FOREIGN KEY (`QDO_Id`) REFERENCES `QDataObject` (`QDO_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_QDataObjectPages_2` FOREIGN KEY (`QC_Id`) REFERENCES `QCollection` (`QC_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1626 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QDataObjectTask`
--

DROP TABLE IF EXISTS `QDataObjectTask`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QDataObjectTask` (
  `QDOT_Id` bigint NOT NULL AUTO_INCREMENT,
  `QDO_Id` bigint DEFAULT NULL,
  `QDOT_Child_Contextkey` varchar(255) NOT NULL,
  `QPS_Id` bigint DEFAULT NULL,
  `QDOT_RequestSend_Timestamp` datetime DEFAULT NULL,
  `QDOT_OutputRecived_Timestamp` datetime DEFAULT NULL,
  `FN_Id` bigint NOT NULL,
  PRIMARY KEY (`QDOT_Id`),
  UNIQUE KEY `QDOT_Child_Contextkey_UNIQUE` (`QDOT_Child_Contextkey`),
  KEY `fk_QDataObjectTask_1_idx` (`QDO_Id`),
  KEY `fk_QDataObjectTask_2_idx` (`QPS_Id`),
  CONSTRAINT `fk_QDataObjectTask_1` FOREIGN KEY (`QDO_Id`) REFERENCES `QDataObject` (`QDO_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_QDataObjectTask_2` FOREIGN KEY (`QPS_Id`) REFERENCES `QProcessingStatus` (`QPS_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QFolderStructure`
--

DROP TABLE IF EXISTS `QFolderStructure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QFolderStructure` (
  `QFS_Id` bigint NOT NULL AUTO_INCREMENT,
  `QFS_Parent_Id` bigint DEFAULT NULL,
  `QFS_Name` varchar(255) DEFAULT NULL,
  `QFS_Hashed_Path` varchar(255) DEFAULT NULL,
  `QFS_Path` varchar(255) DEFAULT NULL,
  `UH_Id` bigint NOT NULL DEFAULT '-1',
  `FT_Id` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`QFS_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QInterchange`
--

DROP TABLE IF EXISTS `QInterchange`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QInterchange` (
  `QI_Id` bigint NOT NULL AUTO_INCREMENT,
  `QI_QueryDateTime` datetime NOT NULL,
  `QI_UH_Id` varchar(255) NOT NULL,
  `QI_DataObject` text NOT NULL,
  `QI_Query` text NOT NULL,
  `QI_Response` longtext,
  `IQ_OrganizationId` varchar(255) NOT NULL,
  `QI_ResponseDateTime` datetime DEFAULT NULL,
  PRIMARY KEY (`QI_Id`),
  UNIQUE KEY `QI_Id` (`QI_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=77 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QProcessingStatus`
--

DROP TABLE IF EXISTS `QProcessingStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QProcessingStatus` (
  `QPS_Id` bigint NOT NULL,
  `QPS_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`QPS_Id`),
  UNIQUE KEY `QPS_Name` (`QPS_Name`),
  UNIQUE KEY `uq_qps_name` (`QPS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QVectorIndex`
--

DROP TABLE IF EXISTS `QVectorIndex`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QVectorIndex` (
  `QVI_Id` bigint NOT NULL AUTO_INCREMENT,
  `QVI_VectorUUID` varchar(255) NOT NULL,
  `QDOP_PageNo` bigint NOT NULL,
  `QDOP_PageImageSCK` varchar(255) NOT NULL,
  `QC_Id` bigint NOT NULL,
  `QDO_Id` bigint NOT NULL,
  `SM_Id` bigint NOT NULL,
  PRIMARY KEY (`QVI_Id`),
  UNIQUE KEY `QVI_Id_UNIQUE` (`QVI_Id`),
  UNIQUE KEY `QVI_VectorUUID_UNIQUE` (`QVI_VectorUUID`),
  KEY `QVI_Id_Index` (`QVI_Id`),
  KEY `QC_Id_Index` (`QC_Id`),
  KEY `QCDO_Id_Index` (`QDO_Id`),
  KEY `SM_Id_Index` (`SM_Id`),
  CONSTRAINT `fk_QVectorIndex_1` FOREIGN KEY (`QC_Id`) REFERENCES `QCollection` (`QC_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_QVectorIndex_2` FOREIGN KEY (`QDO_Id`) REFERENCES `QDataObject` (`QDO_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1923 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QueryficMetaInformation`
--

DROP TABLE IF EXISTS `QueryficMetaInformation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QueryficMetaInformation` (
  `QMI_Id` bigint NOT NULL AUTO_INCREMENT,
  `UH_Id` bigint NOT NULL,
  `QMIT_Id` bigint NOT NULL,
  `QMIT_EntityUUID` varchar(255) NOT NULL,
  `QMI_Data` longblob,
  `QMI_CreationTime` datetime NOT NULL,
  `QMI_UpdationTime` datetime DEFAULT NULL,
  PRIMARY KEY (`QMI_Id`),
  UNIQUE KEY `QMI_Id_UNIQUE` (`QMI_Id`),
  KEY `fk_QueryficMetaInformation_1_idx` (`QMIT_Id`),
  CONSTRAINT `fk_QueryficMetaInformation_1` FOREIGN KEY (`QMIT_Id`) REFERENCES `QueryficMetaInformationType` (`QMIT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `QueryficMetaInformationType`
--

DROP TABLE IF EXISTS `QueryficMetaInformationType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QueryficMetaInformationType` (
  `QMIT_Id` bigint NOT NULL AUTO_INCREMENT,
  `QMIT_ComponentName` varchar(255) NOT NULL,
  PRIMARY KEY (`QMIT_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TextEmbeddingModel`
--

DROP TABLE IF EXISTS `TextEmbeddingModel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TextEmbeddingModel` (
  `TEM_Id` smallint NOT NULL AUTO_INCREMENT,
  `TEM_Name` varchar(255) NOT NULL,
  `TEM_Code` varchar(255) NOT NULL,
  `TEM_Size` smallint NOT NULL,
  `LLMP_Id` smallint DEFAULT NULL,
  `TEM_Deployment_Id` varchar(255) DEFAULT NULL,
  `LLMH_Id` smallint DEFAULT NULL,
  PRIMARY KEY (`TEM_Id`),
  UNIQUE KEY `TEM_Id_UNIQUE` (`TEM_Id`),
  KEY `FK_TextEmbeddingModel_LLMP` (`LLMP_Id`),
  KEY `FK_TextEmbeddingModel_LLMH` (`LLMH_Id`),
  CONSTRAINT `FK_TextEmbeddingModel_LLMH` FOREIGN KEY (`LLMH_Id`) REFERENCES `LLMHelper` (`LLMH_Id`),
  CONSTRAINT `FK_TextEmbeddingModel_LLMP` FOREIGN KEY (`LLMP_Id`) REFERENCES `LLMProvider` (`LLMP_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `UserApp`
--

DROP TABLE IF EXISTS `UserApp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserApp` (
  `UA_Id` bigint NOT NULL AUTO_INCREMENT,
  `UH_Id` bigint unsigned NOT NULL,
  `A_Id` bigint NOT NULL,
  `Created_At` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`UA_Id`),
  UNIQUE KEY `uq_user_app` (`UH_Id`,`A_Id`),
  KEY `fk_userapp_app` (`A_Id`),
  CONSTRAINT `fk_userapp_app` FOREIGN KEY (`A_Id`) REFERENCES `App` (`A_Id`) ON DELETE CASCADE,
  CONSTRAINT `fk_userapp_user` FOREIGN KEY (`UH_Id`) REFERENCES `AuthServer`.`User` (`UH_Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping events for database 'Queryfic'
--

--
-- Dumping routines for database 'Queryfic'
--
/*!50003 DROP PROCEDURE IF EXISTS `ClearAllTransactions` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `ClearAllTransactions`()
BEGIN

SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE QCollection;
TRUNCATE QCollectionDataObject;
TRUNCATE QDataObjectPages;
TRUNCATE QVectorIndex;
TRUNCATE QInterchange;

SET FOREIGN_KEY_CHECKS = 1;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CreateOrganizationContentLlmMapping` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `CreateOrganizationContentLlmMapping`(
    IN authserver_schema_name VARCHAR(255),
    IN content_schema_name VARCHAR(255),
    IN queryfic_schema_name VARCHAR(255),
    IN organization_name VARCHAR(255),
    IN content_type_name VARCHAR(255),
    IN llm_friendly_name VARCHAR(45),
    OUT result_message VARCHAR(255)
)
BEGIN
    -- Declare user-defined variables
    SET @organization_name = organization_name;
    SET @content_type_name = content_type_name;
    SET @llm_friendly_name = llm_friendly_name;
    
    SET @organization_id = NULL;
    SET @content_id = NULL;
    SET @large_language_model_id = NULL;

    -- Dynamically build the query strings
    SET @org_query = CONCAT('SELECT OH_Id INTO @organization_id FROM `', authserver_schema_name, '`.`Organization` WHERE OH_Name = ?');
    SET @content_query = CONCAT('SELECT CT_Id INTO @content_id FROM `', content_schema_name, '`.`ContentType` WHERE CT_Name = ?');
    SET @llm_query = CONCAT('SELECT LLM_Id INTO @large_language_model_id FROM `', queryfic_schema_name, '`.`LargeLanguageModel` WHERE LLM_Friendly_Name = ?');
    SET @insert_query = CONCAT('INSERT INTO `', queryfic_schema_name, '`.`OrganizationContentLlmMapping` (`OH_Id`, `CT_Id`, `LLM_Id`) VALUES (@organization_id, @content_id, @large_language_model_id)');
    
    -- Prepare and execute the organization query
    PREPARE stmt_org FROM @org_query;
    EXECUTE stmt_org USING @organization_name;
    DEALLOCATE PREPARE stmt_org;
    
    IF @organization_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Organization not found';
    END IF;
    
    -- Prepare and execute the content query
    PREPARE stmt_content FROM @content_query;
    EXECUTE stmt_content USING @content_type_name;
    DEALLOCATE PREPARE stmt_content;
    
    IF @content_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Content type not found';
    END IF;
    
    -- Prepare and execute the LLM query
    PREPARE stmt_llm FROM @llm_query;
    EXECUTE stmt_llm USING @llm_friendly_name;
    DEALLOCATE PREPARE stmt_llm;
    
    IF @large_language_model_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Large Language Model not found';
    END IF;
    
    -- Execute the insert statement
    PREPARE stmt_insert FROM @insert_query;
    EXECUTE stmt_insert;
    DEALLOCATE PREPARE stmt_insert;
    
    -- Return success message
    SET result_message = 'Mapping successfully inserted';
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `DeleteDataObjectFromQDataObject` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `DeleteDataObjectFromQDataObject`(IN p_CK VARCHAR(255))
BEGIN
DECLARE v_qdo_id BIGINT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during data object data delete from QDataObject' AS "RESULT";
        RESIGNAL;
    END;
    START TRANSACTION;
    -- Step 6: Queryfic Database

    SELECT QDO_Id INTO v_qdo_id
    FROM QDataObject 
    WHERE QDO_DataObjectUUID = p_CK;
    DELETE FROM QDataObject WHERE QDO_DataObjectUUID = p_CK;
    COMMIT;
    SELECT "Delete data object successful from QDataObject" AS "RESULT";
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `DeleteQueryficData` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `DeleteQueryficData`(
    IN p_CK VARCHAR(255)
)
BEGIN
    DECLARE v_qcdo_id BIGINT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during Queryfic data delete' AS "RESULT";
        RESIGNAL;
    END;
    START TRANSACTION;
    -- Step 6: Queryfic Database
    -- QDataObjectPages Deletion

    SELECT QCDO_Id INTO v_qcdo_id
    FROM QCollectionDataObject 
    WHERE QCDO_DataObjectUUID = p_CK;
    DELETE FROM QDataObjectPages WHERE QCDO_Id = v_qcdo_id;
    DELETE FROM QCollectionDataObject WHERE QCDO_DataObjectUUID = p_CK;
    DELETE FROM QVectorIndex WHERE QCDO_Id = v_qcdo_id;
    COMMIT;
    SELECT "Delete Queryfic data successful" AS "RESULT";
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `FetchRecordsByColumn` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `FetchRecordsByColumn`(IN in_table_name VARCHAR(255), IN in_column_name VARCHAR(255), IN in_column_value VARCHAR(255), IN in_fetch_all BOOLEAN)
BEGIN
    DECLARE sql_query VARCHAR(1000);

    IF in_fetch_all THEN
        SET @sql_query = CONCAT('SELECT * FROM ', in_table_name, ' WHERE ', in_column_name, ' = "', in_column_value, '"');
    ELSE
        SET @sql_query = CONCAT('SELECT * FROM ', in_table_name, ' WHERE ', in_column_name, ' = "', in_column_value, '"','LIMIT 1');
    END IF;

    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetAllDocumentsByOrganizationUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllDocumentsByOrganizationUser`(
    IN input_uh_id BIGINT
  )
BEGIN
DECLARE org_id BIGINT;

-- Step 1: Get the OH_ID for the given UH_ID
SELECT OH_Id INTO org_id
FROM AuthServer.User
WHERE UH_Id = input_uh_id;

-- Step 2 & 3: Get all UH_IDs belonging to that OH_ID 
-- and retrieve all documents with "Completed" processing status
SELECT
	qdo.*
FROM Queryfic.QDataObject qdo
INNER JOIN AuthServer.User u ON qdo.UH_Id = u.UH_Id
INNER JOIN Queryfic.QDataObjectTask qdot ON qdo.QDO_Id = qdot.QDO_Id
INNER JOIN Queryfic.QProcessingStatus qps ON qdot.QPS_Id = qps.QPS_Id
WHERE u.OH_Id = org_id
  AND qps.QPS_Name = 'Completed';

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetAllFoldersIdsInsideProvidedFolder` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllFoldersIdsInsideProvidedFolder`(IN parent_hashed_path VARCHAR(255))
BEGIN
    WITH RECURSIVE ChildFolderList AS (
        SELECT ParentFolderSturcture.QFS_Id, ParentFolderSturcture.QFS_Parent_Id, ParentFolderSturcture.QFS_Hashed_Path
        FROM Queryfic.QFolderStructure ParentFolderSturcture
        WHERE ParentFolderSturcture.QFS_Hashed_Path = parent_hashed_path
        UNION ALL
        SELECT ChildFolderSturcture.QFS_Id, ChildFolderSturcture.QFS_Parent_Id, ChildFolderSturcture.QFS_Hashed_Path
        FROM Queryfic.QFolderStructure ChildFolderSturcture
        INNER JOIN ChildFolderList ChildFolder ON ChildFolder.QFS_Id = ChildFolderSturcture.QFS_Parent_Id
    )
    SELECT QFS_Hashed_Path FROM ChildFolderList;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetAllFunctionsWithAppMapping` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAllFunctionsWithAppMapping`(
    IN p_app_id INT
)
BEGIN
    SET @sql_query = CONCAT(
        'SELECT 
            f.FN_Id,
            f.FN_Name,
            CASE 
                WHEN af.FN_Id IS NOT NULL THEN 1
                ELSE 0
            END AS is_linked
         FROM AuthServer.Functions f
         LEFT JOIN Queryfic.AppFunctions af
            ON f.FN_Id = af.FN_Id
            AND af.A_Id = ', p_app_id,
        ' ORDER BY f.FN_Name'
    );

    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetAppsForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetAppsForUser`(
    IN p_username VARCHAR(255)
)
BEGIN

    SELECT 
        A.A_Id,
        A.A_Name,
        A.A_Description,
        A.A_Icon,
        A.A_Metadata,
        A.A_Code,
        AT.AT_Name AS App_Type,

        -- Aggregate all function names per app
        GROUP_CONCAT(DISTINCT F.FN_Name ORDER BY F.FN_Name SEPARATOR ', ') AS Functions

    FROM Queryfic.App A

    INNER JOIN Queryfic.AppFunctions AF
        ON A.A_Id = AF.A_Id

    INNER JOIN AuthServer.Functions F
        ON AF.FN_Id = F.FN_Id

    INNER JOIN Queryfic.AppType AT
        ON A.A_Type = AT.AT_Id

    INNER JOIN AuthServer.RoleFunctions RF
        ON AF.FN_Id = RF.F_Id

    INNER JOIN AuthServer.UserRole UR
        ON RF.RH_Id = UR.RH_Id

    INNER JOIN AuthServer.User U
        ON UR.UH_Id = U.UH_Id

    INNER JOIN Queryfic.UserApp UA
        ON UA.A_Id = A.A_Id AND UA.UH_Id = U.UH_Id

    WHERE U.UH_LoginName = p_username

    GROUP BY 
        A.A_Id,
        A.A_Name,
        A.A_Description,
        A.A_Icon,
        A.A_Metadata,
        A.A_Code,
        AT.AT_Name;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetClientDetailsByClientName` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetClientDetailsByClientName`(
    IN p_client_list TEXT
)
BEGIN

    SELECT DISTINCT
        mdct.MDCT_Name AS ClientName,
        mdct.MDCT_Nature_Of_Assignment,
        mdct.MDCT_Client_Problem_Statement,
        mdct.MDCT_Description,
        mdct.MDCT_Type_Of_Business_Function

    FROM MetadataClientType mdct

    WHERE FIND_IN_SET(
        TRIM(mdct.MDCT_Name) COLLATE utf8mb4_0900_ai_ci,
        REPLACE(p_client_list, ', ', ',') COLLATE utf8mb4_0900_ai_ci
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetClientValueFromUuid` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetClientValueFromUuid`(
    IN p_uuid TEXT
)
BEGIN

    SELECT 
        QDO.QDO_DataObjectUUID,
        OMS.OMS_Value
    FROM QDataObject QDO
    JOIN ObjectMetaDataStore OMS
        ON QDO.QDO_Id = OMS.QDO_Id
    WHERE FIND_IN_SET(QDO.QDO_DataObjectUUID, p_uuid)
    AND OMS.MDM_Id = 1;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetDataObjectListForSearchCriteriaPaginationDocumentName` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetDataObjectListForSearchCriteriaPaginationDocumentName`(IN p_concept_predicate_pairs_json VARCHAR(1024), IN p_pstr_oh_name VARCHAR(255), IN PageNo INT, IN Entries INT, IN SortBy VARCHAR(255), IN search_term VARCHAR(255))
BEGIN
    DECLARE organization_id INT;
    DECLARE concept_value VARCHAR(255);
    DECLARE predicate_id INT;
    DECLARE criteria VARCHAR(255);
    DECLARE json_index INT;
    DECLARE min_value VARCHAR(255);
    DECLARE max_value VARCHAR(255);
    DECLARE temp_table_count INT;

    DECLARE out_users VARCHAR(255);
    DECLARE offset_val INT DEFAULT 0;

    SELECT OH_Id INTO organization_id
    FROM `AuthServer`.`Organization`
    WHERE OH_Name = p_pstr_oh_name;

    IF JSON_LENGTH(p_concept_predicate_pairs_json) = 0 THEN
        
        SELECT GROUP_CONCAT(UH_Id) INTO out_users
        FROM `AuthServer`.`User`
        WHERE OH_Id = organization_id;
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('SELECT * FROM Queryfic.QDataObject WHERE UH_Id IN (', out_users, ')');
        ELSE
            SET @sql_query = CONCAT('SELECT * FROM Queryfic.QDataObject WHERE UH_Id IN (', out_users, ') AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;
    ELSE
        DROP TEMPORARY TABLE IF EXISTS temp_result1;

		CREATE TEMPORARY TABLE temp_result1 (
			FS_Subject INT PRIMARY KEY,
			`Count` INT
		);

        SET json_index = 0;
        WHILE json_index < JSON_LENGTH(p_concept_predicate_pairs_json) DO
            SET criteria = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].criteria')));

            CASE 
                WHEN criteria = 'isEqualTo' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE CM.CM_ConceptName = concept_value 
                            AND FS.PM_Id = predicate_id;

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isLike' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE (LOWER(CM.CM_ConceptName) LIKE CONCAT('%', LOWER(concept_value), '%') AND FS.PM_Id = predicate_id);

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isBetween' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));
						SET min_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].min_value')));
						SET max_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].max_value')));
                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        IF max_value = -1 THEN
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
							WHERE (min_value < CM.CM_ConceptName) AND FS.PM_Id = predicate_id;
						ELSE
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                            WHERE (CM.CM_ConceptName BETWEEN min_value AND max_value) AND FS.PM_Id = predicate_id;
						END IF;
							
                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
            END CASE;
            
            SET json_index = json_index + 1;
        END WHILE;
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('
                SELECT QDO.*
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                JOIN `AuthServer`.`User` U ON QDO.UH_Id = U.UH_Id
                WHERE U.OH_Id = ', organization_id
            );
        ELSE
            SET @sql_query = CONCAT('
                SELECT QDO.*
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                JOIN `AuthServer`.`User` U ON QDO.UH_Id = U.UH_Id
                WHERE U.OH_Id = ', organization_id, ' AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;
    END IF;
     -- Add sorting logic
    IF SortBy = 'Desc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp DESC');
    ELSEIF SortBy = 'Asc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp ASC');
    END IF;

    -- Check if PageNo and Entries are both -1
    IF PageNo = -1 AND Entries = -1 THEN
        -- Return all entries without pagination
        SET offset_val = 0;
        SET @sql_query = CONCAT(@sql_query, ';');
    ELSE
        -- Calculate offset based on pageNo and entries
        SET offset_val = (PageNo - 1) * Entries;
        
        -- Add pagination logic
        SET @sql_query = CONCAT(@sql_query, ' LIMIT ', offset_val, ',', Entries);
    END IF;

    -- Prepare and execute the query
    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetDataObjectListForUserBasedOnSearchCriteriaPagination` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetDataObjectListForUserBasedOnSearchCriteriaPagination`(IN p_concept_predicate_pairs_json VARCHAR(1024), IN p_pstr_oh_name VARCHAR(255), IN PageNo INT, IN Entries INT, IN SortBy VARCHAR(255), IN search_term VARCHAR(255), IN user_id INT)
BEGIN
    DECLARE organization_id INT;
    DECLARE concept_value VARCHAR(255);
    DECLARE predicate_id INT;
    DECLARE criteria VARCHAR(255);
    DECLARE json_index INT;
    DECLARE min_value VARCHAR(255);
    DECLARE max_value VARCHAR(255);
    DECLARE temp_table_count INT;

    DECLARE out_users VARCHAR(255);
    DECLARE offset_val INT DEFAULT 0;

    SELECT OH_Id INTO organization_id
    FROM `AuthServer`.`Organization`
    WHERE OH_Name = p_pstr_oh_name;

    IF JSON_LENGTH(p_concept_predicate_pairs_json) = 0 THEN
        
        SELECT GROUP_CONCAT(UH_Id) INTO out_users
        FROM `AuthServer`.`User`
        WHERE OH_Id = organization_id;
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('SELECT * FROM Queryfic.QDataObject WHERE UH_Id = ', user_id);
        ELSE
            SET @sql_query = CONCAT('SELECT * FROM Queryfic.QDataObject WHERE UH_Id = ', user_id, ' AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;
    ELSE
        DROP TEMPORARY TABLE IF EXISTS temp_result1;

		CREATE TEMPORARY TABLE temp_result1 (
			FS_Subject INT PRIMARY KEY,
			`Count` INT
		);

        SET json_index = 0;
        WHILE json_index < JSON_LENGTH(p_concept_predicate_pairs_json) DO
            SET criteria = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].criteria')));

            CASE 
                WHEN criteria = 'isEqualTo' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE CM.CM_ConceptName = concept_value 
                            AND FS.PM_Id = predicate_id;

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isLike' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE (LOWER(CM.CM_ConceptName) LIKE CONCAT('%', LOWER(concept_value), '%') AND FS.PM_Id = predicate_id);

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isBetween' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));
						SET min_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].min_value')));
						SET max_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].max_value')));
                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        IF max_value = -1 THEN
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
							WHERE (min_value < CM.CM_ConceptName) AND FS.PM_Id = predicate_id;
						ELSE
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                            WHERE (CM.CM_ConceptName BETWEEN min_value AND max_value) AND FS.PM_Id = predicate_id;
						END IF;
							
                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
            END CASE;
            
            SET json_index = json_index + 1;
        END WHILE;
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('
                SELECT QDO.*
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                WHERE QDO.UH_Id = ', user_id
            );
        ELSE
            SET @sql_query = CONCAT('
                SELECT QDO.*
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                WHERE QDO.UH_Id = ', user_id, ' AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;
    END IF;
     -- Add sorting logic
    IF SortBy = 'Desc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp DESC');
    ELSEIF SortBy = 'Asc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp ASC');
    END IF;

    -- Check if PageNo and Entries are both -1
    IF PageNo = -1 AND Entries = -1 THEN
        -- Return all entries without pagination
        SET offset_val = 0;
        SET @sql_query = CONCAT(@sql_query, ';');
    ELSE
        -- Calculate offset based on pageNo and entries
        SET offset_val = (PageNo - 1) * Entries;
        
        -- Add pagination logic
        SET @sql_query = CONCAT(@sql_query, ' LIMIT ', offset_val, ',', Entries);
    END IF;

    -- Prepare and execute the query
    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetDocumentDetailsUsingObjectMetaData` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetDocumentDetailsUsingObjectMetaData`(
IN p_MDM_Name VARCHAR(255),
IN p_OMS_Value VARCHAR(255)
)
BEGIN
  DECLARE v_MDM_Id INT;

  -- Get MDM_Id from MetaDataMaster using MDM_Name
  SELECT MDM_Id INTO v_MDM_Id
  FROM Queryfic.MetaDataMaster
  WHERE MDM_Name = p_MDM_Name;

  -- Check if MDM_Id was found
  IF v_MDM_Id IS NULL THEN
	  -- Return empty result if metadata name not found
	  SELECT 'Metadata name not found' AS Error;
  ELSE
	  -- Get all QDataObject entries based on MDM_Id and OMS_Value
	  SELECT
		  qdo.*
	  FROM
		  Queryfic.QDataObject qdo
	  INNER JOIN
		  Queryfic.ObjectMetaDataStore omds ON qdo.QDO_Id = omds.QDO_Id
	  WHERE
		  omds.MDM_Id = v_MDM_Id
		  AND omds.OMS_Value = p_OMS_Value;
  END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetDocumentUUID_FromSMIdList` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetDocumentUUID_FromSMIdList`(
    IN p_sm_id_list_json JSON
)
BEGIN
    SELECT DISTINCT QDO.QDO_DataObjectUUID
    FROM JSON_TABLE(
            p_sm_id_list_json,
            '$[*]' COLUMNS (
                SM_ID BIGINT PATH '$'
            )
         ) AS J
    INNER JOIN Knowledge.SegmentMaster AS SM
        ON SM.SM_ID = J.SM_ID
    INNER JOIN Queryfic.QVectorIndex AS QVI
        ON SM.SM_ID = QVI.SM_Id
    INNER JOIN Queryfic.QDataObject AS QDO
        ON QVI.QDO_Id = QDO.QDO_Id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetFoldersAndDataObjectListUsingFolderId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetFoldersAndDataObjectListUsingFolderId`(
  IN root_folder_id VARCHAR(255),
  IN organization_name VARCHAR(255),
  IN auth_server_schema VARCHAR(255),
  IN queryfic_schema VARCHAR(255),
  IN knowledge_schema VARCHAR(255),
  IN task_adapter_schema VARCHAR(255),
  IN adapter_schema VARCHAR(255),
  IN folder_type_project BOOLEAN
)
BEGIN
  DECLARE user_list VARCHAR(255);
  
  -- Create a temporary table with manually defined columns
  SET @create_temp_table = 'CREATE TEMPORARY TABLE IF NOT EXISTS TempFoldersAndDataObject (
    data_type VARCHAR(255),
    folder_id VARCHAR(255) DEFAULT NULL,
    folder_name VARCHAR(255) DEFAULT NULL,
    folder_type VARCHAR(255) DEFAULT NULL,
    child_folder_or_document_present BOOLEAN DEFAULT FALSE,
    child_folder_present BOOLEAN DEFAULT FALSE,
    node_name VARCHAR(255) DEFAULT NULL,
    DataObjectUUID VARCHAR(255) DEFAULT NULL,
    QDO_DataObjectInputSCK VARCHAR(255) DEFAULT NULL,
    DataObjectInformation VARCHAR(255) DEFAULT NULL,
    DocumentTitle VARCHAR(255) DEFAULT NULL,
    RequestTimestamp VARCHAR(255) DEFAULT NULL,
    FolderStructure VARCHAR(255) DEFAULT NULL,
    DocumentType VARCHAR(255) DEFAULT NULL,
    CompletedTasksUseCaseCode VARCHAR(255) NULL,
    DocumentStatus VARCHAR(255) DEFAULT NULL
  );';
  PREPARE stmt FROM @create_temp_table;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;

  -- Clear the temporary table if it already exists
  TRUNCATE TABLE TempFoldersAndDataObject;

  -- Get all user IDs for the provided organization
  SET @user_query = CONCAT(
      'SELECT GROUP_CONCAT(UH_Id SEPARATOR \',\') INTO @user_list FROM ', 
      auth_server_schema, '.User JOIN ', 
      auth_server_schema, '.Organization ON User.OH_Id = Organization.OH_Id WHERE Organization.OH_Name = ?');

  PREPARE stmt FROM @user_query;
  SET @org_name = organization_name;
  EXECUTE stmt USING @org_name;
  DEALLOCATE PREPARE stmt;

  -- Fetch the result into user_list variable
  SELECT @user_list INTO user_list;

  -- If user_list is not empty, proceed with folder and document queries
  IF user_list IS NOT NULL THEN
    -- If root_folder_id is '-1', fetch the top-level folders for all users in the organization
    IF root_folder_id = '-1' THEN
	  IF folder_type_project = true THEN
        SET @folder_query = CONCAT('INSERT INTO TempFoldersAndDataObject (data_type, folder_id, folder_name, folder_type, child_folder_or_document_present, child_folder_present)
                                    SELECT 
                                      ''Folder'', 
                                      Parent.QFS_Hashed_Path, 
                                      Parent.QFS_Name, 
                                      FolderType.FT_Name,
                                      CASE 
                                        WHEN Child.QFS_Parent_Id IS NOT NULL OR DataObject.QDO_HashedPath IS NOT NULL THEN TRUE 
                                        ELSE FALSE 
                                      END AS child_folder_or_document_present,
                                      CASE 
                                        WHEN Child.QFS_Parent_Id IS NOT NULL THEN TRUE 
                                        ELSE FALSE 
                                      END AS child_folder_present
                                    FROM ', queryfic_schema, '.QFolderStructure AS Parent
                                    LEFT JOIN ', queryfic_schema, '.QFolderStructure AS Child ON Child.QFS_Parent_Id = Parent.QFS_Id
                                    LEFT JOIN ', queryfic_schema, '.QDataObject AS DataObject ON DataObject.QDO_HashedPath = Parent.QFS_Hashed_Path
                                    LEFT JOIN ', knowledge_schema, '.FolderType AS FolderType ON Parent.FT_Id = FolderType.FT_Id
                                    WHERE Parent.QFS_Parent_Id = ''-1'' AND FIND_IN_SET(Parent.UH_Id, ?) AND FolderType.FT_Name = ''Project'' 
                                    GROUP BY Parent.QFS_Hashed_Path, Parent.QFS_Name, Child.QFS_Parent_Id, FolderType.FT_Name');

        PREPARE stmt FROM @folder_query;
        EXECUTE stmt USING @user_list;
        DEALLOCATE PREPARE stmt;
      ELSE
        SET @folder_query = CONCAT('INSERT INTO TempFoldersAndDataObject (data_type, folder_id, folder_name, folder_type, child_folder_or_document_present, child_folder_present)
                                    SELECT 
                                      ''Folder'', 
                                      Parent.QFS_Hashed_Path, 
                                      Parent.QFS_Name, 
                                      FolderType.FT_Name,
                                      CASE 
                                        WHEN Child.QFS_Parent_Id IS NOT NULL OR DataObject.QDO_HashedPath IS NOT NULL THEN TRUE 
                                        ELSE FALSE 
                                      END AS child_folder_or_document_present,
                                      CASE 
                                        WHEN Child.QFS_Parent_Id IS NOT NULL THEN TRUE 
                                        ELSE FALSE 
                                      END AS child_folder_present
                                    FROM ', queryfic_schema, '.QFolderStructure AS Parent
                                    LEFT JOIN ', queryfic_schema, '.QFolderStructure AS Child ON Child.QFS_Parent_Id = Parent.QFS_Id
                                    LEFT JOIN ', queryfic_schema, '.QDataObject AS DataObject ON DataObject.QDO_HashedPath = Parent.QFS_Hashed_Path
                                    LEFT JOIN ', knowledge_schema, '.FolderType AS FolderType ON Parent.FT_Id = FolderType.FT_Id
                                    WHERE Parent.QFS_Parent_Id = ''-1'' AND FIND_IN_SET(Parent.UH_Id, ?) AND FolderType.FT_Name != ''Project'' 
                                    GROUP BY Parent.QFS_Hashed_Path, Parent.QFS_Name, Child.QFS_Parent_Id, FolderType.FT_Name');

        PREPARE stmt FROM @folder_query;
        EXECUTE stmt USING @user_list;
        DEALLOCATE PREPARE stmt;
      END IF;
    ELSE
      SET @folder_query = CONCAT('INSERT INTO TempFoldersAndDataObject (data_type, folder_id, folder_name, folder_type, child_folder_or_document_present, child_folder_present)
                                  SELECT 
                                  ''Folder'', 
                                  Parent.QFS_Hashed_Path, 
                                  Parent.QFS_Name, 
                                  FolderType.FT_Name, 
                                  CASE 
                                    WHEN Child2.QFS_Parent_Id IS NOT NULL OR DataObject.QDO_HashedPath IS NOT NULL THEN TRUE 
                                    ELSE FALSE 
                                  END AS child_folder_or_document_present,
                                  CASE 
                                    WHEN Child2.QFS_Parent_Id IS NOT NULL THEN TRUE 
                                    ELSE FALSE 
                                  END AS child_folder_present
                                  FROM ', queryfic_schema, '.QFolderStructure AS Parent
                                  LEFT JOIN ', queryfic_schema, '.QFolderStructure AS Child2 ON Child2.QFS_Parent_Id = Parent.QFS_Id
                                  LEFT JOIN ', queryfic_schema, '.QDataObject AS DataObject ON DataObject.QDO_HashedPath = Parent.QFS_Hashed_Path
                                  LEFT JOIN ', knowledge_schema, '.FolderType AS FolderType ON Parent.FT_Id = FolderType.FT_Id
                                  WHERE Parent.QFS_Parent_Id = (
                                  SELECT Child1.QFS_Id FROM ', queryfic_schema, '.QFolderStructure AS Child1
                                  WHERE Child1.QFS_Hashed_Path = ? LIMIT 1) 
                                  AND FIND_IN_SET(Parent.UH_Id, ?)
                                  GROUP BY Parent.QFS_Hashed_Path, Parent.QFS_Name, Child2.QFS_Parent_Id, FolderType.FT_Name');

      PREPARE stmt FROM @folder_query;
      SET @root_folder_id = root_folder_id;
      EXECUTE stmt USING @root_folder_id, @user_list;
      DEALLOCATE PREPARE stmt;
    END IF;

    -- Get data object for all users in the organization
    SET @data_object_query = CONCAT('INSERT INTO TempFoldersAndDataObject (
      data_type, 
      node_name, 
      DataObjectUUID, 
      QDO_DataObjectInputSCK, 
      DataObjectInformation, 
      DocumentTitle, 
      RequestTimestamp, 
      FolderStructure, 
      DocumentType, 
      CompletedTasksUseCaseCode,
      DocumentStatus)
      SELECT 
      ''Data object'',
      DataObject.QDO_DataObjectName, 
      DataObject.QDO_DataObjectUUID, 
      DataObject.QDO_DataObjectInputSCK, 
      DataObject.QDO_DataObjectInformation, 
      DataObject.QDO_DocumentTitle, 
      DataObject.QDO_Request_Timestamp,
      FolderStructure.QFS_Name, 
      DocType.DT_Name,
      GROUP_CONCAT(DISTINCT CASE WHEN StatusCode.ARSC_Name = ''Output_Received_On_Adapter'' THEN Task.T_Usecase_Code ELSE NULL END SEPARATOR \',\'),
      CASE 
          WHEN COUNT(DISTINCT DataObjectTask.QPS_Id) = 1 
          THEN (SELECT ProcessingStatus.QPS_Name FROM ', queryfic_schema, '.QProcessingStatus AS ProcessingStatus WHERE ProcessingStatus.QPS_Id = MAX(DataObjectTask.QPS_Id))
          ELSE (SELECT QPS_Name FROM ', queryfic_schema, '.QProcessingStatus WHERE QPS_Name = ''Processing'')
      END AS DocumentStatus
      FROM ', queryfic_schema, '.QDataObject AS DataObject
      JOIN ', queryfic_schema, '.QFolderStructure AS FolderStructure ON DataObject.QDO_HashedPath = FolderStructure.QFS_Hashed_Path
      JOIN ', knowledge_schema, '.DocumentType AS DocType ON DataObject.DT_Id = DocType.DT_Id
      LEFT JOIN ', queryfic_schema, '.QDataObjectTask AS DataObjectTask ON DataObject.QDO_Id = DataObjectTask.QDO_Id
      LEFT JOIN ', task_adapter_schema, '.Task AS Task ON DataObjectTask.QDOT_Child_Contextkey = Task.T_Root_Tr_Context_Key
      LEFT JOIN ', adapter_schema, '.AdapterRequestStatusCode AS StatusCode ON Task.ARSC_Id = StatusCode.ARSC_Id
      WHERE DataObject.QDO_HashedPath = ? AND FIND_IN_SET(DataObject.UH_Id, ?)
      GROUP BY 
        DataObject.QDO_DataObjectName, 
        DataObject.QDO_DataObjectUUID, 
        DataObject.QDO_DataObjectInputSCK, 
        DataObject.QDO_DataObjectInformation, 
        DataObject.QDO_DocumentTitle, 
        DataObject.QDO_Request_Timestamp, 
        FolderStructure.QFS_Name, 
        DocType.DT_Name,
        DataObjectTask.QDO_Id
	  ORDER BY DataObject.QDO_Request_Timestamp DESC');

    PREPARE stmt FROM @data_object_query;
    SET @root_folder_id = root_folder_id;
    EXECUTE stmt USING @root_folder_id, @user_list;
    DEALLOCATE PREPARE stmt;
  ELSE
    TRUNCATE TABLE TempFoldersAndDataObject;
  END IF;

  SELECT * FROM TempFoldersAndDataObject;
  DROP TEMPORARY TABLE IF EXISTS TempFoldersAndDataObject;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetFoldersAndDataObjectListUsingFolderIdForUser` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetFoldersAndDataObjectListUsingFolderIdForUser`(
  IN root_folder_id VARCHAR(255),
  IN organization_name VARCHAR(255),
  IN auth_server_schema VARCHAR(255),
  IN queryfic_schema VARCHAR(255),
  IN knowledge_schema VARCHAR(255),
  IN task_adapter_schema VARCHAR(255),
  IN adapter_schema VARCHAR(255),
  IN user_id INT,
  IN folder_type_project BOOLEAN
)
BEGIN
  DECLARE user_list VARCHAR(255);

  -- Create a temporary table with manually defined columns
  SET @create_temp_table = 'CREATE TEMPORARY TABLE IF NOT EXISTS TempFoldersAndDataObject (
    data_type VARCHAR(255),
    folder_id VARCHAR(255) DEFAULT NULL,
    folder_name VARCHAR(255) DEFAULT NULL,
    folder_type VARCHAR(255) DEFAULT NULL,
    child_folder_or_document_present BOOLEAN DEFAULT FALSE,
    child_folder_present BOOLEAN DEFAULT FALSE,
    node_name VARCHAR(255) DEFAULT NULL,
    DataObjectUUID VARCHAR(255) DEFAULT NULL,
    QDO_DataObjectInputSCK VARCHAR(255) DEFAULT NULL,
    DataObjectInformation VARCHAR(255) DEFAULT NULL,
    DocumentTitle VARCHAR(255) DEFAULT NULL,
    RequestTimestamp VARCHAR(255) DEFAULT NULL,
    FolderStructure VARCHAR(255) DEFAULT NULL,
    DocumentType VARCHAR(255) DEFAULT NULL,
    CompletedTasksUseCaseCode VARCHAR(255) NULL,
    DocumentStatus VARCHAR(255) DEFAULT NULL
  );';
  PREPARE stmt FROM @create_temp_table;
  EXECUTE stmt;
  DEALLOCATE PREPARE stmt;

  -- Clear the temporary table if it already exists
  TRUNCATE TABLE TempFoldersAndDataObject;

  -- Get all user IDs for the provided organization
  SET @user_query = CONCAT(
      'SELECT GROUP_CONCAT(UH_Id SEPARATOR \',\') INTO @user_list FROM ', 
      auth_server_schema, '.User JOIN ', 
      auth_server_schema, '.Organization ON User.OH_Id = Organization.OH_Id WHERE Organization.OH_Name = ?');

  PREPARE stmt FROM @user_query;
  SET @org_name = organization_name;
  EXECUTE stmt USING @org_name;
  DEALLOCATE PREPARE stmt;

  -- Fetch the result into user_list variable
  SELECT @user_list INTO user_list;

  -- If user_list is not empty, proceed with folder and document queries
  IF user_list IS NOT NULL THEN
    -- If root_folder_id is '-1', fetch the top-level folders for all users in the organization
    IF root_folder_id = '-1' THEN
      IF folder_type_project = true THEN
        SET @folder_query = CONCAT('INSERT INTO TempFoldersAndDataObject (data_type, folder_id, folder_name, folder_type, child_folder_or_document_present, child_folder_present)
                                  SELECT 
                                    ''Folder'', 
                                    Parent.QFS_Hashed_Path, 
                                    Parent.QFS_Name, 
                                    FolderType.FT_Name,
                                    CASE 
                                      WHEN Child.QFS_Parent_Id IS NOT NULL OR DataObject.QDO_HashedPath IS NOT NULL THEN TRUE 
                                      ELSE FALSE 
                                    END AS child_folder_or_document_present,
                                    CASE 
                                      WHEN Child.QFS_Parent_Id IS NOT NULL THEN TRUE 
                                      ELSE FALSE 
                                    END AS child_folder_present
                                  FROM ', queryfic_schema, '.QFolderStructure AS Parent
                                  LEFT JOIN ', queryfic_schema, '.QFolderStructure AS Child ON Child.QFS_Parent_Id = Parent.QFS_Id
                                  LEFT JOIN ', queryfic_schema, '.QDataObject AS DataObject ON DataObject.QDO_HashedPath = Parent.QFS_Hashed_Path
                                  LEFT JOIN ', knowledge_schema, '.FolderType AS FolderType ON Parent.FT_Id = FolderType.FT_Id
                                  WHERE Parent.QFS_Parent_Id = ''-1'' AND Parent.UH_Id=', user_id, ' AND FolderType.FT_Name=''Project'' 
                                  GROUP BY Parent.QFS_Hashed_Path, Parent.QFS_Name, Child.QFS_Parent_Id, FolderType.FT_Name');

        PREPARE stmt FROM @folder_query;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
      ELSE
        SET @folder_query = CONCAT('INSERT INTO TempFoldersAndDataObject (data_type, folder_id, folder_name, folder_type, child_folder_or_document_present, child_folder_present)
                                  SELECT 
                                    ''Folder'', 
                                    Parent.QFS_Hashed_Path, 
                                    Parent.QFS_Name, 
                                    FolderType.FT_Name,
                                    CASE 
                                      WHEN Child.QFS_Parent_Id IS NOT NULL OR DataObject.QDO_HashedPath IS NOT NULL THEN TRUE 
                                      ELSE FALSE 
                                    END AS child_folder_or_document_present,
                                    CASE 
                                      WHEN Child.QFS_Parent_Id IS NOT NULL THEN TRUE 
                                      ELSE FALSE 
                                    END AS child_folder_present
                                  FROM ', queryfic_schema, '.QFolderStructure AS Parent
                                  LEFT JOIN ', queryfic_schema, '.QFolderStructure AS Child ON Child.QFS_Parent_Id = Parent.QFS_Id
                                  LEFT JOIN ', queryfic_schema, '.QDataObject AS DataObject ON DataObject.QDO_HashedPath = Parent.QFS_Hashed_Path
                                  LEFT JOIN ', knowledge_schema, '.FolderType AS FolderType ON Parent.FT_Id = FolderType.FT_Id
                                  WHERE Parent.QFS_Parent_Id = ''-1'' AND Parent.UH_Id=', user_id, ' AND FolderType.FT_Name != ''Project'' 
                                  GROUP BY Parent.QFS_Hashed_Path, Parent.QFS_Name, Child.QFS_Parent_Id, FolderType.FT_Name');

        PREPARE stmt FROM @folder_query;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;
      END IF;
    ELSE
      SET @folder_query = CONCAT('INSERT INTO TempFoldersAndDataObject (data_type, folder_id, folder_name, folder_type, child_folder_or_document_present, child_folder_present)
                                  SELECT 
                                  ''Folder'', 
                                  Parent.QFS_Hashed_Path, 
                                  Parent.QFS_Name, 
                                  FolderType.FT_Name, 
                                  CASE 
                                    WHEN Child2.QFS_Parent_Id IS NOT NULL OR DataObject.QDO_HashedPath IS NOT NULL THEN TRUE 
                                    ELSE FALSE 
                                  END AS child_folder_or_document_present,
                                  CASE 
                                    WHEN Child2.QFS_Parent_Id IS NOT NULL THEN TRUE 
                                    ELSE FALSE 
                                  END AS child_folder_present
                                  FROM ', queryfic_schema, '.QFolderStructure AS Parent
                                  LEFT JOIN ', queryfic_schema, '.QFolderStructure AS Child2 ON Child2.QFS_Parent_Id = Parent.QFS_Id
                                  LEFT JOIN ', queryfic_schema, '.QDataObject AS DataObject ON DataObject.QDO_HashedPath = Parent.QFS_Hashed_Path
                                  LEFT JOIN ', knowledge_schema, '.FolderType AS FolderType ON Parent.FT_Id = FolderType.FT_Id
                                  WHERE Parent.QFS_Parent_Id = (
                                  SELECT Child1.QFS_Id FROM ', queryfic_schema, '.QFolderStructure AS Child1
                                  WHERE Child1.QFS_Hashed_Path = ? LIMIT 1) 
                                  AND Parent.UH_Id=', user_id,
                                  ' GROUP BY Parent.QFS_Hashed_Path, Parent.QFS_Name, Child2.QFS_Parent_Id, FolderType.FT_Name');

      PREPARE stmt FROM @folder_query;
      SET @root_folder_id = root_folder_id;
      EXECUTE stmt USING @root_folder_id;
      DEALLOCATE PREPARE stmt;
    END IF;

    -- Get data object for all users in the organization
    SET @data_object_query = CONCAT('INSERT INTO TempFoldersAndDataObject (
      data_type, 
      node_name, 
      DataObjectUUID, 
      QDO_DataObjectInputSCK, 
      DataObjectInformation, 
      DocumentTitle, 
      RequestTimestamp, 
      FolderStructure, 
      DocumentType, 
      CompletedTasksUseCaseCode,
      DocumentStatus)
      SELECT 
      ''Data object'',
      DataObject.QDO_DataObjectName, 
      DataObject.QDO_DataObjectUUID, 
      DataObject.QDO_DataObjectInputSCK, 
      DataObject.QDO_DataObjectInformation, 
      DataObject.QDO_DocumentTitle, 
      DataObject.QDO_Request_Timestamp,
      FolderStructure.QFS_Name, 
      DocType.DT_Name,
      GROUP_CONCAT(DISTINCT CASE WHEN StatusCode.ARSC_Name = ''Output_Received_On_Adapter'' THEN Task.T_Usecase_Code ELSE NULL END SEPARATOR \',\'),
      CASE 
          WHEN COUNT(DISTINCT DataObjectTask.QPS_Id) = 1 
          THEN (SELECT ProcessingStatus.QPS_Name FROM ', queryfic_schema, '.QProcessingStatus AS ProcessingStatus WHERE ProcessingStatus.QPS_Id = MAX(DataObjectTask.QPS_Id))
          ELSE (SELECT QPS_Name FROM ', queryfic_schema, '.QProcessingStatus WHERE QPS_Name = ''Processing'')
      END AS DocumentStatus
      FROM ', queryfic_schema, '.QDataObject AS DataObject
      JOIN ', queryfic_schema, '.QFolderStructure AS FolderStructure ON DataObject.QDO_HashedPath = FolderStructure.QFS_Hashed_Path
      JOIN ', knowledge_schema, '.DocumentType AS DocType ON DataObject.DT_Id = DocType.DT_Id
      LEFT JOIN ', queryfic_schema, '.QDataObjectTask AS DataObjectTask ON DataObject.QDO_Id = DataObjectTask.QDO_Id
      LEFT JOIN ', task_adapter_schema, '.Task AS Task ON DataObjectTask.QDOT_Child_Contextkey = Task.T_Root_Tr_Context_Key
      LEFT JOIN ', adapter_schema, '.AdapterRequestStatusCode AS StatusCode ON Task.ARSC_Id = StatusCode.ARSC_Id
      WHERE DataObject.QDO_HashedPath = ? AND DataObject.UH_Id=', user_id, ' 
      GROUP BY 
        DataObject.QDO_DataObjectName, 
        DataObject.QDO_DataObjectUUID, 
        DataObject.QDO_DataObjectInputSCK, 
        DataObject.QDO_DataObjectInformation, 
        DataObject.QDO_DocumentTitle, 
        DataObject.QDO_Request_Timestamp, 
        FolderStructure.QFS_Name, 
        DocType.DT_Name,
        DataObjectTask.QDO_Id
	  ORDER BY DataObject.QDO_Request_Timestamp DESC');

    PREPARE stmt FROM @data_object_query;
    SET @root_folder_id = root_folder_id;
    EXECUTE stmt USING @root_folder_id;
    DEALLOCATE PREPARE stmt;
  ELSE
    TRUNCATE TABLE TempFoldersAndDataObject;
  END IF;

  SELECT * FROM TempFoldersAndDataObject;
  DROP TEMPORARY TABLE IF EXISTS TempFoldersAndDataObject;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetLatestSMIdsByDT` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetLatestSMIdsByDT`(IN p_DT_Id INT)
BEGIN
    DECLARE v_LatestQDO_Id INT;

    -- Get latest QDO_Id
    SELECT QDO_Id
    INTO v_LatestQDO_Id
    FROM Queryfic.QDataObject
    WHERE DT_Id = p_DT_Id
    ORDER BY QDO_Id DESC
    LIMIT 1;

    -- Return SM_Id list
    SELECT GROUP_CONCAT(SM_Id) AS SM_Id_List
    FROM Queryfic.QVectorIndex
    WHERE QDO_Id = v_LatestQDO_Id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetOrganizationContentLlmMapping` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetOrganizationContentLlmMapping`(
    IN queryfic_schema_name VARCHAR(255),
    IN organization_id INT
)
BEGIN
    SET @query = CONCAT('
        SELECT 
            OCLM.CT_Id, 
            OCLM.LLM_Id, 
            CT.CT_Name, 
            CT.CT_Friendly_Name, 
            LLM.LLM_Friendly_Name
        FROM 
            ', queryfic_schema_name, '.`OrganizationContentLlmMapping` OCLM
        JOIN 
            `Content`.`ContentType` CT ON OCLM.CT_Id = CT.CT_Id
        JOIN 
            ', queryfic_schema_name, '.`LargeLanguageModel` LLM ON OCLM.LLM_Id = LLM.LLM_Id
        WHERE 
            OCLM.OH_Id = ? 
        ORDER BY 
            OCLM.CT_Id;'
    );
    
    PREPARE stmt FROM @query;
    SET @oh_id = organization_id;
    EXECUTE stmt USING @oh_id;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetPageNumbersByDataObjectUUID` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetPageNumbersByDataObjectUUID`(
    IN pstr_QDO_DataObjectUUID VARCHAR(255)
)
BEGIN

    SELECT 
        GROUP_CONCAT(qdop.QDOP_PageNo ORDER BY qdop.QDOP_PageNo SEPARATOR ',') AS PageNumbers
    FROM 
        Queryfic.QDataObject qdo
    INNER JOIN 
        Queryfic.QDataObjectPages qdop
        ON qdo.QDO_Id = qdop.QDO_Id
    WHERE 
        qdo.QDO_DataObjectUUID = pstr_QDO_DataObjectUUID;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetQDataObjectByOrganizationPageNoTotalEntriesExt` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetQDataObjectByOrganizationPageNoTotalEntriesExt`(IN p_concept_predicate_pairs_json VARCHAR(1024),
    IN p_pstr_oh_name VARCHAR(255), IN PageNo INT, IN Entries INT, IN SortBy VARCHAR(255), IN search_term VARCHAR(255))
BEGIN
    DECLARE organization_id INT;
    DECLARE concept_value VARCHAR(255);
    DECLARE predicate_id INT;
    DECLARE criteria VARCHAR(255);
    DECLARE json_index INT;
    DECLARE min_value VARCHAR(255);
    DECLARE max_value VARCHAR(255);
    DECLARE temp_table_count INT;

    -- Declare variables
    DECLARE start_index INT;
    DECLARE end_index INT;
    DECLARE total_count INT;
    DECLARE pages FLOAT;
    DECLARE entries_count INT;
    DECLARE temp_result VARCHAR(255);

    DECLARE out_users VARCHAR(255);
    DECLARE offset_val INT DEFAULT 0;

    SELECT OH_Id INTO organization_id
    FROM `AuthServer`.`Organization`
    WHERE OH_Name = p_pstr_oh_name;

    IF JSON_LENGTH(p_concept_predicate_pairs_json) = 0 THEN
        
        SELECT GROUP_CONCAT(UH_Id) INTO out_users
        FROM `AuthServer`.`User`
        WHERE OH_Id = organization_id;
        SET @sql_query = CONCAT('SELECT Count(*) INTO @total_count FROM Queryfic.QDataObject WHERE UH_Id IN (', out_users, ')');
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('SELECT Count(*) INTO @total_count FROM Queryfic.QDataObject WHERE UH_Id IN (', out_users, ')');
        ELSE
            SET @sql_query = CONCAT('SELECT Count(*) INTO @total_count FROM Queryfic.QDataObject WHERE UH_Id IN (', out_users, ') AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;

    ELSE
        DROP TEMPORARY TABLE IF EXISTS temp_result1;

		CREATE TEMPORARY TABLE temp_result1 (
			FS_Subject INT PRIMARY KEY,
			`Count` INT
		);

        SET json_index = 0;
        WHILE json_index < JSON_LENGTH(p_concept_predicate_pairs_json) DO
            SET criteria = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].criteria')));

            CASE 
                WHEN criteria = 'isEqualTo' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE CM.CM_ConceptName = concept_value 
                            AND FS.PM_Id = predicate_id;

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isLike' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE (LOWER(CM.CM_ConceptName) LIKE CONCAT('%', LOWER(concept_value), '%') AND FS.PM_Id = predicate_id);

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isBetween' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));
						SET min_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].min_value')));
						SET max_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].max_value')));
                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        IF max_value = -1 THEN
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
							WHERE (min_value < CM.CM_ConceptName) AND FS.PM_Id = predicate_id;
						ELSE
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                            WHERE (CM.CM_ConceptName BETWEEN min_value AND max_value) AND FS.PM_Id = predicate_id;
						END IF;
							
                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
            END CASE;
            
            SET json_index = json_index + 1;
        END WHILE;
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('
                SELECT Count(*) INTO @total_count
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                JOIN `AuthServer`.`User` U ON QDO.UH_Id = U.UH_Id
                WHERE U.OH_Id = ', organization_id
            );
        ELSE
            SET @sql_query = CONCAT('
                SELECT Count(*) INTO @total_count
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                JOIN `AuthServer`.`User` U ON QDO.UH_Id = U.UH_Id
                WHERE U.OH_Id = ', organization_id, ' AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;

    END IF;

    -- Add sorting logic
    IF SortBy = 'Desc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp DESC');
    ELSEIF SortBy = 'Asc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp ASC');
    END IF;

    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
    
    -- Calculate starting index
	SET start_index = (PageNo - 1) * Entries + 1;

	-- Calculate ending index
	SET end_index = LEAST(PageNo * Entries, @total_count);

	-- Ensure indices are within the range of Total Entries
	SET start_index = GREATEST(start_index, 1);
	SET end_index = LEAST(end_index, @total_count);

	SELECT CONCAT('Showing ', start_index, ' to ', end_index, ' of ', @total_count, ' entries.') AS result INTO temp_result;

	SELECT @total_count / Entries INTO pages;
	SELECT @total_count INTO entries_count;
	SELECT pages, entries_count, temp_result;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetQDataObjectByUserPageNoTotalEntriesExt` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetQDataObjectByUserPageNoTotalEntriesExt`(IN p_concept_predicate_pairs_json VARCHAR(1024),
    IN p_pstr_oh_name VARCHAR(255), IN PageNo INT, IN Entries INT, IN SortBy VARCHAR(255), IN search_term VARCHAR(255), IN user_id INT)
BEGIN
    DECLARE organization_id INT;
    DECLARE concept_value VARCHAR(255);
    DECLARE predicate_id INT;
    DECLARE criteria VARCHAR(255);
    DECLARE json_index INT;
    DECLARE min_value VARCHAR(255);
    DECLARE max_value VARCHAR(255);
    DECLARE temp_table_count INT;

    -- Declare variables
    DECLARE start_index INT;
    DECLARE end_index INT;
    DECLARE total_count INT;
    DECLARE pages FLOAT;
    DECLARE entries_count INT;
    DECLARE temp_result VARCHAR(255);

    DECLARE out_users VARCHAR(255);
    DECLARE offset_val INT DEFAULT 0;

    SELECT OH_Id INTO organization_id
    FROM `AuthServer`.`Organization`
    WHERE OH_Name = p_pstr_oh_name;

    IF JSON_LENGTH(p_concept_predicate_pairs_json) = 0 THEN
        
        SELECT GROUP_CONCAT(UH_Id) INTO out_users
        FROM `AuthServer`.`User`
        WHERE OH_Id = organization_id;
        SET @sql_query = CONCAT('SELECT Count(*) INTO @total_count FROM Queryfic.QDataObject WHERE UH_Id = ', user_id);
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('SELECT Count(*) INTO @total_count FROM Queryfic.QDataObject WHERE UH_Id = ', user_id);
        ELSE
            SET @sql_query = CONCAT('SELECT Count(*) INTO @total_count FROM Queryfic.QDataObject WHERE UH_Id = ', user_id, ' AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;

    ELSE
        DROP TEMPORARY TABLE IF EXISTS temp_result1;

		CREATE TEMPORARY TABLE temp_result1 (
			FS_Subject INT PRIMARY KEY,
			`Count` INT
		);

        SET json_index = 0;
        WHILE json_index < JSON_LENGTH(p_concept_predicate_pairs_json) DO
            SET criteria = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].criteria')));

            CASE 
                WHEN criteria = 'isEqualTo' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE CM.CM_ConceptName = concept_value 
                            AND FS.PM_Id = predicate_id;

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isLike' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));

                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        INSERT INTO temp_distinct_subjects (FS_Subject)
                        SELECT DISTINCT FS.FS_Subject
                        FROM Knowledge.ConceptMaster CM
                        JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                        WHERE (LOWER(CM.CM_ConceptName) LIKE CONCAT('%', LOWER(concept_value), '%') AND FS.PM_Id = predicate_id);

                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
                WHEN criteria = 'isBetween' THEN 
                    BEGIN
                        SET concept_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].concept_value')));
                        SET predicate_id = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].predicate_id')));
						SET min_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].min_value')));
						SET max_value = JSON_UNQUOTE(JSON_EXTRACT(p_concept_predicate_pairs_json, CONCAT('$[', json_index, '].max_value')));
                        CREATE TEMPORARY TABLE temp_distinct_subjects (
                            FS_Subject INT
                        );

                        IF max_value = -1 THEN
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
							WHERE (min_value < CM.CM_ConceptName) AND FS.PM_Id = predicate_id;
						ELSE
							INSERT INTO temp_distinct_subjects (FS_Subject)
							SELECT DISTINCT FS.FS_Subject
							FROM Knowledge.ConceptMaster CM
							JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Object
                            WHERE (CM.CM_ConceptName BETWEEN min_value AND max_value) AND FS.PM_Id = predicate_id;
						END IF;
							
                        INSERT INTO temp_result1 (FS_Subject, `Count`)
                        SELECT FS_Subject, 1
                        FROM temp_distinct_subjects
                        ON DUPLICATE KEY UPDATE `Count` = `Count` + 1;

                        DROP TEMPORARY TABLE IF EXISTS temp_distinct_subjects;
                    END;
            END CASE;
            
            SET json_index = json_index + 1;
        END WHILE;
        
        IF search_term IS NULL OR search_term = '' THEN
            SET @sql_query = CONCAT('
                SELECT Count(*) INTO @total_count
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                WHERE QDO.UH_Id = ', user_id
            );
        ELSE
            SET @sql_query = CONCAT('
                SELECT Count(*) INTO @total_count
                FROM Queryfic.QDataObject QDO
                JOIN (
                    SELECT DISTINCT CM.CM_ConceptName
                    FROM Knowledge.ConceptMaster CM
                    JOIN Knowledge.FactStore FS ON CM.CM_Id = FS.FS_Subject
                    WHERE CM.CM_Id IN (
                        SELECT FS_Subject
                        FROM temp_result1 WHERE `Count` = ', JSON_LENGTH(p_concept_predicate_pairs_json), ' 
                    )
                ) AS ConceptNames ON ConceptNames.CM_ConceptName = QDO.QDO_DataObjectUUID
                WHERE QDO.UH_Id = ', user_id, ' AND QDO_DataObjectName LIKE CONCAT(''%', search_term, '%'')');
        END IF;

    END IF;

    -- Add sorting logic
    IF SortBy = 'Desc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp DESC');
    ELSEIF SortBy = 'Asc' THEN
        SET @sql_query = CONCAT(@sql_query, ' ORDER BY QDO_Request_Timestamp ASC');
    END IF;

    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;
    
    -- Calculate starting index
	SET start_index = (PageNo - 1) * Entries + 1;

	-- Calculate ending index
	SET end_index = LEAST(PageNo * Entries, @total_count);

	-- Ensure indices are within the range of Total Entries
	SET start_index = GREATEST(start_index, 1);
	SET end_index = LEAST(end_index, @total_count);

	SELECT CONCAT('Showing ', start_index, ' to ', end_index, ' of ', @total_count, ' entries.') AS result INTO temp_result;

	SELECT @total_count / Entries INTO pages;
	SELECT @total_count INTO entries_count;
	SELECT pages, entries_count, temp_result;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetQdoByClienttypeSynonyms` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetQdoByClienttypeSynonyms`(
    IN p_input_text TEXT
)
BEGIN
    SELECT DISTINCT
        qdo.QDO_Id,
        qdo.QDO_DataObjectUUID
    FROM MetadataClientType mdct
    JOIN ObjectMetaDataStore omds
        ON omds.OMS_Value COLLATE utf8mb4_0900_ai_ci
         = mdct.MDCT_Name COLLATE utf8mb4_0900_ai_ci
    JOIN QDataObject qdo
        ON qdo.QDO_Id = omds.QDO_Id
    WHERE
        mdct.MDCT_Name COLLATE utf8mb4_0900_ai_ci
            LIKE CONCAT('%', p_input_text COLLATE utf8mb4_0900_ai_ci, '%')
        OR mdct.MDCT_Synonyms COLLATE utf8mb4_0900_ai_ci
            LIKE CONCAT('%', p_input_text COLLATE utf8mb4_0900_ai_ci, '%')
        OR mdct.MDCT_Industry COLLATE utf8mb4_0900_ai_ci
            LIKE CONCAT('%', p_input_text COLLATE utf8mb4_0900_ai_ci, '%')
        OR mdct.MDCT_Type_Of_Business_Function COLLATE utf8mb4_0900_ai_ci
            LIKE CONCAT('%', p_input_text COLLATE utf8mb4_0900_ai_ci, '%')
        OR mdct.MDCT_Nature_Of_Assignment COLLATE utf8mb4_0900_ai_ci
            LIKE CONCAT('%', p_input_text COLLATE utf8mb4_0900_ai_ci, '%');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GETQdoByDocumentTypeSynonyms` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GETQdoByDocumentTypeSynonyms`(
    IN p_search_text VARCHAR(255)
)
BEGIN
    DECLARE v_doc_type VARCHAR(255);

    /* Step 1: Get Document Type Name using synonym (FULL MATCH) */
    SELECT MDDT_Name
    INTO v_doc_type
    FROM MetadataDocumentType
    WHERE FIND_IN_SET(p_search_text, REPLACE(MDDT_Synonyms, ' ', '')) > 0;

    /* Step 2: Fetch ALL matching documents (NO LIMIT) */
    SELECT DISTINCT
        qdo.QDO_Id,
        qdo.QDO_DataObjectUUID
    FROM ObjectMetaDataStore oms
    INNER JOIN QDataObject qdo
        ON qdo.QDO_Id = oms.QDO_Id
    WHERE oms.OMS_Value = v_doc_type;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetQdoByIndustryTypeSynonyms` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetQdoByIndustryTypeSynonyms`(
    IN p_input_text TEXT
)
BEGIN
    SELECT DISTINCT
    qdo.QDO_Id,
    qdo.QDO_DataObjectUUID
FROM MetadataIndustryType mdit
JOIN ObjectMetaDataStore omds
    ON LOWER(TRIM(omds.OMS_Value)) = LOWER(TRIM(mdit.MDIT_Name))
JOIN QDataObject qdo
    ON qdo.QDO_Id = omds.QDO_Id
WHERE
    (
        LOWER(mdit.MDIT_Name) LIKE CONCAT('%', LOWER(p_input_text), '%')
        OR LOWER(mdit.MDIT_Synonyms) LIKE CONCAT('%', LOWER(p_input_text), '%')
    );

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetSMDetailsByDocumentUUID` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetSMDetailsByDocumentUUID`(IN p_document_uuid VARCHAR(255))
BEGIN
    DECLARE v_LatestQDO_Id INT;

    -- Step 1: Get latest QDO_Id using Document UUID
    SELECT QDO_Id
    INTO v_LatestQDO_Id
    FROM Queryfic.QDataObject
    WHERE QDO_DataObjectUUID = p_document_uuid;

    -- Step 2: Fetch related SegmentMaster data
    SELECT sm.SM_Id, sm.SM_OSS_SCK
    FROM Queryfic.QVectorIndex qv
    JOIN Knowledge.SegmentMaster sm 
        ON qv.SM_Id = sm.SM_Id
    WHERE qv.QDO_Id = v_LatestQDO_Id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetSMDetailsByDT` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetSMDetailsByDT`(IN p_DT_Id INT)
BEGIN
    DECLARE v_LatestQDO_Id INT;

    -- Step 1: Get latest QDO_Id
    SELECT QDO_Id
    INTO v_LatestQDO_Id
    FROM Queryfic.QDataObject
    WHERE DT_Id = p_DT_Id
    ORDER BY QDO_Id DESC
    LIMIT 1;

    -- Step 2: Directly join and fetch required data
    SELECT sm.SM_Id, sm.SM_OSS_SCK
    FROM Queryfic.QVectorIndex qv
    JOIN Knowledge.SegmentMaster sm 
        ON qv.SM_Id = sm.SM_Id
    WHERE qv.QDO_Id = v_LatestQDO_Id;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetStatusOfDocument` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetStatusOfDocument`(IN plst_dataobject_id TEXT)
BEGIN
    DECLARE v_completed JSON;
    DECLARE v_processing JSON;

    DROP TEMPORARY TABLE IF EXISTS temp_ids;

    CREATE TEMPORARY TABLE temp_ids (id BIGINT);

    INSERT INTO temp_ids (id)
    SELECT CAST(SUBSTRING_INDEX(SUBSTRING_INDEX(plst_dataobject_id, ',', numbers.n), ',', -1) AS UNSIGNED)
    FROM (
        SELECT 1 n UNION SELECT 2 UNION SELECT 3 UNION SELECT 4 UNION SELECT 5
        UNION SELECT 6 UNION SELECT 7 UNION SELECT 8 UNION SELECT 9 UNION SELECT 10
    ) numbers
    WHERE n <= 1 + LENGTH(plst_dataobject_id) - LENGTH(REPLACE(plst_dataobject_id, ',', ''));

    -- Latest status per document
    DROP TEMPORARY TABLE IF EXISTS temp_status;

    CREATE TEMPORARY TABLE temp_status AS
    SELECT qdot.QDO_Id,
           MAX(qdot.QPS_Id) AS QPS_Id
    FROM Queryfic.QDataObjectTask qdot
    JOIN temp_ids t ON t.id = qdot.QDO_Id
    GROUP BY qdot.QDO_Id;

    -- Build arrays into variables
    SELECT COALESCE(JSON_ARRAYAGG(QDO_Id), JSON_ARRAY())
    INTO v_completed
    FROM temp_status
    WHERE QPS_Id = 3;

    SELECT COALESCE(JSON_ARRAYAGG(QDO_Id), JSON_ARRAY())
    INTO v_processing
    FROM temp_status
    WHERE QPS_Id = 1;

    -- Return dictionary JSON
    SELECT JSON_OBJECT(
        'llst_completed_document', v_completed,
        'llst_inprogress_document', v_processing
    ) AS result;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateLlmForOrganizationUsingContentType` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8 */ ;
/*!50003 SET character_set_results = utf8 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `UpdateLlmForOrganizationUsingContentType`(
    IN queryfic_schema_name VARCHAR(255),
    IN content_schema_name VARCHAR(255),
    IN organization_id INT,
    IN content_type_name VARCHAR(255),
    IN llm_friendly_name VARCHAR(255),
    OUT result_message VARCHAR(255)
)
BEGIN
    DECLARE ct_id INT;
    DECLARE llm_id INT;
    DECLARE sql_query TEXT;
    DECLARE rows_affected INT DEFAULT 0;

    -- Initialize the result message
    SET result_message = 'Mapping update failed';

    -- Step 1: Retrieve CT_Id based on content_type_name
    SET @sql_query = CONCAT('
        SELECT CT_Id INTO @ct_id
        FROM ', content_schema_name, '.`ContentType`
        WHERE CT_Name = "', content_type_name, '";
    ');

    PREPARE stmt FROM @sql_query;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    -- Check if CT_Id was found
    IF @ct_id IS NULL THEN
        SET result_message = 'Content Type not found';
    ELSE
        -- Step 2: Check if entry exists with the given organization_id and CT_Id
        SET @sql_query = CONCAT('
            SELECT COUNT(*) INTO @entry_exists
            FROM ', queryfic_schema_name, '.`OrganizationContentLlmMapping`
            WHERE OH_Id = ', organization_id, '
            AND CT_Id = ', @ct_id, ';
        ');

        PREPARE stmt FROM @sql_query;
        EXECUTE stmt;
        DEALLOCATE PREPARE stmt;

        -- Check if entry exists
        IF @entry_exists = 0 THEN
            SET result_message = 'Entry not found for the given organization_id and CT_Id';
        ELSE
            -- Step 3: Retrieve LLM_Id based on llm_friendly_name
            SET @sql_query = CONCAT('
                SELECT LLM_Id INTO @llm_id
                FROM ', queryfic_schema_name, '.`LargeLanguageModel`
                WHERE LLM_Friendly_Name = "', llm_friendly_name, '";
            ');

            PREPARE stmt FROM @sql_query;
            EXECUTE stmt;
            DEALLOCATE PREPARE stmt;

            -- Check if LLM_Id was found
            IF @llm_id IS NULL THEN
                SET result_message = 'Large Language Model not found';
            ELSE
                -- Step 4: Update the entry if the LLM_Id differs from the current value
                SET @sql_query = CONCAT('
                    UPDATE ', queryfic_schema_name, '.`OrganizationContentLlmMapping`
                    SET LLM_Id = ', @llm_id, '
                    WHERE OH_Id = ', organization_id, '
                    AND CT_Id = ', @ct_id, '
                    AND LLM_Id != ', @llm_id, ';
                ');

                PREPARE stmt FROM @sql_query;
                EXECUTE stmt;
                
                -- Check the number of affected rows
                SET rows_affected = ROW_COUNT();
                DEALLOCATE PREPARE stmt;
                
                -- Return success message
                IF rows_affected > 0 THEN
                    SET result_message = 'Update successful';
                ELSE
                    SET result_message = 'No rows updated';
                END IF;
            END IF;
        END IF;
    END IF;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateQCollectionDataObject_Patch` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `UpdateQCollectionDataObject_Patch`(IN Collection_Id INT, IN Collection_UUID VARCHAR(255))
BEGIN
    SET SQL_SAFE_UPDATES = 0;
    
    UPDATE QCollectionDataObject
    SET QC_Id = Collection_Id
    WHERE QC_CollectionUUID = Collection_UUID;
    
    SET SQL_SAFE_UPDATES = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateQDataObjectPages_Collection_Patch` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `UpdateQDataObjectPages_Collection_Patch`(IN Collection_Id INT, IN Collection_UUID VARCHAR(255))
BEGIN
    SET SQL_SAFE_UPDATES = 0;
    
    UPDATE QDataObjectPages
    SET QC_Id = Collection_Id
    WHERE QC_CollectionUUID = Collection_UUID;
    
    SET SQL_SAFE_UPDATES = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateQDataObjectPages_DataObject_Patch` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `UpdateQDataObjectPages_DataObject_Patch`(IN DataObject_Id INT, IN DataObject_UUID VARCHAR(255))
BEGIN
    SET SQL_SAFE_UPDATES = 0;
    
    UPDATE QDataObjectPages
    SET QCDO_Id = DataObject_Id
    WHERE QCDO_DataObjectUUID = DataObject_UUID;
    
    SET SQL_SAFE_UPDATES = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateQVectorIndex_Collection_Patch` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `UpdateQVectorIndex_Collection_Patch`(IN Collection_Id INT, IN Collection_UUID VARCHAR(255))
BEGIN
    SET SQL_SAFE_UPDATES = 0;
    
    UPDATE QVectorIndex
    SET QC_Id = Collection_Id
    WHERE QC_CollectionUUID = Collection_UUID;
    
    SET SQL_SAFE_UPDATES = 1;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `UpdateQVectorIndex_DataObject_Patch` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `UpdateQVectorIndex_DataObject_Patch`(IN DataObject_Id INT, IN DataObject_UUID VARCHAR(255))
BEGIN
    SET SQL_SAFE_UPDATES = 0;
    
    UPDATE QVectorIndex
    SET QCDO_Id = DataObject_Id
    WHERE QCDO_DataObjectUUID = DataObject_UUID;
    
    SET SQL_SAFE_UPDATES = 1;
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

-- Dump completed on 2026-05-03 15:11:23
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetPageNumbersBySMIds`(
    IN pstr_SM_Id_List VARCHAR(255)
)
BEGIN

    SELECT
        qvi.SM_Id AS SM_Id,
        qvi.QDOP_PageNo AS Page_Number
    FROM
        Queryfic.QVectorIndex qvi
    WHERE
        FIND_IN_SET(qvi.SM_Id, pstr_SM_Id_List);

END ;;
DELIMITER ;