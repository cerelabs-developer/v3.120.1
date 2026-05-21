--
-- Dumping data for table `AdapterType`
--

LOCK TABLES `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterType` DISABLE KEYS */;
INSERT INTO `AdapterType` (`ATY_Name`)VALUES ('WebPageReaderAdapter');
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `AdapterConfigurationVariable`
--



/*!40000 ALTER TABLE `AdapterConfigurationVariable` DISABLE KEYS */;

INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`)
VALUES 
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'WEB_PAGE_READER_ADAPTER_TARGET_URL', 'https://www.vectorconsulting.in/en/'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'WEB_PAGE_READER_ADAPTER_SLEEP_TIME_BETWEEN_FILES_IN_SECONDS', '90'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'FOLDER_NAME', 'Vector_Consulting_WebPageReader'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'FOLDER_TYPE', 'Other'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'TASK_ADAPTER_FUNCTION_NAME', 'Upload_File_For_RAG'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'USER_ID', '1'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'USER_ACCESS_TOKEN', '2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5BkzK8q0JzWOpAe+b4aatLJvGdjXQ8IsVHgqzzJePaT+6vpGmnL1krzvTFrGGD1RFJUMiBtrTJx0pknYH7i4fKvnUFudt6eOSqVjSPLwBzQQUOOdBIzSmJX/xTs4tZWm7znmT3gJk3WWdVP2wk3fwT/XgHohWrV8SuNjfROWuUlk=');

/*!40000 ALTER TABLE `AdapterConfigurationVariable` ENABLE KEYS */;





--
-- Dumping data for table `AdapterRequestStatusCode`
--
-- Lock both tables: write lock for AdapterRequestStatusCode, read lock for AdapterType


/*!40000 ALTER TABLE `AdapterRequestStatusCode` DISABLE KEYS */;

INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) 
VALUES 
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'Webpage_Url_Fetched_And_Generated_HTML_Successfully'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'Failed_To_Fetch_And_Generate_HTML_File'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'HTML_File_Send_For_Processing'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'Failed_To_Send_HTML_File_For_Processing'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'HTML_File_Uploaded_Successfully'),
((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'WebPageReaderAdapter'), 'Failed_To_Upload_HTML_File');

/*!40000 ALTER TABLE `AdapterRequestStatusCode` ENABLE KEYS */;

