SET FOREIGN_KEY_CHECKS=0;
--
-- Dumping data for table `EntityTypeName`
--

LOCK TABLES `EntityTypeName` WRITE;
REPLACE INTO `EntityTypeName` VALUES (2,'Bot'),(1,'Platform');
UNLOCK TABLES;

--
-- Dumping data for table `VersionInfo`
--

LOCK TABLES `VersionInfo` WRITE;
REPLACE INTO `VersionInfo` VALUES (1,-1,1,'v5.59.0');
UNLOCK TABLES;

--
-- Dumping data for table `BotConnectorType`
--


LOCK TABLES `BotConnectorType` WRITE;
/*!40000 ALTER TABLE `BotConnectorType` DISABLE KEYS */;
REPLACE INTO `BotConnectorType` VALUES (1,'Basic'),(2,'Extender');
/*!40000 ALTER TABLE `BotConnectorType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `BotParticipantRole`
--

LOCK TABLES `BotParticipantRole` WRITE;
/*!40000 ALTER TABLE `BotParticipantRole` DISABLE KEYS */;
REPLACE INTO `BotParticipantRole` VALUES (2,'Final'),(1,'Initiator'),(3,'InitiatorAndFinal');
/*!40000 ALTER TABLE `BotParticipantRole` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `BotTypeName`
--

LOCK TABLES `BotTypeName` WRITE;
/*!40000 ALTER TABLE `BotTypeName` DISABLE KEYS */;
REPLACE INTO `BotTypeName` VALUES (2,'Solo'),(1,'Team');
/*!40000 ALTER TABLE `BotTypeName` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ChannelType`
--

LOCK TABLES `ChannelType` WRITE;
/*!40000 ALTER TABLE `ChannelType` DISABLE KEYS */;
REPLACE INTO `ChannelType` VALUES (1,'GreenChannel'),(3,'RedChannel'),(4,'UnknownChannel'),(2,'YellowChannel');
/*!40000 ALTER TABLE `ChannelType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ConnectorDirection`
--

LOCK TABLES `ConnectorDirection` WRITE;
/*!40000 ALTER TABLE `ConnectorDirection` DISABLE KEYS */;
REPLACE INTO `ConnectorDirection` VALUES (1,'Inbound'),(2,'Outbound');
/*!40000 ALTER TABLE `ConnectorDirection` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ConnectorExtensibility`
--

LOCK TABLES `ConnectorExtensibility` WRITE;
/*!40000 ALTER TABLE `ConnectorExtensibility` DISABLE KEYS */;
REPLACE INTO `ConnectorExtensibility` VALUES (2,'Advanced'),(1,'Basic');
/*!40000 ALTER TABLE `ConnectorExtensibility` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ConnectorType`
--

LOCK TABLES `ConnectorType` WRITE;
/*!40000 ALTER TABLE `ConnectorType` DISABLE KEYS */;
REPLACE INTO `ConnectorType` VALUES  (1,'D-tect_API',1,1,'{\"EntityName\":\"D-tect_API\",\"Sections\":{}}'),(2,'RabbitMQ_Publisher',1,2,'{"EntityName":"RabbitMQ_Publisher","Sections":{"Execution":{"Representation":"KeyValue","Properties":{"ExchangeName":{"Editable":"True","ControlType":"Textbox","DefaultValue":"base_adapter","OtherValues":[]},"ExchangeType":{"Editable":"True","ControlType":"Textbox","DefaultValue":"topic","OtherValues":[]},"QueueName":{"Editable":"True","ControlType":"Textbox","DefaultValue":"TaskAdapter_output","OtherValues":[]},"HostName":{"Editable":"True","ControlType":"Textbox","DefaultValue":"0.0.0.0","OtherValues":[]},"UserName":{"Editable":"True","ControlType":"Textbox","DefaultValue":"test","OtherValues":[]},"Password":{"Editable":"True","ControlType":"Textbox","DefaultValue":"test","OtherValues":[]},"RoutingKey":{"Editable":"True","ControlType":"Textbox","DefaultValue":"*.TaskAdapter_output","OtherValues":[]}}}}}'),(3,'RabbitMQ_Consumer',1,1,'{\"EntityName\":\"RabbitMQ_Consumer\",\"Sections\":{}}'),(4,'PublishOnURL',1,2,'{"EntityName":"PublishOnURL","Sections":{"Execution":{"Representation":"KeyValue","Properties":{"CallbackUrl":{"Editable":"True","ControlType":"Textbox","DefaultValue":"http://dtect-testapi:8000/Test_API/testapi","OtherValues":[]},"Purpose":{"Editable":"True","ControlType":"Textbox","DefaultValue":"Publish","OtherValues":[]}}}}}'),(5,'FileWriter',1,2,'{\"EntityName\":\"FileWriter\",\"Sections\":{\"Execution\":{\"Representation\":\"KeyValue\",\"Properties\":{\"OutputPath\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"{absolutepath}/{transaction_context_key}\",\"OtherValues\":[]},\"DispatchType\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"OneTransactionPerFile\",\"OtherValues\":[]},\"OutputFormat\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"json\",\"OtherValues\":[]},\"BatchType\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"TransactionLimit\",\"OtherValues\":[]},\"BatchCount\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":30,\"OtherValues\":[]},\"OutputType\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"ConsolidateForJSON\",\"OtherValues\":[]}}}}}'),(6,'D-tect_API_MI',1,1,'{\"EntityName\":\"D-tect_API_MI\",\"Sections\":{}}'),(7,'Email_Receiver',1,1,'{\"EntityName\":\"Email_Receiver\",\"Sections\":{}}');
/*!40000 ALTER TABLE `ConnectorType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `Client`
--

LOCK TABLES `Client` WRITE;
/*!40000 ALTER TABLE `Client` DISABLE KEYS */;
REPLACE INTO `Client` VALUES (1,'Cere Labs','CL',1,'contact@cerelabs.com',1,'dtect-studio');
/*!40000 ALTER TABLE `Client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ClientType`
--

LOCK TABLES `ClientType` WRITE;
/*!40000 ALTER TABLE `ClientType` DISABLE KEYS */;
INSERT INTO `ClientType` VALUES (1,'Self'),(2,'CurationPartner'),(3,'Consumer');
/*!40000 ALTER TABLE `ClientType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `DestinationType`
--

LOCK TABLES `DestinationType` WRITE;
/*!40000 ALTER TABLE `DestinationType` DISABLE KEYS */;
REPLACE INTO `DestinationType` VALUES (1,'AllUsers');
/*!40000 ALTER TABLE `DestinationType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `InteractionCallForActionType`
--

LOCK TABLES `InteractionCallForActionType` WRITE;
/*!40000 ALTER TABLE `InteractionCallForActionType` DISABLE KEYS */;
REPLACE INTO `InteractionCallForActionType` VALUES (1,'OpenUrl'),(2,'OpenConfiBean');
/*!40000 ALTER TABLE `InteractionCallForActionType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `InteractionStatus`
--

LOCK TABLES `InteractionStatus` WRITE;
/*!40000 ALTER TABLE `InteractionStatus` DISABLE KEYS */;
REPLACE INTO `InteractionStatus` VALUES (1,'Created'),(2,'Open'),(3,'Waiting'),(4,'Archived'),(5,'Completed'),(6,'CompletedWithErrors');
/*!40000 ALTER TABLE `InteractionStatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `InteractionType`
--

LOCK TABLES `InteractionType` WRITE;
/*!40000 ALTER TABLE `InteractionType` DISABLE KEYS */;
REPLACE INTO `InteractionType` VALUES (1,'Curation');
/*!40000 ALTER TABLE `InteractionType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ModuleType`
--

LOCK TABLES `ModuleType` WRITE;
/*!40000 ALTER TABLE `ModuleType` DISABLE KEYS */;
REPLACE INTO `ModuleType` VALUES (8,'ConditionalModule'),(7,'EmbeddedWorkflowInvoker'),(1,'GeneralModule'),(6,'InferenceIteratorAggregator'),(5,'InferenceIteratorBegin'),(2,'InferenceModule'),(9,'InferenceSequenceBegin'),(10,'InferenceSequenceEnd'),(4,'IteratorEnd'),(3,'IteratorStart'),(11,'GlobalModule');
/*!40000 ALTER TABLE `ModuleType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ModuleHeader`
--

LOCK TABLES `ModuleHeader` WRITE;
/*!40000 ALTER TABLE `ModuleHeader` DISABLE KEYS */;
REPLACE INTO `ModuleHeader` VALUES (1,'GlobalModule',11,'{}');
/*!40000 ALTER TABLE `ModuleHeader` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ModuleRoleType`
--

LOCK TABLES `ModuleRoleType` WRITE;
/*!40000 ALTER TABLE `ModuleRoleType` DISABLE KEYS */;
REPLACE INTO `ModuleRoleType` VALUES (1,'ErrorHandler'),(2,'Other');
/*!40000 ALTER TABLE `ModuleRoleType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `StatusType`
--

LOCK TABLES `StatusType` WRITE;
/*!40000 ALTER TABLE `StatusType` DISABLE KEYS */;
REPLACE INTO `StatusType` VALUES (2,'Fail'),(1,'Success');
/*!40000 ALTER TABLE `StatusType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ModuleStatus`
--

LOCK TABLES `ModuleStatus` WRITE;
/*!40000 ALTER TABLE `ModuleStatus` DISABLE KEYS */;
REPLACE INTO `ModuleStatus` VALUES (1,1,'Status_Global_InvalidResponse_Fail',2),(2,1,'Status_Global_ResponseGeneration_Fail',2);
/*!40000 ALTER TABLE `ModuleStatus` ENABLE KEYS */;
UNLOCK TABLES;


