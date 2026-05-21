--
-- Dumping data for table `CustomActionStatus`
--

LOCK TABLES `CustomActionStatus` WRITE;
/*!40000 ALTER TABLE `CustomActionStatus` DISABLE KEYS */;
INSERT INTO `CustomActionStatus` (`CAS_Name`) VALUES ('show'),('hide');
/*!40000 ALTER TABLE `CustomActionStatus` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `QueryficBrowser`
--

LOCK TABLES `QueryficBrowser` WRITE;
/*!40000 ALTER TABLE `QueryficBrowser` DISABLE KEYS */;
INSERT INTO `QueryficBrowser` (`QB_Name`, `QB_Friendly_Name`) VALUES ('Document Browser', 'Document Browser');
INSERT INTO `QueryficBrowser` (`QB_Name`, `QB_Friendly_Name`) VALUES ('Folder Browser', 'Folder Browser');
INSERT INTO `QueryficBrowser` (`QB_Name`, `QB_Friendly_Name`) VALUES ('Topic Browser', 'Topic Browser');
INSERT INTO `QueryficBrowser` (`QB_Name`, `QB_Friendly_Name`) VALUES ('Project Browser', 'Project Browser');
/*!40000 ALTER TABLE `QueryficBrowser` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `ActionTypes`
--

LOCK TABLES `ActionTypes` WRITE;
/*!40000 ALTER TABLE `ActionTypes` DISABLE KEYS */;

INSERT IGNORE INTO `ActionTypes` (`AT_Id`, `AT_Name`) VALUES (1, 'custom'),(2, 'system'), (3, 'task list ia');
/*!40000 ALTER TABLE `ActionTypes` ENABLE KEYS */;
UNLOCK TABLES;

-- Dumping data for table `CustomFunction`
--

