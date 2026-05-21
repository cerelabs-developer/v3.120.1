-- Dumping data for table `AdapterConfigurationCode`
--

LOCK TABLES `AdapterConfigurationCode` WRITE;
/*!40000 ALTER TABLE `AdapterConfigurationCode` DISABLE KEYS */;
INSERT INTO `AdapterConfigurationCode` (`ACC_Id`, `ACC_Name`) VALUES ('1', 'Healthcheck');
/*!40000 ALTER TABLE `AdapterConfigurationCode` ENABLE KEYS */;
UNLOCK TABLES;


-- Dumping data for table `AdapterType`
--

LOCK TABLES `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterType` DISABLE KEYS */;
INSERT INTO `AdapterType` (`ATY_Name`) VALUES ('FolderListenerAdapter');
INSERT INTO `AdapterType` (`ATY_Name`) VALUES ('JiraAdapter');
INSERT INTO `AdapterType` (`ATY_Name`) VALUES ('ServicenowAdapter');
INSERT INTO `AdapterType` (`ATY_Name`) VALUES ('ConfluenceAdapter');
INSERT INTO `AdapterType` (`ATY_Name`) VALUES ('TaskAdapter');
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;



-- Dumping data for table `AdapterRequestStatusCode`
--

LOCK TABLES `AdapterRequestStatusCode` WRITE, `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterRequestStatusCode` DISABLE KEYS */;
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'File_Reading_Success');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'File_Reading_Fail');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'File_Sent_To_Dtect_Api_Success');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'File_Sent_To_Dtect_Api_Fail');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Error_In_Encoding_Base64');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Error_In_Decoding_Base64');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Output_Received_On_Adapter_Collector');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Output_Sent_To_Folder_Listener_Adapter_Success');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Output_Sent_To_Folder_Listener_Adapter_Fail');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Output_Received_On_Folder_Listener_Adapter');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Folder_Listener_Adapter_Success');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'FolderListenerAdapter'), 'Folder_Listener_Adapter_Error');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'TaskAdapter'), 'Output_Received_On_Adapter');
INSERT INTO `AdapterRequestStatusCode` (`ATY_Id`, `ARSC_Name`) VALUES ((SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'TaskAdapter'), 'Failed_Task_On_Adapter');
/*!40000 ALTER TABLE `AdapterRequestStatusCode` ENABLE KEYS */;
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;

-- Dumping data for table `AdapterConnectionParameterStatus`
--

LOCK TABLES `AdapterConnectionParameterStatus` WRITE;
/*!40000 ALTER TABLE `AdapterConnectionParameterStatus` DISABLE KEYS */;
INSERT INTO `AdapterConnectionParameterStatus` (`ACPS_Name`) VALUES ('Active');
INSERT INTO `AdapterConnectionParameterStatus` (`ACPS_Name`) VALUES ('Expired');
/*!40000 ALTER TABLE `AdapterConnectionParameterStatus` ENABLE KEYS */;
UNLOCK TABLES;