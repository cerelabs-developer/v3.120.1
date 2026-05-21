--
-- Dumping data for table `CommunicationType`
--

LOCK TABLES `CommunicationType` WRITE;
/*!40000 ALTER TABLE `CommunicationType` DISABLE KEYS */;
REPLACE INTO `CommunicationType` (`CT_Id`, `CT_Name`) VALUES (1,'Email'),(2,'Whatsapp'),(3,'App');
/*!40000 ALTER TABLE `CommunicationType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `NotificationStatus`
--

LOCK TABLES `NotificationStatus` WRITE;
/*!40000 ALTER TABLE `NotificationStatus` DISABLE KEYS */;
REPLACE INTO `NotificationStatus` (`NS_Id`, `NS_Name`) VALUES (1,'Created'),(2,'Un_Read'),(3,'Read'),(4,'Failed');
/*!40000 ALTER TABLE `NotificationStatus` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `NotificationFunction`
--

LOCK TABLES `NotificationFunction` WRITE;
/*!40000 ALTER TABLE `NotificationFunction` DISABLE KEYS */;
REPLACE INTO `NotificationFunction` VALUES (1,1,1,-1), (2,2,1,-1), (3,3,1,-1);
/*!40000 ALTER TABLE `NotificationFunction` ENABLE KEYS */;
UNLOCK TABLES;