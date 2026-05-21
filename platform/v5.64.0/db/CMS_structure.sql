-- MASTER TABLES

--
-- Table structure for table `AgentType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `AgentType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AgentType` (
  `AT_Id` int NOT NULL,
  `AT_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`AT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ComponentType`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ComponentType`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ComponentType` (
  `CPT_Id` int NOT NULL,
  `CPT_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`CPT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


-- TEMPLATE TABLES

--
-- Table structure for table `Agent`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Agent`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Agent` (
  `A_Id` bigint NOT NULL AUTO_INCREMENT,
  `AT_Id` int DEFAULT NULL,
  `WTM_Id` varchar(255) DEFAULT NULL,
  `A_Version` varchar(255) DEFAULT NULL,
  `A_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`A_Id`),
  UNIQUE KEY `A_Id_UNIQUE` (`A_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Component`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `Component`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Component` (
  `C_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_SourceRepoName` varchar(255) DEFAULT NULL,
  `C_Name` varchar(255) DEFAULT NULL,
  `CPT_Id` int DEFAULT NULL,
  `CM_Parameters` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`C_Id`),
  UNIQUE KEY `C_Id_UNIQUE` (`C_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ComponentVersion`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ComponentVersion`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ComponentVersion` (
  `CV_Id` bigint NOT NULL AUTO_INCREMENT,
  `C_Id` bigint DEFAULT NULL,
  `CV_Code` varchar(255) DEFAULT NULL,
  `CV_SourceRepoName` varchar(255) DEFAULT NULL,
  `CV_KSL` text,
  `CV_Version` varchar(255) DEFAULT NULL,
  `CV_DeployableLink` varchar(255) DEFAULT NULL,
  `CV_InvocationURL` varchar(255) DEFAULT NULL,
  `CV_Manifest` text,
  `CV_Parameters` text,
  PRIMARY KEY (`CV_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ComponentVersionAgent`
--
set FOREIGN_KEY_CHECKS=0;
DROP TABLE IF EXISTS `ComponentVersionAgent`;
set FOREIGN_KEY_CHECKS=1;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ComponentVersionAgent` (
  `CVA_Id` bigint NOT NULL AUTO_INCREMENT,
  `CV_Id` bigint DEFAULT NULL,
  `A_Id` bigint DEFAULT NULL,
  PRIMARY KEY (`CVA_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