LOCK TABLES `CustomFunction` WRITE, `Content`.`ContentRenderType` WRITE;
/*!40000 ALTER TABLE `CustomFunction` DISABLE KEYS */;
/*!40000 ALTER TABLE `Content`.`ContentRenderType` DISABLE KEYS */;
INSERT INTO `CustomFunction` (`CF_Name`, `CF_Friendly_Name`, `CF_Lambda_Module_Name`, `CF_Lambda_Class_Name`, `CF_Prompt_Code`, `CF_Input_Widget`, `CF_Title`, `CAC_Description`, `CAC_Filename`, `CRT_Id`) VALUES ('SOP hygiene check function', 'SOP hygiene check function', 'sop_hygiene_check_lambda','SOPHygieneCheckLambda', 'C_023', '{\"SOP hygiene check function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"xlsx\",\"Code\":\"C_023\",\"Title\":\"SOP hygiene check\"}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'SOP hygiene check', 'Presenting you SOP hygiene check result', 'Hygiene report', (SELECT CRT_Id FROM Content.ContentRenderType WHERE CRT_Name = 'xlsx'));

INSERT INTO `CustomFunction` (`CF_Name`, `CF_Friendly_Name`, `CF_Lambda_Module_Name`, `CF_Lambda_Class_Name`, `CF_Prompt_Code`, `CF_Input_Widget`, `CF_Title`, `CAC_Description`, `CAC_Filename`, `CRT_Id`) VALUES ('Generate semantic sections function', 'Generate semantic sections function', 'generate_semantic_sections_lambda','GenerateSemanticSectionsLambda', 'C_025', '{\"Generate semantic sections function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"xlsx\",\"Code\":\"C_025\",\"Title\":\"Generate semantic sections\"}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'Generate semantic sections', 'Semantic sections', 'Semantic sections', (SELECT CRT_Id FROM Content.ContentRenderType WHERE CRT_Name = 'xlsx'));

INSERT INTO `CustomFunction` (`CF_Name`, `CF_Friendly_Name`, `CF_Lambda_Module_Name`, `CF_Lambda_Class_Name`, `CF_Prompt_Code`, `CF_Input_Widget`, `CF_Title`, `CAC_Description`, `CAC_Filename`, `CRT_Id`) VALUES ('SOP Guidelines check function', 'SOP Guidelines check function', 'sop_guidelines_check_lambda','SOPGuidelinesCheckLambda', 'C_026', '{\"SOP Guidelines check function\":[{\"Is_Add\":false,\"Input_Data\": null,\"Output_Data\":[{\"Output_Type\":\"xlsx\",\"Code\":\"C_026\",\"Title\":\"SOP Guidelines check\"}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'SOP Guidelines check', 'SOP Guidelines check', 'SOP Guidelines check', (SELECT CRT_Id FROM Content.ContentRenderType WHERE CRT_Name = 'xlsx'));

INSERT INTO `CustomFunction` (`CF_Name`, `CF_Friendly_Name`, `CF_Lambda_Module_Name`, `CF_Lambda_Class_Name`, `CF_Prompt_Code`, `CF_Input_Widget`, `CF_Title`, `CAC_Description`, `CAC_Filename`, `CRT_Id`) VALUES ('Generate training assessment sheet function', 'Generate training assessment sheet function', 'generate_training_assessment_sheet_lambda','GenerateTrainingAssessmentSheetLambda', 'C_027', '{\"Generate training assessment sheet function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"pdf\",\"Code\":\"C_027\",\"Title\":\"Generate training assessment sheet\",\"header\":[{\"identifier\":\"header_image\",\"label\":\"Header Image\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[\"png\",\"jpg\",\"jpeg\"],\"type\":\"input\"}],\"footer\":[{\"identifier\":\"footer_text\",\"label\":\"Footer Text\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[],\"type\":\"text\"}]}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'Training assessment sheet', 'Presenting your training assessment sheet', 'Training assessment sheet', (SELECT CRT_Id FROM Content.ContentRenderType WHERE CRT_Name = 'pdf'));

INSERT INTO `CustomFunction` (`CF_Name`, `CF_Friendly_Name`, `CF_Lambda_Module_Name`, `CF_Lambda_Class_Name`, `CF_Prompt_Code`, `CF_Input_Widget`, `CF_Title`, `CAC_Description`, `CAC_Filename`, `CRT_Id`) VALUES ('Generate SOP summary function', 'Generate SOP summary function', 'generate_sop_summary_lambda','GenerateSOPSummaryLambda', 'C_028', '{\"Generate SOP summary function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"qna\",\"Code\":\"C_028\",\"Title\":\"Generate SOP summary\",\"header\":[{\"identifier\":\"header_image\",\"label\":\"Header Image\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[\"png\",\"jpg\",\"jpeg\"],\"type\":\"input\"}],\"footer\":[{\"identifier\":\"footer_text\",\"label\":\"Footer Text\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[],\"type\":\"text\"}]}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'SOP Summary', 'Presenting your SOP summary', 'SOP Summary', (SELECT CRT_Id FROM Content.ContentRenderType WHERE CRT_Name = 'qna'));
/*!40000 ALTER TABLE `CustomFunction` ENABLE KEYS */;
/*!40000 ALTER TABLE `Content`.`ContentRenderType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `CustomAction`
--

LOCK TABLES `CustomAction` WRITE, `CustomFunction` WRITE, `CustomActionStatus` WRITE, `AuthServer`.`User` WRITE, `ActionTypes` WRITE, `AuthServer`.`Functions` WRITE;
/*!40000 ALTER TABLE `CustomAction` DISABLE KEYS */;
/*!40000 ALTER TABLE `CustomFunction` DISABLE KEYS */;
/*!40000 ALTER TABLE `CustomActionStatus` DISABLE KEYS */;
/*!40000 ALTER TABLE `AuthServer`.`User` DISABLE KEYS */;
/*!40000 ALTER TABLE `AuthServer`.`Functions` DISABLE KEYS */;
INSERT INTO `CustomAction` (`CA_Name`, `CF_Id`, `CA_Input_Widget`, `CA_Title`, `CA_Description`, `CA_Filename`, `UH_Id`, `CAS_Id`, `CA_Created_On_Timestamp`, `AT_Id`, `FN_Id`) VALUES ('SOP hygiene check', (SELECT CF_Id FROM CustomFunction WHERE CF_Name = 'SOP hygiene check function'), '{\"SOP hygiene check function\": [{\"Function_Name\": \"Generic_Action\", \"Output_Data\": [{\"Title\": \"SOP hygiene check\", \"Code\": \"C_023\", \"Output_Type\": \"xlsx\"}], \"Task_Function\": \"CAB\", \"Input_Data\": null, \"Is_Add\": false}]}', 'SOP hygiene check', 'Presenting you SOP hygiene check result', 'Hygiene report', (SELECT UH_Id FROM AuthServer.User WHERE UH_LoginName = "queryfic.admin"), (SELECT CAS_Id FROM CustomActionStatus WHERE CAS_Name = "show"), '2024-10-15 09:25:19', (SELECT AT_Id FROM ActionTypes WHERE AT_Name = "custom"), (SELECT FN_Id FROM AuthServer.Functions WHERE FN_name = "SOPhygienecheckCustomActionFunction"));

INSERT INTO `CustomAction` (`CA_Name`, `CF_Id`, `CA_Input_Widget`, `CA_Title`, `CA_Description`, `CA_Filename`, `UH_Id`, `CAS_Id`, `CA_Created_On_Timestamp`, `AT_Id`, `FN_Id`) VALUES ('Generate semantic sections', (SELECT CF_Id FROM CustomFunction WHERE CF_Name = 'Generate semantic sections function'), '{\"Generate semantic sections function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"xlsx\",\"Code\":\"C_025\",\"Title\":\"Generate semantic sections\"}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'Generate semantic sections', 'Semantic sections', 'Semantic sections', (SELECT UH_Id FROM AuthServer.User WHERE UH_LoginName = "queryfic.admin"), (SELECT CAS_Id FROM CustomActionStatus WHERE CAS_Name = "show"), '2024-10-15 09:25:19', (SELECT AT_Id FROM ActionTypes WHERE AT_Name = "custom"), (SELECT FN_Id FROM AuthServer.Functions WHERE FN_name = "GeneratesemanticsectionsCustomActionFunction"));

INSERT INTO `CustomAction` (`CA_Name`, `CF_Id`, `CA_Input_Widget`, `CA_Title`, `CA_Description`, `CA_Filename`, `UH_Id`, `CAS_Id`, `CA_Created_On_Timestamp`, `AT_Id`, `FN_Id`) VALUES ('SOP Guidelines check', (SELECT CF_Id FROM CustomFunction WHERE CF_Name = 'SOP Guidelines check function'), '{\"SOP Guidelines check function\":[{\"Is_Add\":false,\"Input_Data\": null,\"Output_Data\":[{\"Output_Type\":\"xlsx\",\"Code\":\"C_026\",\"Title\":\"SOP Guidelines check\"}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'SOP Guidelines check', 'SOP Guidelines check', 'SOP Guidelines check', (SELECT UH_Id FROM AuthServer.User WHERE UH_LoginName = "queryfic.admin"), (SELECT CAS_Id FROM CustomActionStatus WHERE CAS_Name = "show"), '2024-10-15 09:25:19', (SELECT AT_Id FROM ActionTypes WHERE AT_Name = "custom"), (SELECT FN_Id FROM AuthServer.Functions WHERE FN_name = "SOPGuidelinescheckCustomActionFunction"));

INSERT INTO `CustomAction` (`CA_Name`, `CF_Id`, `CA_Input_Widget`, `CA_Title`, `CA_Description`, `CA_Filename`, `CA_Output_Variable_Name`, `UH_Id`, `CAS_Id`, `CA_Created_On_Timestamp`, `AT_Id`, `FN_Id`) VALUES ('Training assessment sheet', (SELECT CF_Id FROM CustomFunction WHERE CF_Name = 'Generate training assessment sheet function'), '{\"Generate training assessment sheet function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"pdf\",\"Code\":\"C_027\",\"Title\":\"Generate training assessment sheet\",\"header\":[{\"identifier\":\"header_image\",\"label\":\"Header Image\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[\"png\",\"jpg\",\"jpeg\"],\"type\":\"input\"}],\"footer\":[{\"identifier\":\"footer_text\",\"label\":\"Footer Text\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[],\"type\":\"text\"}]}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'Training assessment sheet', 'Presenting your training assessment sheet', 'Training assessment sheet', 'Training assessment sheet - {filename} - {datetime}', (SELECT UH_Id FROM AuthServer.User WHERE UH_LoginName = "queryfic.admin"), (SELECT CAS_Id FROM CustomActionStatus WHERE CAS_Name = "show"), '2025-03-26 06:22:38', (SELECT AT_Id FROM ActionTypes WHERE AT_Name = "custom"), (SELECT FN_Id FROM AuthServer.Functions WHERE FN_name = "TrainingassessmentsheetCustomActionFunction"));

INSERT INTO `CustomAction` (`CA_Name`, `CF_Id`, `CA_Input_Widget`, `CA_Title`, `CA_Description`, `CA_Filename`, `CA_Output_Variable_Name`, `UH_Id`, `CAS_Id`, `CA_Created_On_Timestamp`, `AT_Id`, `FN_Id`) VALUES ('SOP Summary', (SELECT CF_Id FROM CustomFunction WHERE CF_Name = 'Generate SOP summary function'), '{\"Generate SOP summary function\":[{\"Is_Add\":false,\"Input_Data\":null,\"Output_Data\":[{\"Output_Type\":\"qna\",\"Code\":\"C_028\",\"Title\":\"Generate SOP summary\",\"header\":[{\"identifier\":\"header_image\",\"label\":\"Header Image\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[\"png\",\"jpg\",\"jpeg\"],\"type\":\"input\"}],\"footer\":[{\"identifier\":\"footer_text\",\"label\":\"Footer Text\",\"short_description\":\"\",\"long_description\":\"\",\"required\":false,\"allowed_file_format\":[],\"type\":\"text\"}]}],\"Task_Function\":\"CAB\",\"Function_Name\":\"Generic_Action\"}]}', 'SOP Summary', 'Presenting your SOP summary', 'SOP Summary', 'SOP Summary - {filename} - {datetime}', (SELECT UH_Id FROM AuthServer.User WHERE UH_LoginName = "queryfic.admin"), (SELECT CAS_Id FROM CustomActionStatus WHERE CAS_Name = "show"), '2025-03-29 06:03:31', (SELECT AT_Id FROM ActionTypes WHERE AT_Name = "custom"), (SELECT FN_Id FROM AuthServer.Functions WHERE FN_name = "SOPSummaryCustomActionFunction"));
/*!40000 ALTER TABLE `CustomAction` ENABLE KEYS */;
/*!40000 ALTER TABLE `CustomFunction` ENABLE KEYS */;
/*!40000 ALTER TABLE `CustomActionStatus` ENABLE KEYS */;
/*!40000 ALTER TABLE `AuthServer`.`User` ENABLE KEYS */;
/*!40000 ALTER TABLE `AuthServer`.`Functions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `CustomActionModuleMapping`
--

LOCK TABLES `CustomActionModuleMapping` WRITE, `CustomAction` WRITE, `QueryficBrowser` WRITE, `Knowledge`.`DocumentType` WRITE, `Knowledge`.`FolderType` WRITE;
/*!40000 ALTER TABLE `CustomActionModuleMapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `CustomAction` DISABLE KEYS */;
/*!40000 ALTER TABLE `QueryficBrowser` DISABLE KEYS */;
/*!40000 ALTER TABLE `Knowledge`.`DocumentType` DISABLE KEYS */;
/*!40000 ALTER TABLE `Knowledge`.`FolderType` DISABLE KEYS */;

-- SOP hygiene check

-- Document Browser

INSERT INTO `CustomActionModuleMapping` (`CA_Id`, `QB_Id`, `DT_Id`) VALUES ((SELECT CA_Id FROM CustomAction WHERE CA_Name = 'SOP hygiene check'), (SELECT QB_Id From QueryficBrowser WHERE QB_Name = 'Document Browser'), (SELECT DT_Id FROM Knowledge.DocumentType WHERE DT_Name = 'SoP'));

/*!40000 ALTER TABLE `CustomActionModuleMapping` ENABLE KEYS */;
/*!40000 ALTER TABLE `CustomAction` ENABLE KEYS */;
/*!40000 ALTER TABLE `QueryficBrowser` ENABLE KEYS */;
/*!40000 ALTER TABLE `Knowledge`.`DocumentType` ENABLE KEYS */;
/*!40000 ALTER TABLE `Knowledge`.`FolderType` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `InitAction`
--

LOCK TABLES `InitAction` WRITE;
/*!40000 ALTER TABLE `InitAction` DISABLE KEYS */;
INSERT INTO `InitAction` (`IA_Name`, `IA_Friendly_Name`, `IA_Lambda_Module_Name`, `IA_Lambda_Class_Name`) 
VALUES ('Preinvocation For SOP Hygiene Check', 'Preinvocation For SOP Hygiene Check', 'preinvocation_for_sop_hygiene_check_lambda', 'PreinvocationForSopHygieneCheckLambda');

INSERT INTO `InitAction` (`IA_Name`, `IA_Friendly_Name`, `IA_Lambda_Module_Name`, `IA_Lambda_Class_Name`) 
VALUES ('Semantic sections pre-invoke action', 'Semantic sections pre-invoke action', 'generate_semantic_section_widget_lambda', 'GenerateSemanticSectionWidgetLambda');

INSERT INTO `InitAction` (`IA_Name`, `IA_Friendly_Name`, `IA_Lambda_Module_Name`, `IA_Lambda_Class_Name`) 
VALUES ('SOP guidelines check pre-invoke action', 'SOP guidelines check pre-invoke action', 'sop_guidelines_check_widget_lambda', 'SOPGuidelinesCheckWidgetLambda');

INSERT INTO `InitAction` (`IA_Name`, `IA_Friendly_Name`, `IA_Lambda_Module_Name`, `IA_Lambda_Class_Name`) 
VALUES ('Training assessment sheet pre-invoke action', 'Training assessment sheet pre-invoke action', 'generate_training_assessment_sheet_widget_lambda', 'GenerateTrainingAssessmentSheetWidgetLambda');

INSERT INTO `InitAction` (`IA_Name`, `IA_Friendly_Name`, `IA_Lambda_Module_Name`, `IA_Lambda_Class_Name`) 
VALUES ('SOP summary pre-invoke action', 'SOP summary pre-invoke action', 'generate_summary_widget_lambda', 'GenerateSummaryWidgetLambda');

INSERT INTO `InitAction` (`IA_Name`, `IA_Friendly_Name`, `IA_Lambda_Module_Name`, `IA_Lambda_Class_Name`) 
VALUES ('Generate chronology data widget', 'Generate chronology data widget', 'generate_chronology_widget_lambda', 'GenerateChronologyWidgetLambda');
/*!40000 ALTER TABLE `InitAction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `CustomActionInitMapping`
--

LOCK TABLES `CustomActionInitMapping` WRITE, `CustomAction` WRITE, `InitAction` WRITE;
/*!40000 ALTER TABLE `CustomActionInitMapping` DISABLE KEYS */;
/*!40000 ALTER TABLE `CustomAction` DISABLE KEYS */;
/*!40000 ALTER TABLE `InitAction` DISABLE KEYS */;
INSERT INTO `CustomActionInitMapping` (`CA_Id`, `IA_Id`) VALUES ((SELECT CA_Id FROM CustomAction WHERE CA_Name = "SOP hygiene check"), (SELECT IA_Id FROM InitAction WHERE IA_Name = "Preinvocation For SOP Hygiene Check"));

INSERT INTO `CustomActionInitMapping` (`CA_Id`, `IA_Id`) VALUES ((SELECT CA_Id FROM CustomAction WHERE CA_Name = "Generate semantic sections"), (SELECT IA_Id FROM InitAction WHERE IA_Name = "Semantic sections pre-invoke action"));

INSERT INTO `CustomActionInitMapping` (`CA_Id`, `IA_Id`) VALUES ((SELECT CA_Id FROM CustomAction WHERE CA_Name = "SOP Guidelines check"), (SELECT IA_Id FROM InitAction WHERE IA_Name = "SOP guidelines check pre-invoke action"));

INSERT INTO `CustomActionInitMapping` (`CA_Id`, `IA_Id`) VALUES ((SELECT CA_Id FROM CustomAction WHERE CA_Name = "Training assessment sheet"), (SELECT IA_Id FROM InitAction WHERE IA_Name = "Training assessment sheet pre-invoke action"));

INSERT INTO `CustomActionInitMapping` (`CA_Id`, `IA_Id`) VALUES ((SELECT CA_Id FROM CustomAction WHERE CA_Name = "SOP Summary"), (SELECT IA_Id FROM InitAction WHERE IA_Name = "SOP summary pre-invoke action"));
/*!40000 ALTER TABLE `CustomActionInitMapping` ENABLE KEYS */;
/*!40000 ALTER TABLE `CustomAction` ENABLE KEYS */;
/*!40000 ALTER TABLE `InitAction` ENABLE KEYS */;
UNLOCK TABLES;
