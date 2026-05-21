--
-- Dumping data for table `ContentRenderType`
--

LOCK TABLES `ContentRenderType` WRITE;
/*!40000 ALTER TABLE `ContentRenderType` DISABLE KEYS */;
INSERT INTO `ContentRenderType` (`CRT_Name`) VALUES ('pdf'),('qna'),('docx'),('xlsx'),('png'),('qa'),('json'),('file'),('progressbar');
/*!40000 ALTER TABLE `ContentRenderType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `ContentStatus`
--

LOCK TABLES `ContentStatus` WRITE;
/*!40000 ALTER TABLE `ContentStatus` DISABLE KEYS */;
INSERT INTO `ContentStatus` VALUES (1,'active'),(4,'archived'),(5,'completed'),(3,'deleted'),(2,'disabled'),(6,'incompleted');
/*!40000 ALTER TABLE `ContentStatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ContentType`
--

LOCK TABLES `ContentType` WRITE;
/*!40000 ALTER TABLE `ContentType` DISABLE KEYS */;
INSERT INTO `ContentType` (`CT_Name`, `CT_Friendly_Name`) VALUES ('action', 'Custom Action'),('report', 'Report'),('qa', 'Question & Answer'),('segmentation', 'Segmentation'),('fact_extraction', 'Fact Extraction'),('legalduel_chronology','Legalduel Chronology'),('legalduel_org_chart','Legalduel Org Chart'), ('contract_comparison', 'Contract Comparison');
/*!40000 ALTER TABLE `ContentType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `Content_QnaLogStatus`
--

LOCK TABLES `Content_QnaLogStatus` WRITE;
/*!40000 ALTER TABLE `Content_QnaLogStatus` DISABLE KEYS */;
INSERT INTO `Content_QnaLogStatus` VALUES (1,'Created');
/*!40000 ALTER TABLE `Content_QnaLogStatus` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `Content_ReportLogStatus`
--

LOCK TABLES `Content_ReportLogStatus` WRITE;
/*!40000 ALTER TABLE `Content_ReportLogStatus` DISABLE KEYS */;
INSERT INTO `Content_ReportLogStatus` VALUES (1,'Created'),(3,'Deleted'),(2,'Updated');
/*!40000 ALTER TABLE `Content_ReportLogStatus` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `Content_ReportType`
--

LOCK TABLES `Content_ReportType` WRITE;
/*!40000 ALTER TABLE `Content_ReportType` DISABLE KEYS */;
INSERT INTO `Content_ReportType` VALUES (1,'summary');
/*!40000 ALTER TABLE `Content_ReportType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `SourceType`
--

LOCK TABLES `SourceType` WRITE;
/*!40000 ALTER TABLE `SourceType` DISABLE KEYS */;
INSERT INTO `SourceType` VALUES (1,'DataObject'),(2,'Folder');
/*!40000 ALTER TABLE `SourceType` ENABLE KEYS */;
UNLOCK TABLES;
