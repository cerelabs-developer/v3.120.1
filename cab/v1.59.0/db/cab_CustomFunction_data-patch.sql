--
-- Dumping data for table `CustomFunction`
--

LOCK TABLES `CustomFunction` WRITE, `Content`.`ContentRenderType` WRITE;
/*!40000 ALTER TABLE `CustomFunction` DISABLE KEYS */;
/*!40000 ALTER TABLE `Content`.`ContentRenderType` DISABLE KEYS */;

INSERT INTO `CustomFunction` (`CF_Name`, `CF_Friendly_Name`, `CF_Lambda_Module_Name`, `CF_Lambda_Class_Name`, `CF_Prompt_Code`, `CF_Input_Widget`, `CF_Title`, `CAC_Description`, `CAC_Filename`, `CRT_Id`) VALUES ('Analyse Contract', 'Analyse Contract Function', 'analyse_contract_lambda','AnalyseContractLambda', 'C_049', '{\n    \"Analyse Contract\": [\n        {\n            \"Is_Add\": false,\n            \"Input_Data\": null,\n            \"Output_Data\": [\n                {\n                    \"Output_Type\": \"docx\",\n                    \"Code\": \"C_049\",\n                    \"Title\": \"Analyse Contract\"\n                }\n            ],\n            \"Task_Function\": \"Analyse_Contract\",\n            \"Function_Name\": \"Generic_Action\"\n        }\n    ]\n}', 'Analyse Contract', 'Presenting the tool for analysing the contract', 'Analyse Contract', (SELECT CRT_Id FROM Content.ContentRenderType WHERE CRT_Name = 'docx'));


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

INSERT INTO `CustomAction` (`CA_Name`,`CF_Id`,`CA_Input_Widget`,`CA_Title`,`CA_Description`,`CA_Filename`, `UH_Id`,`CAS_Id`,`CA_Created_On_Timestamp`,`CA_Updated_On_Timestamp`,`AT_Id`,`FN_Id`) VALUES ( 'Analyse Contract', (SELECT CF_Id FROM CustomFunction WHERE CF_Name = 'Analyse Contract'), _binary '{\n    \"Analyse Contract\": [\n        {\n            \"Is_Add\": false,\n            \"Input_Data\": null,\n            \"Output_Data\": [\n                {\n                    \"Output_Type\": \"docx\",\n                    \"Code\": \"C_049\",\n                    \"Title\": \"Analyse Contract\"\n                }\n            ],\n            \"Task_Function\": \"Analyse_Contract\",\n            \"Function_Name\": \"Generic_Action\"\n        }\n    ]\n}', 'Analyse Contract', 'Analysis of contract', 'AnalyseContract', (SELECT UH_Id FROM AuthServer.User WHERE UH_LoginName = 'queryfic.admin'), (SELECT CAS_Id FROM CustomActionStatus WHERE CAS_Name = 'show'), '2025-12-31 11:57:00', NULL, (SELECT AT_Id FROM ActionTypes WHERE AT_Name = 'custom'), (SELECT FN_Id FROM AuthServer.Functions WHERE FN_name = 'Analyse_Contract') );
/*!40000 ALTER TABLE `CustomAction` ENABLE KEYS */;
/*!40000 ALTER TABLE `CustomFunction` ENABLE KEYS */;
/*!40000 ALTER TABLE `CustomActionStatus` ENABLE KEYS */;
/*!40000 ALTER TABLE `AuthServer`.`User` ENABLE KEYS */;
/*!40000 ALTER TABLE `AuthServer`.`Functions` ENABLE KEYS */;
UNLOCK TABLES;