-- MySQL dump 10.13  Distrib 8.0.34, for Linux (x86_64)
--
-- Host: 10.10.1.62    Database: Knowledge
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
-- Table structure for table `ConceptClass`
--

DROP TABLE IF EXISTS `ConceptClass`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConceptClass` (
  `CC_Id` bigint NOT NULL AUTO_INCREMENT,
  `CC_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CC_Id`),
  UNIQUE KEY `CC_Id_UNIQUE` (`CC_Id`),
  UNIQUE KEY `CC_Name_UNIQUE` (`CC_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ConceptType`
--

DROP TABLE IF EXISTS `ConceptType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConceptType` (
  `CT_Id` bigint NOT NULL AUTO_INCREMENT,
  `CT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CT_Id`),
  UNIQUE KEY `CT_Id_UNIQUE` (`CT_Id`),
  UNIQUE KEY `CT_Name_UNIQUE` (`CT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `DocumentType`
--

DROP TABLE IF EXISTS `DocumentType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DocumentType` (
  `DT_Id` bigint NOT NULL AUTO_INCREMENT,
  `DT_Name` varchar(255) NOT NULL,
  `DT_Code` varchar(255) NOT NULL,
  PRIMARY KEY (`DT_Id`),
  UNIQUE KEY `DT_Id_UNIQUE` (`DT_Id`),
  UNIQUE KEY `DocumentTypecol_UNIQUE` (`DT_Name`),
  UNIQUE KEY `DT_Code_UNIQUE` (`DT_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `DocumentTypeProtofact`
--

DROP TABLE IF EXISTS `DocumentTypeProtofact`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DocumentTypeProtofact` (
  `DTP_Id` bigint NOT NULL AUTO_INCREMENT,
  `PS_Id` bigint NOT NULL,
  `DT_Id` bigint NOT NULL,
  PRIMARY KEY (`DTP_Id`),
  UNIQUE KEY `DTP_Id_UNIQUE` (`DTP_Id`),
  KEY `PS_Id_idx` (`PS_Id`),
  KEY `DT_Id_idx` (`DT_Id`),
  CONSTRAINT `DT_Id` FOREIGN KEY (`DT_Id`) REFERENCES `DocumentType` (`DT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `PS_Id` FOREIGN KEY (`PS_Id`) REFERENCES `ProtofactStore` (`PS_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ConceptMaster`
--

DROP TABLE IF EXISTS `ConceptMaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConceptMaster` (
  `CM_Id` bigint NOT NULL AUTO_INCREMENT,
  `CM_ConceptName` varchar(255) NOT NULL,
  `CT_Id` bigint NOT NULL,
  `CC_Id` bigint NOT NULL,
  `CM_SegmentId` bigint NOT NULL,
  `CM_MoreInfo` text,
  PRIMARY KEY (`CM_Id`),
  UNIQUE KEY `CM_Id_UNIQUE` (`CM_Id`),
  UNIQUE KEY `CM_ConceptName_UNIQUE` (`CM_ConceptName`),
  KEY `fk_ConceptMaster_1_idx` (`CT_Id`),
  KEY `fk_ConceptMaster_2_idx` (`CC_Id`),
  CONSTRAINT `fk_ConceptMaster_1` FOREIGN KEY (`CT_Id`) REFERENCES `ConceptType` (`CT_Id`),
  CONSTRAINT `fk_ConceptMaster_2` FOREIGN KEY (`CC_Id`) REFERENCES `ConceptClass` (`CC_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `GraphMaster`
--

DROP TABLE IF EXISTS `GraphMaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GraphMaster` (
  `GM_Id` bigint NOT NULL AUTO_INCREMENT,
  `GM_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`GM_Id`),
  UNIQUE KEY `GM_Id_UNIQUE` (`GM_Id`),
  UNIQUE KEY `GM_Name_UNIQUE` (`GM_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ObjectType`
--

DROP TABLE IF EXISTS `ObjectType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ObjectType` (
  `OT_Id` bigint NOT NULL AUTO_INCREMENT,
  `OT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`OT_Id`),
  UNIQUE KEY `OT_Id_UNIQUE` (`OT_Id`),
  UNIQUE KEY `OT_Name_UNIQUE` (`OT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SubjectType`
--

DROP TABLE IF EXISTS `SubjectType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SubjectType` (
  `ST_Id` bigint NOT NULL AUTO_INCREMENT,
  `ST_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`ST_Id`),
  UNIQUE KEY `ST_Id_UNIQUE` (`ST_Id`),
  UNIQUE KEY `ST_Name_UNIQUE` (`ST_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `PredicateType`
--

DROP TABLE IF EXISTS `PredicateType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PredicateType` (
  `PT_Id` bigint NOT NULL AUTO_INCREMENT,
  `PT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`PT_Id`),
  UNIQUE KEY `PT_Id_UNIQUE` (`PT_Id`),
  UNIQUE KEY `PT_Name_UNIQUE` (`PT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `PredicateMaster`
--

DROP TABLE IF EXISTS `PredicateMaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PredicateMaster` (
  `PM_Id` bigint NOT NULL AUTO_INCREMENT,
  `PM_PredicateName` varchar(255) NOT NULL,
  `PT_Id` bigint NOT NULL,
  `PM_SemanticPredicateProperty` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PM_Id`),
  UNIQUE KEY `PM_Id_UNIQUE` (`PM_Id`),
  UNIQUE KEY `PM_PredicateName_UNIQUE` (`PM_PredicateName`),
  CONSTRAINT `fk_PredicateMaster_1` FOREIGN KEY (`PT_Id`) REFERENCES `PredicateType` (`PT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ProtofactPurposeType`
--

DROP TABLE IF EXISTS `ProtofactPurposeType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProtofactPurposeType` (
  `PPT_Id` bigint NOT NULL AUTO_INCREMENT,
  `PPT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`PPT_Id`),
  UNIQUE KEY `PPT_Id_UNIQUE` (`PPT_Id`),
  UNIQUE KEY `PPT_Name_UNIQUE` (`PPT_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ProtofactStore`
--

DROP TABLE IF EXISTS `ProtofactStore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProtofactStore` (
  `PS_Id` bigint NOT NULL AUTO_INCREMENT,
  `PS_Subject` bigint NOT NULL,
  `PM_Id` bigint NOT NULL,
  `FS_Object` bigint NOT NULL,
  `ST_Id` bigint DEFAULT NULL,
  `OT_Id` bigint DEFAULT NULL,
  `PS_More_Info` text,
  `PS_Status` smallint DEFAULT NULL,
  `Root_PS_Id` bigint DEFAULT NULL,
  `GM_Id` bigint DEFAULT NULL,
  `PPT_Id` bigint NOT NULL,
  PRIMARY KEY (`PS_Id`),
  UNIQUE KEY `PS_Id_UNIQUE` (`PS_Id`),
  KEY `fk_ProtofactStore_1_idx` (`PS_Subject`),
  KEY `fk_ProtofactStore_2_idx` (`PM_Id`),
  KEY `fk_ProtofactStore_3_idx` (`FS_Object`),
  KEY `fk_ProtofactStore_4_idx` (`ST_Id`),
  KEY `fk_ProtofactStore_5_idx` (`OT_Id`),
  KEY `fk_ProtofactStore_6_idx` (`GM_Id`),
  KEY `fk_ProtofactStore_7_idx` (`PPT_Id`),
  CONSTRAINT `fk_ProtofactStore_1` FOREIGN KEY (`PS_Subject`) REFERENCES `ConceptMaster` (`CM_Id`),
  CONSTRAINT `fk_ProtofactStore_2` FOREIGN KEY (`PM_Id`) REFERENCES `PredicateMaster` (`PM_Id`),
  CONSTRAINT `fk_ProtofactStore_3` FOREIGN KEY (`FS_Object`) REFERENCES `ConceptMaster` (`CM_Id`),
  CONSTRAINT `fk_ProtofactStore_4` FOREIGN KEY (`ST_Id`) REFERENCES `SubjectType` (`ST_Id`),
  CONSTRAINT `fk_ProtofactStore_5` FOREIGN KEY (`OT_Id`) REFERENCES `ObjectType` (`OT_Id`),
  CONSTRAINT `fk_ProtofactStore_6` FOREIGN KEY (`GM_Id`) REFERENCES `GraphMaster` (`GM_Id`),
  CONSTRAINT `fk_ProtofactStore_7` FOREIGN KEY (`PPT_Id`) REFERENCES `ProtofactPurposeType` (`PPT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `FolderType`
--

DROP TABLE IF EXISTS `FolderType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FolderType` (
  `FT_Id` bigint NOT NULL AUTO_INCREMENT,
  `FT_Name` varchar(255) NOT NULL,
  `FT_Code` varchar(255) NOT NULL,
  `FT_ShortDescription` varchar(255) DEFAULT NULL,
  `FT_LongDescription` varchar(255) DEFAULT NULL,
  `FT_IconPath` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`FT_Id`),
  UNIQUE KEY `FT_Id_UNIQUE` (`FT_Id`),
  UNIQUE KEY `FolderTypecol_UNIQUE` (`FT_Name`),
  UNIQUE KEY `FT_Code_UNIQUE` (`FT_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `FactStore`
--

DROP TABLE IF EXISTS `FactStore`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FactStore` (
  `FS_Id` bigint NOT NULL AUTO_INCREMENT,
  `FS_Subject` bigint NOT NULL,
  `PM_Id` bigint NOT NULL,
  `FS_Object` bigint NOT NULL,
  `ST_Id` bigint DEFAULT NULL,
  `OT_Id` bigint DEFAULT NULL,
  `FS_More_Info` text,
  `FS_Status` smallint DEFAULT NULL,
  `Root_FS_Id` bigint DEFAULT '-1',
  `GM_Id` bigint DEFAULT NULL,
  `PS_Id` bigint NOT NULL,
  UNIQUE KEY `FS_Id_UNIQUE` (`FS_Id`),
  KEY `fk_FactStore_2_idx` (`PM_Id`),
  KEY `fk_FactStore_3_idx` (`FS_Object`),
  KEY `fk_FactStore_4_idx` (`ST_Id`),
  KEY `fk_FactStore_5_idx` (`OT_Id`),
  KEY `fk_FactStore_6_idx` (`GM_Id`),
  KEY `fk_FactStore_7_idx` (`PS_Id`),
  CONSTRAINT `fk_FactStore_2` FOREIGN KEY (`PM_Id`) REFERENCES `PredicateMaster` (`PM_Id`),
  CONSTRAINT `fk_FactStore_3` FOREIGN KEY (`FS_Object`) REFERENCES `ConceptMaster` (`CM_Id`),
  CONSTRAINT `fk_FactStore_4` FOREIGN KEY (`ST_Id`) REFERENCES `SubjectType` (`ST_Id`),
  CONSTRAINT `fk_FactStore_5` FOREIGN KEY (`OT_Id`) REFERENCES `ObjectType` (`OT_Id`),
  CONSTRAINT `fk_FactStore_6` FOREIGN KEY (`GM_Id`) REFERENCES `GraphMaster` (`GM_Id`),
  CONSTRAINT `fk_FactStore_7` FOREIGN KEY (`PS_Id`) REFERENCES `ProtofactStore` (`PS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `ProtofactLambda`
--

DROP TABLE IF EXISTS `ProtofactLambda`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProtofactLambda` (
  `PL_Id` bigint NOT NULL AUTO_INCREMENT,
  `Lambda_CVC` varchar(255) NOT NULL,
  `PS_Id` bigint NOT NULL,
  `FL_Order` bigint NOT NULL,
  PRIMARY KEY (`PL_Id`),
  UNIQUE KEY `PL_Id_UNIQUE` (`PL_Id`),
  KEY `fk_ProtofactLambda_1_idx` (`PS_Id`),
  CONSTRAINT `fk_ProtofactLambda_1` FOREIGN KEY (`PS_Id`) REFERENCES `ProtofactStore` (`PS_Id`) ON UPDATE CASCADE ON DELETE CASCADE 
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `SegmentMaster`
--

DROP TABLE IF EXISTS `SegmentMaster`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SegmentMaster` (
  `SM_ID` int NOT NULL AUTO_INCREMENT,
  `SM_Segment_Name` varchar(255) DEFAULT NULL,
  `SM_OSS_SCK` varchar(255) DEFAULT NULL,
  `SM_Vector_ID` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`SM_ID`),
  UNIQUE KEY `Segment_UNIQUE` (`SM_ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `TopicType`
--

DROP TABLE IF EXISTS `TopicType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TopicType` (
  `TT_Id` bigint NOT NULL AUTO_INCREMENT,
  `TT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`TT_Id`),
  UNIQUE KEY `TT_Id_UNIQUE` (`TT_Id`),
  UNIQUE KEY `TT_Name_UNIQUE` (`TT_Name`),
  KEY `TT_Name_Index` (`TT_Name`),
  KEY `TT_Id_Index` (`TT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


--
-- Table structure for table `TopicPurpose`
--

DROP TABLE IF EXISTS `TopicPurpose`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TopicPurpose` (
  `TP_Id` bigint NOT NULL AUTO_INCREMENT,
  `TP_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`TP_Id`),
  UNIQUE KEY `TP_Name_UNIQUE` (`TP_Name`),
  UNIQUE KEY `TP_Id_UNIQUE` (`TP_Id`),
  KEY `TP_Id_Index` (`TP_Id`),
  KEY `TP_Name_Index` (`TP_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;


--
-- Table structure for table `Topic`
--

DROP TABLE IF EXISTS `Topic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Topic` (
  `T_Id` bigint NOT NULL AUTO_INCREMENT,
  `T_Name` varchar(255) NOT NULL,
  `TT_Id` bigint NOT NULL,
  `TP_Id` bigint NOT NULL,
  `CM_Id` bigint NOT NULL,
  PRIMARY KEY (`T_Id`),
  UNIQUE KEY `T_Id_UNIQUE` (`T_Id`),
  UNIQUE KEY `T_Name_UNIQUE` (`T_Name`),
  UNIQUE KEY `CM_Id_UNIQUE` (`CM_Id`),
  KEY `CM_Id_Index` (`CM_Id`),
  KEY `T_Name_Index` (`T_Name`),
  KEY `TT_Id_Index` (`TT_Id`),
  KEY `TP_Id_Index` (`TP_Id`),
  CONSTRAINT `fk_Topic_1` FOREIGN KEY (`CM_Id`) REFERENCES `ConceptMaster` (`CM_Id`),
  CONSTRAINT `fk_Topic_2` FOREIGN KEY (`TT_Id`) REFERENCES `TopicType` (`TT_Id`),
  CONSTRAINT `fk_Topic_3` FOREIGN KEY (`TP_Id`) REFERENCES `TopicPurpose` (`TP_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TopicReference`
--

DROP TABLE IF EXISTS `TopicReference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TopicReference` (
  `TR_Id` bigint NOT NULL AUTO_INCREMENT,
  `TR_Topic_Id` bigint NOT NULL,
  `TR_Reference_Id` bigint NOT NULL,
  `TR_User_Id` bigint NOT NULL,
  PRIMARY KEY (`TR_Id`),
  UNIQUE KEY `TR_Id_UNIQUE` (`TR_Id`),
  CONSTRAINT `fk_TopicReference_1` FOREIGN KEY (`TR_Topic_Id`) REFERENCES `Topic` (`T_Id`),
  CONSTRAINT `fk_TopicReference_2` FOREIGN KEY (`TR_Reference_Id`) REFERENCES `Topic` (`T_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ProjectType`
--

DROP TABLE IF EXISTS `ProjectType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProjectType` (
  `PRT_Id` bigint NOT NULL AUTO_INCREMENT,
  `PRT_Name` varchar(255) NOT NULL,
  `PRT_Code` varchar(255) NOT NULL,
  `FN_Id` bigint NOT NULL DEFAULT '-1',
  `PRT_Properties` longblob,
  `PRT_DocumentProperties` longblob,
  `PRT_ShortDescription` varchar(255) DEFAULT NULL,
  `PRT_LongDescription` varchar(255) DEFAULT NULL,
  `PRT_IconPath` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PRT_Id`),
  UNIQUE KEY `PRT_Id_UNIQUE` (`PRT_Id`),
  UNIQUE KEY `PRT_Name_UNIQUE` (`PRT_Name`),
  UNIQUE KEY `PRT_Code_UNIQUE` (`PRT_Code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `FolderProject`
--

DROP TABLE IF EXISTS `FolderProject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FolderProject` (
  `FP_Id` bigint NOT NULL AUTO_INCREMENT,
  `QFS_Id` bigint NOT NULL,
  `PRT_Id` bigint NOT NULL,
  `FP_Properties` longblob,
  PRIMARY KEY (`FP_Id`),
  UNIQUE KEY `FP_Id_UNIQUE` (`FP_Id`),
  UNIQUE KEY `QFS_Id_UNIQUE` (`QFS_Id`),
  KEY `fk_FolderProject_1_idx` (`PRT_Id`),
  CONSTRAINT `fk_FolderProject_1` FOREIGN KEY (`PRT_Id`) REFERENCES `ProjectType` (`PRT_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ProjectTypeFolderStructure`
--

DROP TABLE IF EXISTS `ProjectTypeFolderStructure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProjectTypeFolderStructure` (
  `PRTFS_Id` bigint NOT NULL AUTO_INCREMENT,
  `PRTFS_Parent_Id` bigint NOT NULL DEFAULT '-1',
  `PRTFS_Name` varchar(255) NOT NULL,
  `PRTFS_Path` varchar(255) NOT NULL,
  `PRT_Id` bigint NOT NULL,
  `DT_Id` bigint NOT NULL,
  PRIMARY KEY (`PRTFS_Id`),
  UNIQUE KEY `PRTFS_Id_UNIQUE` (`PRTFS_Id`),
  KEY `fk_ProjectTypeFolderStructure_1_idx` (`PRT_Id`),
  KEY `fk_ProjectTypeFolderStructure_2_idx` (`DT_Id`),
  CONSTRAINT `fk_ProjectTypeFolderStructure_1` FOREIGN KEY (`PRT_Id`) REFERENCES `ProjectType` (`PRT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ProjectTypeFolderStructure_2` FOREIGN KEY (`DT_Id`) REFERENCES `DocumentType` (`DT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ProjectTypeReference`
--

DROP TABLE IF EXISTS `ProjectTypeReference`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProjectTypeReference` (
  `PRTR_Id` bigint NOT NULL AUTO_INCREMENT,
  `PRTR_Reference_Id` bigint NOT NULL,
  `PRT_Id` bigint NOT NULL,
  PRIMARY KEY (`PRTR_Id`),
  UNIQUE KEY `PRTR_Id_UNIQUE` (`PRTR_Id`),
  KEY `fk_ProjectTypeReference_1_idx` (`PRT_Id`),
  KEY `fk_ProjectTypeReference_2_idx` (`PRTR_Reference_Id`),
  CONSTRAINT `fk_ProjectTypeReference_1` FOREIGN KEY (`PRT_Id`) REFERENCES `ProjectType` (`PRT_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ProjectTypeReference_2` FOREIGN KEY (`PRTR_Reference_Id`) REFERENCES `Topic` (`T_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ProjectDocument`
--

DROP TABLE IF EXISTS `ProjectDocument`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProjectDocument` (
  `PD_Id` bigint NOT NULL AUTO_INCREMENT,
  `FP_Id` bigint NOT NULL,
  `QDO_Id` bigint NOT NULL,
  `PD_Properties` longblob,
  PRIMARY KEY (`PD_Id`),
  UNIQUE KEY `PD_Id_UNIQUE` (`PD_Id`),
  KEY `fk_ProjectDocument_1_idx` (`FP_Id`),
  CONSTRAINT `fk_ProjectDocument_1` FOREIGN KEY (`FP_Id`) REFERENCES `FolderProject` (`FP_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ProjectCustomAction`
--

DROP TABLE IF EXISTS `ProjectCustomAction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProjectCustomAction` (
  `PCA_Id` bigint NOT NULL AUTO_INCREMENT,
  `FP_Id` bigint NOT NULL,
  `CA_Id` bigint NOT NULL,
  `PCA_Properties` longblob,
  PRIMARY KEY (`PCA_Id`),
  UNIQUE KEY `PCA_Id_UNIQUE` (`PCA_Id`),
  KEY `fk_ProjectCustomAction_1_idx` (`FP_Id`),
  CONSTRAINT `fk_ProjectCustomAction_1` FOREIGN KEY (`FP_Id`) REFERENCES `FolderProject` (`FP_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Dumping routines for database
--

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `CreateProtofact`(
    IN subject_name VARCHAR(255),
    IN predicate_name VARCHAR(255),	
    IN object_name VARCHAR(255),
    IN lambda_name VARCHAR(255),
    IN purpose INT,
    IN predicate_property VARCHAR(255),
    IN concept_class_id BIGINT,
    IN concept_type_id BIGINT,
    IN lambda_order INT
)
BEGIN
	DECLARE subject_id BIGINT;
    DECLARE object_id BIGINT;
    DECLARE predicate_id BIGINT;
    DECLARE protofact_id BIGINT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during insert';
    END;

    START TRANSACTION;

    -- Check for existing ConceptMaster entries and retrieve IDs
    SELECT CM_Id INTO subject_id FROM ConceptMaster
    WHERE CM_ConceptName = subject_name;

    IF subject_id IS NULL THEN
        INSERT INTO ConceptMaster (CM_ConceptName, CT_Id, CC_Id, CM_SegmentId)
        VALUES (subject_name, concept_type_id, concept_class_id, -1);
        SET subject_id = LAST_INSERT_ID();
    END IF;

    SELECT CM_Id INTO object_id FROM ConceptMaster
    WHERE CM_ConceptName = object_name;

    IF object_id IS NULL THEN
        INSERT INTO ConceptMaster (CM_ConceptName, CT_Id, CC_Id, CM_SegmentId)
        VALUES (object_name, concept_type_id, concept_class_id, -1);
        SET object_id = LAST_INSERT_ID();
    END IF;

    -- Check for existing PredicateMaster entry and retrieve ID
    SELECT PM_Id INTO predicate_id FROM PredicateMaster
    WHERE PM_PredicateName = predicate_name;

    IF predicate_id IS NULL THEN
        INSERT INTO PredicateMaster (PM_PredicateName, PT_Id, PM_SemanticPredicateProperty)
        VALUES (predicate_name, IF(purpose = 1, 1, 2), IF(purpose = 1, predicate_property, NULL));
        SET predicate_id = LAST_INSERT_ID();
    END IF;

    -- Rest of the procedure remains the same

    -- Check for existing ProtofactStore entry
    IF NOT EXISTS (
        SELECT 1 FROM ProtofactStore
        WHERE PS_Subject = subject_id AND PM_Id = predicate_id AND FS_Object = object_id
    ) THEN
        -- Insert into ProtofactStore
        INSERT INTO ProtofactStore (PS_Subject, PM_Id, FS_Object, ST_Id, OT_Id, PPT_Id)
        VALUES (subject_id, predicate_id, object_id, 1, 1, purpose);
        SET protofact_id = LAST_INSERT_ID();

        -- Insert into ProtofactLambda
        INSERT INTO ProtofactLambda (Lambda_CVC, PS_Id, FL_Order)
        VALUES (lambda_name, protofact_id, IF(lambda_order > 0, lambda_order, 1));
    END IF;

    COMMIT;

    SELECT 'Insert successful';
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `DeleteKnowledgeData`(
    IN p_sm_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during Knowledge data delete' AS "RESULT";
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Step 7: Knowledge Database
    -- Delete from Factstore
    -- DELETE FROM FactStore WHERE FS_Object = (SELECT CM_Id FROM ConceptMaster WHERE CM_ConceptName = (SELECT SM_Segment_Name FROM SegmentMaster WHERE SM_Id = p_sm_id)) OR FS_Subject = (SELECT CM_Id FROM ConceptMaster WHERE CM_ConceptName = (SELECT SM_Segment_Name FROM SegmentMaster WHERE SM_Id = p_sm_id));
    DELETE FROM FactStore
    WHERE 
        FS_Object = (
            SELECT CM_Id 
            FROM ConceptMaster 
            WHERE CM_ConceptName = (
                SELECT SM_Segment_Name 
                FROM SegmentMaster 
                WHERE SM_Id = p_sm_id
            )
        ) 
        OR FS_Subject = (
            SELECT CM_Id 
            FROM ConceptMaster 
            WHERE CM_ConceptName = (
                SELECT SM_Segment_Name 
                FROM SegmentMaster 
                WHERE SM_Id = p_sm_id
            )
        );

    -- Delete from ConceptMaster
    DELETE FROM ConceptMaster 
    WHERE CM_ConceptName = (SELECT SM_Segment_Name FROM SegmentMaster WHERE SM_Id = p_sm_id);

    -- Delete from SegmentMaster
    DELETE FROM SegmentMaster WHERE SM_Id = p_sm_id;


    COMMIT;

    SELECT 'Delete Knowledge data successful' AS "RESULT";
END ;;
DELIMITER ;


DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetDocumentName`(IN otherConceptName VARCHAR(255))
BEGIN
    DECLARE otherConceptId INT;
    DECLARE predicateId INT;
    
    -- Get the ConceptMaster ID for the provided 'Other' concept name
SELECT 
    CM_Id
INTO otherConceptId FROM
    Knowledge.ConceptMaster
WHERE
    CM_ConceptName = otherConceptName
        AND CT_Id = 4;
    
    -- Get the PredicateMaster ID for 'hasTypeOf'
SELECT 
    PM_Id
INTO predicateId FROM
    Knowledge.PredicateMaster
WHERE
    PM_PredicateName = 'hasType';
    
    -- Select ConceptMaster CM_ConceptName based on the provided conditions
SELECT 
    CM_ConceptName
FROM
    Knowledge.ConceptMaster
WHERE
    CM_Id IN (SELECT 
            FS_Subject
        FROM
            Knowledge.FactStore
        WHERE
            FS_Object = otherConceptId
                AND PM_Id = predicateId);
    
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetFilteredprotoFacts`(IN subject_id INTEGER, IN predicate_id INTEGER, IN object_id INTEGER)
BEGIN
    -- Query with filtering on subject_id, predicate_id, and object_id
    IF subject_id <> 0 AND predicate_id <> 0 AND object_id <> 0 THEN
        SELECT CM_Subject.CM_ConceptName AS Subject_ConceptName,
               PM.PM_PredicateName AS PredicateName,
               CM_Object.CM_ConceptName AS Object_ConceptName,
               PS.*
        FROM Knowledge.ProtofactStore PS 
        JOIN Knowledge.ConceptMaster CM_Subject ON CM_Subject.CM_Id = PS.PS_Subject 
        JOIN Knowledge.PredicateMaster PM ON PM.PM_Id = PS.PM_Id
        JOIN Knowledge.ConceptMaster CM_Object ON CM_Object.CM_Id = PS.FS_Object
        WHERE PS.PS_Subject = subject_id AND PS.PM_Id = predicate_id AND PS.FS_Object = object_id;
    
    -- Query with filtering on subject_id and predicate_id
    ELSEIF subject_id <> 0 AND predicate_id <> 0 THEN
        SELECT CM_Subject.CM_ConceptName AS Subject_ConceptName,
               PM.PM_PredicateName AS PredicateName,
               CM_Object.CM_ConceptName AS Object_ConceptName,
               PS.*
        FROM Knowledge.ProtofactStore PS 
        JOIN Knowledge.ConceptMaster CM_Subject ON CM_Subject.CM_Id = PS.PS_Subject 
        JOIN Knowledge.PredicateMaster PM ON PM.PM_Id = PS.PM_Id
        JOIN Knowledge.ConceptMaster CM_Object ON CM_Object.CM_Id = PS.FS_Object
        WHERE PS.PS_Subject = subject_id AND PS.PM_Id = predicate_id;
    
    -- Query with filtering on subject_id and object_id
    ELSEIF subject_id <> 0 AND object_id <> 0 THEN
        SELECT CM_Subject.CM_ConceptName AS Subject_ConceptName,
               PM.PM_PredicateName AS PredicateName,
               CM_Object.CM_ConceptName AS Object_ConceptName,
               PS.*
        FROM Knowledge.ProtofactStore PS 
        JOIN Knowledge.ConceptMaster CM_Subject ON CM_Subject.CM_Id = PS.PS_Subject 
        JOIN Knowledge.PredicateMaster PM ON PM.PM_Id = PS.PM_Id
        JOIN Knowledge.ConceptMaster CM_Object ON CM_Object.CM_Id = PS.FS_Object
        WHERE PS.PS_Subject = subject_id AND PS.FS_Object = object_id;
    
    -- Query with filtering on predicate_id and object_id
    ELSEIF predicate_id <> 0 AND object_id <> 0 THEN
        SELECT CM_Subject.CM_ConceptName AS Subject_ConceptName,
               PM.PM_PredicateName AS PredicateName,
               CM_Object.CM_ConceptName AS Object_ConceptName,
               PS.*
        FROM Knowledge.ProtofactStore PS 
        JOIN Knowledge.ConceptMaster CM_Subject ON CM_Subject.CM_Id = PS.PS_Subject 
        JOIN Knowledge.PredicateMaster PM ON PM.PM_Id = PS.PM_Id
        JOIN Knowledge.ConceptMaster CM_Object ON CM_Object.CM_Id = PS.FS_Object
        WHERE PS.PM_Id = predicate_id AND PS.FS_Object = object_id;
    
    -- Query without filtering
    ELSE
        SELECT CM_Subject.CM_ConceptName AS Subject_ConceptName,
               PM.PM_PredicateName AS PredicateName,
               CM_Object.CM_ConceptName AS Object_ConceptName,
               PS.*
        FROM Knowledge.ProtofactStore PS 
        JOIN Knowledge.ConceptMaster CM_Subject ON CM_Subject.CM_Id = PS.PS_Subject 
        JOIN Knowledge.PredicateMaster PM ON PM.PM_Id = PS.PM_Id
        JOIN Knowledge.ConceptMaster CM_Object ON CM_Object.CM_Id = PS.FS_Object;
    END IF;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetTopicIdUsingDataObjectUuidAndConceptTypeName`(
    IN data_object_uuid VARCHAR(255),
    IN concept_type_name VARCHAR(255)
)
BEGIN
    SELECT T.T_Id
    FROM Topic T
    INNER JOIN ConceptMaster CM ON T.CM_Id = CM.CM_Id
    INNER JOIN ConceptType CT ON CM.CT_Id = CT.CT_Id
    WHERE CM.CM_ConceptName = data_object_uuid
    AND CT.CT_Name = concept_type_name;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetReferences`(
  IN root_folder_id VARCHAR(255),
  IN organization_name VARCHAR(255),
  IN auth_server_schema VARCHAR(255),
  IN knowledge_schema VARCHAR(255),
  IN queryfic_schema VARCHAR(255)
)
BEGIN
    DECLARE user_list VARCHAR(255);
    
    -- Debug: Print the input parameters
    SELECT root_folder_id, organization_name, auth_server_schema, knowledge_schema, queryfic_schema;
    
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

    -- Debug: Print the user_list
    SELECT user_list;

    -- Perform the final query to get the required data using the input schema names
    SET @final_query = CONCAT(
      'SELECT ',
         'TopicType.TT_Name AS TopicType, ',
         'QFolderStructure.QFS_Name AS FolderName, ',
         'QFolderStructure.QFS_Hashed_Path AS FolderHashedId, ',
         'QDataObject.QDO_DocumentTitle AS DataObjectTitle, ',
         'QDataObject.QDO_DataObjectUUID AS DataObjectId ',
      'FROM ', knowledge_schema, '.TopicReference AS TopicReference ',
      'LEFT JOIN ', knowledge_schema, '.Topic AS Topic ON Topic.T_Id = TopicReference.TR_Topic_Id ',
      'LEFT JOIN ', knowledge_schema, '.Topic AS Topic2 ON Topic2.T_Id = TopicReference.TR_Reference_Id ',
      'LEFT JOIN ', knowledge_schema, '.TopicType AS TopicType ON Topic2.TT_Id = TopicType.TT_Id ',
      'LEFT JOIN ', queryfic_schema, '.QFolderStructure AS QFolderStructure ON QFolderStructure.QFS_Hashed_Path = Topic2.T_Name ',
      'LEFT JOIN ', queryfic_schema, '.QDataObject AS QDataObject ON QDataObject.QDO_DataObjectUUID = Topic2.T_Name ',
      'WHERE Topic.T_Name = ? AND FIND_IN_SET(TopicReference.TR_User_Id, ?)
      AND (
	  (TopicType.TT_Name = ''DataObject'' AND QDataObject.QDO_DataObjectUUID IS NOT NULL) 
      OR 
      (TopicType.TT_Name = ''Folder'' AND QFolderStructure.QFS_Hashed_Path IS NOT NULL)
	  )');

    -- Debug: Print the final query
    SELECT @final_query;

    PREPARE stmt2 FROM @final_query;
    SET @root_folder_id = root_folder_id;
    EXECUTE stmt2 USING @root_folder_id, @user_list;
    DEALLOCATE PREPARE stmt2;
    
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetProjectTypeOfFolder`(
    IN knowledge_schema VARCHAR(255),
    IN queryfic_schema VARCHAR(255),
    IN folder_hashed_path VARCHAR(255)
)
BEGIN
    SET @sql = CONCAT('SELECT
				qfs.QFS_Id,
                qfs.QFS_Hashed_Path,
                pt.PRT_Name
                FROM ', knowledge_schema ,'.FolderProject fp
                LEFT JOIN ', knowledge_schema ,'.ProjectType pt ON fp.PRT_Id = pt.PRT_Id
                LEFT JOIN ', queryfic_schema ,'.QFolderStructure qfs ON fp.QFS_Id = qfs.QFS_Id
                WHERE qfs.QFS_Hashed_Path = ?');

	PREPARE stmt FROM @sql;
    SET @folder_hashed_path = folder_hashed_path;
    EXECUTE stmt USING @folder_hashed_path;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetProjectTypesForUserUsingUserId`(
    IN knowledge_schema VARCHAR(255),
    IN auth_server_schema VARCHAR(255),
    IN user_id VARCHAR(255)
)
BEGIN
    SET @sql = CONCAT('SELECT
				PRT.PRT_Id,
                PRT.PRT_Name,
                PRT.PRT_Code
                FROM ', knowledge_schema ,'.ProjectType PRT
                LEFT JOIN ', auth_server_schema ,'.RoleFunctions RF ON PRT.FN_Id = RF.F_Id
                LEFT JOIN ', auth_server_schema ,'.UserRole UR ON RF.RH_Id = UR.RH_Id
                LEFT JOIN ', auth_server_schema ,'.User U ON UR.UH_Id = U.UH_Id
                WHERE U.UH_Id = ?');

	PREPARE stmt FROM @sql;
    SET @user_id = user_id;
    EXECUTE stmt USING @user_id;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetProjectTypeReferenceData`(
    IN knowledge_schema VARCHAR(255),
    IN queryfic_schema VARCHAR(255),
    IN project_type VARCHAR(255)
)
BEGIN
    SET @sql = CONCAT('SELECT
				prt.PRT_Id,
                prt.PRT_Name,
                qda.QDO_DataObjectUUID,
                qda.QDO_DocumentTitle,
                dt.DT_Name,
                qfs.QFS_Hashed_Path,
                qfs.QFS_Name,
                ft.FT_Name
                FROM ', knowledge_schema ,'.ProjectType prt
                LEFT JOIN ', knowledge_schema ,'.ProjectTypeReference ptr ON prt.PRT_Id = ptr.PRT_Id
                LEFT JOIN ', knowledge_schema ,'.Topic t ON ptr.PRTR_Reference_Id = t.T_Id
                LEFT JOIN ', queryfic_schema ,'.QDataObject qda ON t.T_Name = qda.QDO_DataObjectUUID
                LEFT JOIN ', knowledge_schema ,'.DocumentType dt ON qda.DT_Id = dt.DT_Id
                LEFT JOIN ', queryfic_schema ,'.QFolderStructure qfs ON t.T_Name = qfs.QFS_Hashed_Path
                LEFT JOIN ', knowledge_schema ,'.FolderType ft ON qfs.FT_Id = ft.FT_Id
                WHERE prt.PRT_Name = ?');

	PREPARE stmt FROM @sql;
    SET @project_type = project_type;
    EXECUTE stmt USING @project_type;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetProjectCustomAction`(
    IN knowledge_schema VARCHAR(255),
    IN queryfic_schema VARCHAR(255),
    IN custom_function_schema VARCHAR(255),
    IN auth_server_schema VARCHAr(255),
    IN folder_hashed_path VARCHAR(255),
    IN user_id BIGINT
)
BEGIN
    SET @sql = CONCAT('SELECT
				DISTINCT(ca.CA_Id),
                ca.CA_Name,
                cf.CF_Name,
                pca.PCA_Properties,
                fun.FN_Name
                FROM ', knowledge_schema ,'.ProjectCustomAction pca
                LEFT JOIN ', knowledge_schema ,'.FolderProject fp ON pca.FP_Id = fp.FP_Id
                LEFT JOIN ', queryfic_schema ,'.QFolderStructure qfs ON fp.QFS_Id = qfs.QFS_Id
                LEFT JOIN ', custom_function_schema ,'.CustomAction ca ON pca.CA_Id = ca.CA_Id
                LEFT JOIN ', custom_function_schema,'.CustomFunction cf ON ca.CF_Id = cf.CF_Id
                LEFT JOIN ', auth_server_schema ,'.Functions fun ON ca.FN_Id = fun.FN_Id
                LEFT JOIN ',auth_server_schema,'.RoleFunctions rf ON fun.FN_Id = rf.F_Id
                LEFT JOIN ',auth_server_schema,'.UserRole ur ON rf.RH_Id = ur.RH_Id
                WHERE qfs.QFS_Hashed_Path = ? AND ur.UH_Id = ?
                ORDER BY ca.CA_Id ASC');

	PREPARE stmt FROM @sql;
    SET @folder_hashed_path = folder_hashed_path;
    SET @user_id = user_id;
    EXECUTE stmt USING @folder_hashed_path, @user_id;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetFolderProjectTypeFolderStructureDetails`(
    IN folder_hashed_path VARCHAR(255),
    IN knowledge_schema VARCHAR(255),
    IN queryfic_schema VARCHAR(255)
)
BEGIN
    SET @sql = CONCAT('SELECT
				        PT.*,
                PTFS.PRTFS_Parent_Id,
                PTFS.PRTFS_Name,
                PTFS.PRTFS_Path,
                PTFS.DT_Id,
                DT.DT_Name
                FROM ', queryfic_schema ,'.QFolderStructure AS QFS 
                JOIN ', knowledge_schema ,'.FolderProject AS FP ON FP.QFS_Id = QFS.QFS_Id 
                JOIN ', knowledge_schema ,'.ProjectType AS PT ON PT.PRT_Id = FP.PRT_Id
                JOIN ', knowledge_schema ,'.ProjectTypeFolderStructure AS PTFS ON PTFS.PRT_Id = PT.PRT_Id
                JOIN ', knowledge_schema,'.DocumentType AS DT ON DT.DT_Id = PTFS.DT_Id
                WHERE QFS.QFS_Hashed_Path=?');

	PREPARE stmt FROM @sql;
	SET @folder_hashed_path = folder_hashed_path;
	EXECUTE stmt USING @folder_hashed_path;
	DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentVariableForHCC`( IN QDataObjectUUID VARCHAR(255))
BEGIN
	DECLARE topic_id BIGINT;
    DECLARE content_type_id BIGINT;

    /* Step 1: Get T_ID using QDataObjectUUID */
    SELECT T_Id
    INTO topic_id
    FROM Knowledge.Topic
    WHERE T_Name = QDataObjectUUID;

    /* Step 2: Get CT_ID for sop_hygiene_check */
    SELECT CT_ID
    INTO content_type_id
    FROM Content.ContentType
    WHERE CT_Name = 'sop_hygiene_check_correction_report';

    /* Step 3–6: Final result using multiple C_IDs */
    SELECT DISTINCT
        CV.CV_Name
    FROM Content.TopicContent TC
    INNER JOIN Content.Content C
        ON TC.C_ID = C.C_ID
    INNER JOIN Content.ContentVariable CV
        ON C.C_ID = CV.C_ID
    WHERE TC.T_Id = topic_id
      AND C.CT_Id = content_type_id;
END;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetContentVariableUsingDataObjectUuid`( IN p_QDataObjectUUID VARCHAR(255))
BEGIN
	DECLARE topic_id BIGINT;
    DECLARE content_type_id BIGINT;

    /* Step 1: Get T_ID using QDataObjectUUID */
    SELECT T_Id
    INTO topic_id
    FROM Knowledge.Topic
    WHERE T_Name = p_QDataObjectUUID;

    /* Step 2: Get CT_ID for sop_hygiene_check */
    SELECT CT_ID
    INTO content_type_id
    FROM Content.ContentType
    WHERE CT_Name = 'sop_hygiene_check';

    /* Step 3–6: Final result using multiple C_IDs */
    SELECT DISTINCT
        CV.CV_Name
    FROM Content.TopicContent TC
    INNER JOIN Content.Content C
        ON TC.C_ID = C.C_ID
    INNER JOIN Content.ContentVariable CV
        ON C.C_ID = CV.C_ID
    WHERE TC.T_Id = topic_id
      AND C.CT_Id = content_type_id;
END;;
DELIMITER ;