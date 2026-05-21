--
-- Dumping data for table `AdapterType`
--

LOCK TABLES `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterType` DISABLE KEYS */;
INSERT INTO `AdapterType` (`ATY_Name`) VALUES ('OneDriveAdapter');
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;

-- Dumping data for table `AdapterConfigurationVariable`
--

LOCK TABLES `AdapterConfigurationVariable` WRITE, `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterConfigurationVariable` DISABLE KEYS */;
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'TENANT_ID', '7e3a2759-d4a8-437a-bf12-7d726e784f0f');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'CLIENT_ID', '8add99b1-9048-43b6-a7e9-e33558b35437');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'CLIENT_SECRET', 'jXc8Q~gKRINvp7~XJEggxDV4SyU15bwAnAeMIbK1');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'FOLDER_TYPE', 'Other');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'SLEEP_TIME_FOR_DELTA_IN_SECONDS', '60');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'DOC_TYPE_IDENTIFICATION_MODE', 'file_name');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'TASK_ADAPTER_FUNCTION_NAME', 'Upload_File_For_RAG');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'USER_ID', '1');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'USER_ACCESS_TOKEN', '2G+ZVP4aJFc+YgPqFjF7S2V3An093Yo+xb4hvrkJcylh1tN+I+wZoz+mE2atW4U5BkzK8q0JzWOpAe+b4aatLJvGdjXQ8IsVHgqzzJePaT+6vpGmnL1krzvTFrGGD1RFJUMiBtrTJx0pknYH7i4fKvnUFudt6eOSqVjSPLwBzQQUOOdBIzSmJX/xTs4tZWm7znmT3gJk3WWdVP2wk3fwT/XgHohWrV8SuNjfROWuUlk=');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'SHARED_FOLDER_NAME', 'Cere Labs,Development_Test');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'ONEDRIVE_ADAPTER_SLEEP_TIME_BETWEEN_FILES_IN_SECONDS', '90');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'SHARED_URL', 'https://cerelabsindia-my.sharepoint.com/shared?id=%2Fpersonal%2Fdeveshrajadhyax%5Fcerelabsindia%5Fonmicrosoft%5Fcom%2FDocuments%2FCere%20Labs&listurl=%2Fpersonal%2Fdeveshrajadhyax%5Fcerelabsindia%5Fonmicrosoft%5Fcom%2FDocuments,https://cerelabsindia-my.sharepoint.com/shared?id=%2Fpersonal%2Fdeveshrajadhyax%5Fcerelabsindia%5Fonmicrosoft%5Fcom%2FDocuments%2FTest%5FShared%5FFolder&listurl=%2Fpersonal%2Fdeveshrajadhyax%5Fcerelabsindia%5Fonmicrosoft%5Fcom%2FDocuments');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'FILE_SIZE_LIMIT', '45');
INSERT INTO `AdapterConfigurationVariable` (`ATY_Id`, `ACV_Variable_Name`, `ACV_Variable_Value`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'ONEDRIVE_ADAPTER_INITIAL_SLEEP_TIME', '300');

/*!40000 ALTER TABLE `AdapterConfigurationVariable` ENABLE KEYS */;
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;




--
-- Dumping data for table `AdapterRequestStatusCode`
--
-- Lock both tables: write lock for AdapterRequestStatusCode, read lock for AdapterType

LOCK TABLES `AdapterRequestStatusCode` WRITE, `AdapterType` WRITE;
/*!40000 ALTER TABLE `AdapterRequestStatusCode` DISABLE KEYS */;
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Reading_Successful');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Reading_Failed');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Download_Successful');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Download_Failed');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Sent_For_Processing');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'Failed_To_Send_File_For_Processing');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Upload_Successful');
INSERT INTO `AdapterRequestStatusCode` ( `ATY_Id`, `ARSC_Name`) VALUES ( (SELECT ATY_Id FROM AdapterType WHERE ATY_Name = 'OneDriveAdapter'), 'File_Upload_Failed');

/*!40000 ALTER TABLE `AdapterRequestStatusCode` ENABLE KEYS */;
/*!40000 ALTER TABLE `AdapterType` ENABLE KEYS */;
UNLOCK TABLES;