--
-- Dumping data for table `Role`

--

LOCK TABLES `Role` WRITE;
/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
REPLACE INTO `Role` VALUES (1,'Admin','ManageUsers,ReturnHome,VisualizeBot,ManageClients,ManageBots,ManageTransactions,ManageWorkbench'),(2,'Curator','ReturnHome,VisualizeBot,ManageBots,ManageTransactions,ManageWorkbench'),(3,'Demo','ManageUsers,ReturnHome,VisualizeBot,ManageClients,ManageBots,ManageTransactions,ManageWorkbench'),(4,'ClientUser','ReturnHome');
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `SequenceData`
--

LOCK TABLES `SequenceData` WRITE;
/*!40000 ALTER TABLE `SequenceData` DISABLE KEYS */;
REPLACE INTO `SequenceData` VALUES ('Client',1,1,18446744073709551615,2,0),('User',1,1,18446744073709551615,2,0),('UserRole',1,1,18446744073709551615,4,0);
/*!40000 ALTER TABLE `SequenceData` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `SourceType`
--

LOCK TABLES `SourceType` WRITE;
/*!40000 ALTER TABLE `SourceType` DISABLE KEYS */;
REPLACE INTO `SourceType` VALUES (1,'Bot'),(2,'Module');
/*!40000 ALTER TABLE `SourceType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `TransactionExecutionStatus`
--

LOCK TABLES `TransactionExecutionStatus` WRITE;
/*!40000 ALTER TABLE `TransactionExecutionStatus` DISABLE KEYS */;
REPLACE INTO `TransactionExecutionStatus` VALUES (4,'Aborted'),(2,'Completed'),(1,'Executing'),(3,'Failed'),(5,'RetryAttemptsExhausted');
/*!40000 ALTER TABLE `TransactionExecutionStatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `User`
--

LOCK TABLES `User` WRITE;
/*!40000 ALTER TABLE `User` DISABLE KEYS */;
REPLACE INTO `User` VALUES (1,'DtectAdmin','DtectAdmin','admin@cerelabs.com','admin@cerelabs.com','0001-01-01 00:00:00','2075-01-01 00:00:00',1,'cerelabs', 1,'admin@cerelabs.com','C89wrzJckMBofbu2TryqB3bfqj7aor5','C89wrzJckMBofbu2TryqB3bfqj7aor5',30,1,'sAplE171WMUJG7pfVBmww7QeablvrPEOy6lJmK60FWk='), (2,'Demo','Demo','demo','demo','0001-01-01 00:00:00','2075-01-01 00:00:00',1,'demo', 1,'admin@cerelabs.com','C89wrzJckMBofbu2TryqB3bfqj7aor5','C89wrzJckMBofbu2TryqB3bfqj7aor5',30,1,'IDcf4D0s3dGerIAhxpYPhQ=='), (3,'Curator','Curator','curator','curator','0001-01-01 00:00:00','2075-01-01 00:00:00',1,'curator', 1,'admin@cerelabs.com','C89wrzJckMBofbu2TryqB3bfqj7aor5','C89wrzJckMBofbu2TryqB3bfqj7aor5',30,1,'J49Yl2yjmz7oZf1sDC9R/g==');
/*!40000 ALTER TABLE `User` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `UserRole`
--
LOCK TABLES `UserRole` WRITE, `Role` WRITE;
REPLACE INTO `UserRole` VALUES 
(1, (SELECT RH_Id from Role WHERE RH_RoleName="Admin"), 1);

REPLACE INTO `UserRole` VALUES 
(2, (SELECT RH_Id from Role WHERE RH_RoleName="Curator"), 1);

REPLACE INTO `UserRole` VALUES 
(3, (SELECT RH_Id from Role WHERE RH_RoleName="Demo"), 1);

REPLACE INTO `UserRole` VALUES 
(4, (SELECT RH_Id from Role WHERE RH_RoleName="ClientUser"), 1);

REPLACE INTO `UserRole` VALUES 
(5, (SELECT RH_Id from Role WHERE RH_RoleName="Curator"), 3);

REPLACE INTO `UserRole` VALUES 
(6, (SELECT RH_Id from Role WHERE RH_RoleName="Demo"), 2);
UNLOCK TABLES;


LOCK TABLES `BotFunctionType` WRITE;
REPLACE INTO `BotFunctionType` VALUES (1,'None');
REPLACE INTO `BotFunctionType` VALUES (2,'Consolidator');
UNLOCK TABLES;

--
-- Dumping data for table `FunctionCommunicationTypeConfig`
--

LOCK TABLES `FunctionCommunicationTypeConfig` WRITE;
/*!40000 ALTER TABLE `FunctionCommunicationTypeConfig` DISABLE KEYS */;
REPLACE INTO `FunctionCommunicationTypeConfig` VALUES (1,'UserCreationFunction','whatsapp','Access_Token','EAAQZAOgYlkIoBO0XN5K0Oovyyl0RB8KZBbm4l60ZCM7miVDZBCrFDr4loGJSTYE3vilwSRefgrXlptVt0Ey5LdqU7zPS65IwKL4iQN1L4a7VZCjR905bmOUeQlNJSvttORjLC51WtUCeV3ZCi5N3J9A9zaaHD8HYH2QBXZBHCW16LihYZCi1j5DyyaCUIVwfeHDI'), (2,'UserCreationFunction','whatsapp','Phone_Number_Id','144919385360876'), (3,'UserCreationFunction','email','Sender_Email','contact@cerelabs.com'), (4,'UserCreationFunction','email','Sender_Password','qjeuwnodttgdvdor'), (5,'ForgetPasswordFunction','email','Sender_Email','contact@cerelabs.com'), (6,'ForgetPasswordFunction','email','Sender_Password','qjeuwnodttgdvdor'),(7,'ResetPasswordFunction','email','Sender_Email','support@cerelabs.com'), (8,'ResetPasswordFunction','email','Sender_Password','pntvpewnkxdqqiau');
/*!40000 ALTER TABLE `FunctionCommunicationTypeConfig` ENABLE KEYS */;
UNLOCK TABLES;

SET FOREIGN_KEY_CHECKS=1;
