-- MySQL dump 10.13  Distrib 8.0.23, for Linux (x86_64)
--
-- Host: 10.10.1.53    Database: AuthServer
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
-- Dumping data for table `BusinessUsecase`
--

LOCK TABLES `BusinessUsecase` WRITE;
/*!40000 ALTER TABLE `BusinessUsecase` DISABLE KEYS */;
INSERT INTO `BusinessUsecase` VALUES (1,'GenericBusinessUsecase');
/*!40000 ALTER TABLE `BusinessUsecase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `Functions`
--

LOCK TABLES `Functions` WRITE;
/*!40000 ALTER TABLE `Functions` DISABLE KEYS */;
INSERT INTO `Functions`(`FN_Name`, `BU_Id`) VALUES ('UserCreationFunction',1),('ForgetPasswordFunction',1),('ResetPasswordFunction',1),('AuthServerAdmin',1),('Upload_File_For_RAG',1),('Question_And_Answer',1), ('Upload_Financial_Document',1), ('ThinkGhar_Paid_Report_QA',1), ('Analyse_Contract',1);
/*!40000 ALTER TABLE `Functions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `Organization`
--

LOCK TABLES `Organization` WRITE;
/*!40000 ALTER TABLE `Organization` DISABLE KEYS */;
INSERT INTO `Organization` VALUES (1,'Cere Labs','CL',1,'contact@cerelabs.com',1,'dtect-studio');
/*!40000 ALTER TABLE `Organization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `OrganizationBusinessUsecase`
--

LOCK TABLES `OrganizationBusinessUsecase` WRITE;
/*!40000 ALTER TABLE `OrganizationBusinessUsecase` DISABLE KEYS */;
INSERT INTO `OrganizationBusinessUsecase` VALUES (1,1,1);
/*!40000 ALTER TABLE `OrganizationBusinessUsecase` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `OrganizationType`
--

LOCK TABLES `OrganizationType` WRITE;
/*!40000 ALTER TABLE `OrganizationType` DISABLE KEYS */;
INSERT INTO `OrganizationType` VALUES (3,'Consumer'),(2,'CurationPartner'),(1,'Self');
/*!40000 ALTER TABLE `OrganizationType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `RegistrationType`
--

LOCK TABLES `RegistrationType` WRITE;
/*!40000 ALTER TABLE `RegistrationType` DISABLE KEYS */;
INSERT INTO `RegistrationType` VALUES (1,'Queryfic',1),(2,'Gmail',0),(3,'Microsoft',0);
/*!40000 ALTER TABLE `RegistrationType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `Role`
--

LOCK TABLES `Role` WRITE;
/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
INSERT INTO `Role` VALUES (1,'Admin',1,0),(2,'Demo',1,0),(3,'AuthAdmin',1,0),(4,'Client',1,1);
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `RoleFunctions`
--

/*!40000 ALTER TABLE `RoleFunctions` DISABLE KEYS */;
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="UserCreationFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ForgetPasswordFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ResetPasswordFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Upload_File_For_RAG")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Question_And_Answer")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Upload_Financial_Document")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Admin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ThinkGhar_Paid_Report_QA")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="UserCreationFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ForgetPasswordFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ResetPasswordFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Upload_File_For_RAG")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Question_And_Answer")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Upload_Financial_Document")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Demo"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ThinkGhar_Paid_Report_QA")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="UserCreationFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ForgetPasswordFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ResetPasswordFunction")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Upload_File_For_RAG")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Question_And_Answer")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="Upload_Financial_Document")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="Client"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="ThinkGhar_Paid_Report_QA")),
((SELECT RH_Id FROM `Role` WHERE RH_RoleName="AuthAdmin"), (SELECT FN_Id FROM `Functions` WHERE FN_Name="AuthServerAdmin"));
/*!40000 ALTER TABLE `RoleFunctions` ENABLE KEYS */;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
INSERT INTO `User` VALUES (1,'DtectAdmin','DtectAdmin','queryfic.admin','$2b$12$Z5svHgVZd/cpReCbmldis.BNYiSPAoUTcURiRRASTf0oWAYG9lMGu','0001-01-01 00:00:00','2025-01-01 00:00:00',1,'cerelabs',1,'support@cerelabs.com',NULL),(2,'Demo','Demo','demo','$2b$12$Wyvxkd4k3ltV6iw9Cmszau2kFwq/H5WSX3X92gT2VGMf/fisah9YC','0001-01-01 00:00:00','2075-01-01 00:00:00',1,'demo',1,'support@cerelabs.com',NULL),(3,'AuthAdmin','AuthAdmin','authadmin','$2b$12$RVixQBZT9Ws97jHuUlFVHe4R/d5FK8bzT.h9LrnbCcnykY6HocL6y','0001-01-01 00:00:00','2075-01-01 00:00:00',1,'authadmin',1,'support@cerelabs.com',NULL);
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `UserAuthConfig`
--

