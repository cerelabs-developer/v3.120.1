SET FOREIGN_KEY_CHECKS=0;
--
-- Dumping data for table `ObjectStatusMaster`
--

LOCK TABLES `ObjectStatusMaster` WRITE;

REPLACE INTO `ObjectStatusMaster` VALUES (1,'success'),(2,'failure'),(3,'pending');

UNLOCK TABLES;

--
-- Dumping data for table `StorageTypeMaster`
--

LOCK TABLES `StorageTypeMaster` WRITE;

REPLACE INTO `StorageTypeMaster` VALUES (1,'LocalFileStorage'),(2,'RemoteFileStorage'),(3,'AmazonS3'),(4,'SAP_ObjectStore'),(5,'Purged');

UNLOCK TABLES;
SET FOREIGN_KEY_CHECKS=1;