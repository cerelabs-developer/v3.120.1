--
-- Dumping data for table `Functions`
--

/*!40000 ALTER TABLE `Functions` DISABLE KEYS */;
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ConfigureKnowledgeSources',1),
('ConfigureDocumentProcessors',1),
('ConfigureChannels',1),
('useProtofact',1),
('useFact',1),
('useBillingAdminPanel',1),
('useGenericCompanion',1),
('useDocumentLibrary',1),
('Generic_QAFast',1),
('useFolderLibrary',1),
('Ondemand_Content_Generation',1),
('useDBActions',1),
('stockqaCreationFunction',1),
('Conversation_Search',1),
('Conversation_Search_QAFast',1),
('CustomFunctionConfiguration',1),
('ProjectTypeConfiguration',1),
('SOPhygienecheckCustomActionFunction',1),
('GeneratesemanticsectionsCustomActionFunction',1),
('SOPGuidelinescheckCustomActionFunction',1),
('TrainingassessmentsheetCustomActionFunction',1),
('SOPSummaryCustomActionFunction',1),
('chatBotGetAnswer',1),
('chatBotGetDocument',1),
('chatBotAnalyseContract',1),
('chatBotHrFileUpload',1),
('chatBotHrSuggession',1),
('SOPAssistantToolsFunction',1);
/*!40000 ALTER TABLE `Functions` ENABLE KEYS */;


--
-- Dumping data for table `Role`
--

/*!40000 ALTER TABLE `Role` DISABLE KEYS */;
INSERT INTO `Role` (`RH_RoleName`, `BU_Id`, `RH_IsDefaultRoleForBusiness`) VALUES ('DocumentAnswerChatbotAdmin', (SELECT BU_Id FROM BusinessUsecase WHERE BU_Name="GenericBusinessUsecase"), 0);
INSERT INTO `Role` (`RH_RoleName`, `BU_Id`, `RH_IsDefaultRoleForBusiness`) VALUES ('DocumentAnswerChatbotUser', (SELECT BU_Id FROM BusinessUsecase WHERE BU_Name="GenericBusinessUsecase"), 0);
INSERT INTO `Role` (`RH_RoleName`, `BU_Id`, `RH_IsDefaultRoleForBusiness`) VALUES ('ContractAnalyserChatbot', (SELECT BU_Id FROM BusinessUsecase WHERE BU_Name="GenericBusinessUsecase"), 0);
INSERT INTO `Role` (`RH_RoleName`, `BU_Id`, `RH_IsDefaultRoleForBusiness`) VALUES ('SOPAssistantTools', (SELECT BU_Id FROM BusinessUsecase WHERE BU_Name="GenericBusinessUsecase"), 0);
INSERT INTO `Role` (`RH_RoleName`, `BU_Id`, `RH_IsDefaultRoleForBusiness`) VALUES ('DocumentAnswer&SearchChatbot', (SELECT BU_Id FROM BusinessUsecase WHERE BU_Name="GenericBusinessUsecase"), 0);
/*!40000 ALTER TABLE `Role` ENABLE KEYS */;

--
-- Dumping data for table `RoleFunctions`
--

/*!40000 ALTER TABLE `RoleFunctions` DISABLE KEYS */;
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ConfigureKnowledgeSources"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ConfigureDocumentProcessors"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ConfigureChannels"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useProtofact"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useFact"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useBillingAdminPanel"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useGenericCompanion"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useDocumentLibrary"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useFolderLibrary"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="useDBActions"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="Ondemand_Content_Generation"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="stockqaCreationFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="CustomFunctionConfiguration"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ProjectTypeConfiguration"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOPhygienecheckCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratesemanticsectionsCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOPGuidelinescheckCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="TrainingassessmentsheetCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOPSummaryCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetDocument"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotAnalyseContract"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrFileUpload"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrSuggession"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOPAssistantToolsFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ConfigureKnowledgeSources"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ConfigureDocumentProcessors"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ConfigureChannels"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useProtofact"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useFact"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useBillingAdminPanel"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useGenericCompanion"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useDocumentLibrary"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useFolderLibrary"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="useDBActions"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="Ondemand_Content_Generation"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="stockqaCreationFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOPhygienecheckCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratesemanticsectionsCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOPGuidelinescheckCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="TrainingassessmentsheetCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOPSummaryCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetDocument"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotAnalyseContract"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrFileUpload"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrSuggession"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOPAssistantToolsFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="useGenericCompanion"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="useDocumentLibrary"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="useFolderLibrary"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOPhygienecheckCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratesemanticsectionsCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOPGuidelinescheckCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="TrainingassessmentsheetCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOPSummaryCustomActionFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetDocument"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotAnalyseContract"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrFileUpload"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrSuggession"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOPAssistantToolsFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswerChatbotAdmin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswerChatbotAdmin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrFileUpload"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswerChatbotAdmin"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrSuggession"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswerChatbotUser"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswerChatbotUser"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotHrSuggession"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="ContractAnalyserChatbot"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="ContractAnalyserChatbot"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotAnalyseContract"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="SOPAssistantTools"), (SELECT FN_Id from Functions WHERE FN_Name="SOPAssistantToolsFunction"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswer&SearchChatbot"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetAnswer"));
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="DocumentAnswer&SearchChatbot"), (SELECT FN_Id from Functions WHERE FN_Name="chatBotGetDocument"));
/*!40000 ALTER TABLE `RoleFunctions` ENABLE KEYS */;