LOCK TABLES `UserAuthConfig` WRITE;
/*!40000 ALTER TABLE `UserAuthConfig` DISABLE KEYS */;
INSERT INTO `UserAuthConfig` VALUES (1,1,'2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5BkzK8q0JzWOpAe+b4aatLJvGdjXQ8IsVHgqzzJePaT+6vpGmnL1krzvTFrGGD1RFJUMiBtrTJx0pknYH7i4fKvnUFudt6eOSqVjSPLwBzQQUOOdBIzSmJX/xTs4tZWm7znmT3gJk3WWdVP2wk3fwT/XgHohWrV8SuNjfROWuUlk=','2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5BkzK8q0JzWOpAe+b4aatLJvGdjXQ8IsVHgqzzJePaT+6vpGmnL1krzvTFrGGD1RFOFLKSGVo6KCZ5KnsvBDyD/0Zh0e/BuHPQSNGV7Jtiw5nRADph7Oj7gI2/GYSbq5xGDSbpF8YdlrXOBu9dJznyXWVw6jEvwzs6gsG4Tib0zA=',5256000,3650,'sAplE171WMUJG7pfVBmww7QeablvrPEOy6lJmK60FWk=',1),(2,2,'2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5AMLVzsJkEepv4Eg8f1ee5iUSIdhf9pa8w17zPC/M3MIzM1lHScQ/sz7qhQAFnZE7g4Fiq16ynduLmpc4NC/+7mN1xqaUpX1iaG7Y6FMdnGjOzNg7e6a3FFjSBWBli0MRxQwBejvAkOXf41qRh78DWA==','2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5AMLVzsJkEepv4Eg8f1ee5hgb9HbetrXmw1vr8f1QcGO3oRXwjCFcZzVnn65vKt3FN7bj3Mq+SbOx6iw53aYtuf1+O8I2NsYhfnM7r7M37z0F8j6COZYaCA8I75v735Zo8I4j7SjEoYlpzFLhOjdYzA==',5256000,3650,'IDcf4D0s3dGerIAhxpYPhQ==',1),(3,3,'2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5AXN7EhrTfWJBxwyGnhZ4jG1kPm6zHlDL0itRc3xIoXrsXrhiqYeoBTZqdAyJTAnTEkWYo2Bb0uboJWFB3+vRQ718qLDrqDOv4drYTLApT8Mc3m1EJYCMTPp8HgRw/uceAuEB+7T18cgV+bKvMyfY4hwZQQhF5UO6eA5wuR5z9Bw=','2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5AXN7EhrTfWJBxwyGnhZ4jG1kPm6zHlDL0itRc3xIoXrsXrhiqYeoBTZqdAyJTAnT3mWI6n4Lr5yw1umpVCKJ1qgqPAFrRmumEKwH+1AcboTgrYKoq3a/zoMDYEGaZ3LM0jZIu0h5rF01h2d40cW4KxXome55tPsP2ekPD7a3jm8=',5256000,3650,'J49Yl2yjmz7oZf1sDC9R/g==',1);
/*!40000 ALTER TABLE `UserAuthConfig` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `UserRole`
--

/*!40000 ALTER TABLE `UserRole` DISABLE KEYS */;
INSERT INTO `UserRole` (`RH_Id`, `UH_Id`) VALUES ((SELECT RH_Id from `Role` WHERE RH_RoleName="Admin"),(SELECT UH_Id from `User` WHERE UH_LoginName="queryfic.admin")),
((SELECT RH_Id from `Role` WHERE RH_RoleName="Demo"),(SELECT UH_Id from `User` WHERE UH_LoginName="demo")),
((SELECT RH_Id from `Role` WHERE RH_RoleName="AuthAdmin"),(SELECT UH_Id from `User` WHERE UH_LoginName="authadmin"));
/*!40000 ALTER TABLE `UserRole` ENABLE KEYS */;
