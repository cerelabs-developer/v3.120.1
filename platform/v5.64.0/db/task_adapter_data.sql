SET FOREIGN_KEY_CHECKS=0;
--
-- Dumping data for table `TaskObjectType`
--

LOCK TABLES `TaskObjectType` WRITE;
/*!40000 ALTER TABLE `TaskObjectType` DISABLE KEYS */;
REPLACE INTO `TaskObjectType` (`TOT_Id`, `TOT_Name`) VALUES ('1', 'InputObject');
REPLACE INTO `TaskObjectType` (`TOT_Id`, `TOT_Name`) VALUES ('2', 'OutputObject');
/*!40000 ALTER TABLE `TaskObjectType` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `TaskType` WRITE;
INSERT INTO `TaskType` (`TT_Id`, `TT_Name`, `TT_Friendly_Name`) VALUES ('1', 'Workflow', 'workflow');
INSERT INTO `TaskType` (`TT_Id`, `TT_Name`, `TT_Friendly_Name`) VALUES ('2', 'Conversation', 'conversation');
UNLOCK TABLES;

SET FOREIGN_KEY_CHECKS=1;
