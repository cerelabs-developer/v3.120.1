SET FOREIGN_KEY_CHECKS=0;
--
-- Dumping data for table `AgentType`
--

LOCK TABLES `AgentType` WRITE;
/*!40000 ALTER TABLE `AgentType` DISABLE KEYS */;
REPLACE INTO `AgentType` VALUES (1,'BotModule'),(2,'Platform'),(3,'None');
/*!40000 ALTER TABLE `AgentType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ComponentType`
--

LOCK TABLES `ComponentType` WRITE;
/*!40000 ALTER TABLE `ComponentType` DISABLE KEYS */;
REPLACE INTO `ComponentType` VALUES (1,'Python'),(2,'Javascript'),(3,'Web Application');
/*!40000 ALTER TABLE `ComponentType` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `Component` WRITE;
/*!40000 ALTER TABLE `Component` DISABLE KEYS */;
REPLACE INTO `Component` VALUES 
(1,NULL,'ElicitProcessingInstructionQA',3,null), 
(2,NULL,'CurationUtility',3,null), 
(3,NULL,'CreditModellingNotesBoard',3,'{"Component_Type":"Special_Component"}'),
(4,"default-decide-transactions-lambda",'default-decide-transactions-lambda',1,NULL),
(5,NULL,'NotesBoard',3,'{"Component_Type":"Special_Component"}'),
(6,NULL,'InvoiceReaderCurationUtility',3,null);
/*!40000 ALTER TABLE `Component` ENABLE KEYS */;
UNLOCK TABLES;

LOCK TABLES `ComponentVersion` WRITE;
/*!40000 ALTER TABLE `ComponentVersion` DISABLE KEYS */;
REPLACE INTO `ComponentVersion` VALUES 
(1,1,'ElicitProcessingInstructionQA_1.0.2',NULL,'92f9adac-d6e7-4791-9b17-39313bc58fda','1.0.2','http://10.10.1.59/svn/ElicitProcessingInstructionsQA/branches/v1.0.2/release/ElicitProcessingInstructionsQA.war','http://localhost:50008/ElicitProcessingInstructionsQA/RenderConsultation','{\"studioVariables\": \" \", \"environmentVariable\": \" \"}','{\"I_Title\":\"ElicitProcessingInstruction for: {TransactionDisplayName}\",\"I_Message\":\"{TransactionDisplayName}: Perform Elicitation for input file.\",\"I_Content\":\"DummyContent\",\"ExchangeName\":\"topic_qa\",\"QueueName\":\"ElicitProcessingInstructions_Interaction\",\"RoutingKey\":\"ElicitProcessingInstructions.QA_lambda\",\"tagPath\":\".ElicitProcessingInstructions_Consultation.hasProperty.tag\",\"tagMappings\":[{\"tag\":\"PDF\",\"ElicitationKSLVersionCode\":\"c1ae7c1e-875b-4294-bbd2-036e747f97cd\",\"ElicitationKSLQuestionsPath\":\".PDF_Elicit_Processing_Data.hasInferior.{question}\",\"ElicitationTitlePath\":\".PDF_Elicit_Processing_Data.hasProperty.Title\",\"ConsultationKSLQuestionsPath\":\".ElicitProcessingInstructions_Consultation.hasInferior.PDF_Questions.hasInferior.{question}.isA.CP\"},{\"tag\":\"TXT\",\"ElicitationKSLVersionCode\":\"237c3e31-d31c-4f72-8e23-b4ec936c2824\",\"ElicitationKSLQuestionsPath\":\".TXT_Elicit_Processing_Data.hasInferior.{question}\",\"ElicitationTitlePath\":\".TXT_Elicit_Processing_Data.hasProperty.Title\",\"ConsultationKSLQuestionsPath\":\".ElicitProcessingInstructions_Consultation.hasInferior.TXT_Questions.hasInferior.{question}.isA.CP\"}]}'), 
(2,2,'CurationUtility_1.0.1',null,'e0682b7a-14e9-4745-9373-a7daf0dbeb4b','1.0.0','http://10.10.1.59/svn/CurationUtility/branches/v1.0.1/release/CurationUtility.war','http://localhost:50008/CurationUtility/RenderConsultation','{"studioVariables": " ", "environmentVariable": " "}','{"I_Title":"Curation for: {TransactionDisplayName}","I_Message":"{TransactionDisplayName}: Perform Curation for input file.","I_Content":"DummyContent","FieldsPath":".ko.Curation_Utility_Consultation.hasInferior.Fields.hasValue","BDKSLVersionCode":"69ea13f2-b98d-4862-92b6-520425b1a51f","CurationsPath":".Curation_Utility.hasInferior.Curation.hasValue"}'),
(3,3,'CreditModellingNotesBoard_1.0.5',null,null,'1.0.5','http://10.10.1.59/svn/CreditModellingNotesBoard/branches/v1.0.5/release/CreditModellingNotesBoard.war','http://0.0.0.0:50008/CreditModellingNotesBoard/RenderConsultation','{"studioVariables": " ", "environmentVariable": " "}','{"I_Title":"Curation for: {TransactionDisplayName}","I_Message":"{TransactionDisplayName}: Perform Curation for input file.","I_Content":"DummyContent","FieldsPath":"","BDKSLVersionCode":"","CurationsPath":""}'),
(4,4,'default-decide-transactions-lambda_1.0.0',"default-decide-transactions-lambda_1.0.0",'{"module":"default_decide_transactions_lambda","class":"DefaultDecideTransactionsLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null),
(5,5,'NotesBoard_1.0.0',null,null,'1.0.0','http://10.10.1.59/svn/NotesBoard/branches/v1.0.0/release/NotesBoard.war','http://0.0.0.0:50009/NotesBoard/RenderConsultation','{"studioVariables": " ", "environmentVariable": " "}','{"I_Title":"Curation for: {TransactionDisplayName}","I_Message":"{TransactionDisplayName}: Perform Curation for input file.","I_Content":"DummyContent","FieldsPath":"","BDKSLVersionCode":"","CurationsPath":""}'),
(6,6,'InvoiceReaderCurationUtility_1.0.0',null,'5842ce42-decd-4026-9fc7-8aed184d8d6d','1.0.0','http://10.10.1.59/svn/InvoiceReaderCurationUtility/branches/v1.0.0/release/InvoiceReaderCurationUtility.war','http://0.0.0.0:50030/invoiceReaderCurationUtility/InvoiceReaderCurationUtility','{"studioVariables": " ", "environmentVariable": " "}','{"I_Title":"Curation for: {TransactionDisplayName}","I_Message":"{TransactionDisplayName}: Perform Curation for input file.","I_Content":"DummyContent","FieldsPath":".ko.Invoice_Reader_Curation_Utility_Consultation.hasInferior.Fields.hasValue","BDKSLVersionCode":"a28203d2-0cd6-4a84-91fd-cacda1a45b13","CurationsPath":""}');
/*!40000 ALTER TABLE `ComponentVersion` ENABLE KEYS */;
UNLOCK TABLES;
SET FOREIGN_KEY_CHECKS=1;

