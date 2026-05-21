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
-- Dumping data for table `ConceptClass`
--

LOCK TABLES `ConceptClass` WRITE;
/*!40000 ALTER TABLE `ConceptClass` DISABLE KEYS */;
INSERT INTO `ConceptClass` VALUES (1,'System'),(2,'Usecase');
/*!40000 ALTER TABLE `ConceptClass` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `ConceptType`
--

LOCK TABLES `ConceptType` WRITE;
/*!40000 ALTER TABLE `ConceptType` DISABLE KEYS */;
INSERT INTO `ConceptType` VALUES (3,'DataObject');
INSERT INTO `ConceptType` VALUES (4,'DataObjectType');
INSERT INTO `ConceptType` VALUES (5,'Folder');
INSERT INTO `ConceptType` VALUES (6,'FolderType');
INSERT INTO `ConceptType` VALUES (2,'Others');
INSERT INTO `ConceptType` VALUES (1,'Segment');
/*!40000 ALTER TABLE `ConceptType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `DocumentType`
--

LOCK TABLES `DocumentType` WRITE;
/*!40000 ALTER TABLE `DocumentType` DISABLE KEYS */;
INSERT INTO `DocumentType` VALUES (1,'Other','O01');
INSERT INTO `DocumentType` VALUES (2,'Contract','C01');
INSERT INTO `DocumentType` VALUES (3,'Legal','L01');
INSERT INTO `DocumentType` VALUES (4,'Annual Report','AN01');
INSERT INTO `DocumentType` VALUES (5,'Resume','R01');
INSERT INTO `DocumentType` VALUES (6,'Patent','P01');
INSERT INTO `DocumentType` VALUES (7,'Excel','E01');
INSERT INTO `DocumentType` VALUES (8,'SoP','S01');
/*!40000 ALTER TABLE `DocumentType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `FolderType`
--

LOCK TABLES `FolderType` WRITE;
/*!40000 ALTER TABLE `FolderType` DISABLE KEYS */;
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (1,'Other','FO01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (2,'Contract','FC01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (3,'Legal','FL01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (4,'Annual Report','FAN01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (5,'Resume','FR01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (6,'Patent','FP01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (7,'Excel','FE01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (8,'SoP','S01');
INSERT INTO `FolderType` (`FT_Id`, `FT_Name`, `FT_Code`) VALUES (9,'Project','FPR01');
/*!40000 ALTER TABLE `FolderType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ConceptMaster`
--

LOCK TABLES `ConceptMaster` WRITE;
/*!40000 ALTER TABLE `ConceptMaster` DISABLE KEYS */;
-- system concepts --
INSERT INTO `ConceptMaster` VALUES (1,'Segment',2,1,-1,'');
INSERT INTO `ConceptMaster` VALUES (2,'Topic',2,1,-1,'');
INSERT INTO `ConceptMaster` VALUES (3,'Person',2,1,-1,'');
/*!40000 ALTER TABLE `ConceptMaster` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `ObjectType`
--

LOCK TABLES `ObjectType` WRITE;
/*!40000 ALTER TABLE `ObjectType` DISABLE KEYS */;
INSERT INTO `ObjectType` VALUES (1,'Concept'),(2,'Literal');
/*!40000 ALTER TABLE `ObjectType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `SubjectType`
--

LOCK TABLES `SubjectType` WRITE;
/*!40000 ALTER TABLE `SubjectType` DISABLE KEYS */;
INSERT INTO `SubjectType` VALUES (1,'Concept'),(2,'Literal');
/*!40000 ALTER TABLE `SubjectType` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

--
-- Dumping data for table `PredicateType`
--

LOCK TABLES `PredicateType` WRITE;
/*!40000 ALTER TABLE `PredicateType` DISABLE KEYS */;
INSERT INTO `PredicateType` VALUES (2,'Index'),(1,'Semantic');
/*!40000 ALTER TABLE `PredicateType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ProtofactPurposeType`
--

LOCK TABLES `ProtofactPurposeType` WRITE;
/*!40000 ALTER TABLE `ProtofactPurposeType` DISABLE KEYS */;
INSERT INTO `ProtofactPurposeType` VALUES (1,'Extraction'),(2,'Index');
/*!40000 ALTER TABLE `ProtofactPurposeType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `TopicPurpose`
--

LOCK TABLES `TopicPurpose` WRITE;
/*!40000 ALTER TABLE `TopicPurpose` DISABLE KEYS */;
INSERT INTO `TopicPurpose` VALUES (1,'Search'),(2,'Content');
/*!40000 ALTER TABLE `TopicPurpose` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `TopicType`
--

LOCK TABLES `TopicType` WRITE;
/*!40000 ALTER TABLE `TopicType` DISABLE KEYS */;
INSERT INTO `TopicType` VALUES (1,'DataObject'),(2,'Folder');
/*!40000 ALTER TABLE `TopicType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- calling the type procedure `CreateProtofact`
--

call CreateProtofact('DataObject', 'hasType', 'DataObjectType', '',1 , 'type', 1, 2, 1);
call CreateProtofact('Folder', 'hasType', 'FolderType', '',1 , 'type', 1, 5, 1);


/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-23  9:17:01
