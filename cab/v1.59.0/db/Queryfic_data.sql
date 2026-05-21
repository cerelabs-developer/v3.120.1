--
-- Dumping data for table `OrganizationContentLlmMapping`
--

LOCK TABLES `OrganizationContentLlmMapping` WRITE, `AuthServer`.`Organization` WRITE, `Content`.`ContentType` WRITE, `LargeLanguageModel` WRITE;
/*!40000 ALTER TABLE `OrganizationContentLlmMapping` DISABLE KEYS */;
INSERT INTO `OrganizationContentLlmMapping` (`OH_Id`, `CT_Id`, `LLM_Id`) VALUES ((SELECT OH_Id FROM `AuthServer`.`Organization` WHERE OH_Name = "Cere Labs"), (SELECT CT_Id FROM `Content`.`ContentType` WHERE CT_Name = "non_rag"), (SELECT LLM_Id FROM `LargeLanguageModel` WHERE LLM_Friendly_Name = "gpt 4o global"));

INSERT INTO `OrganizationContentLlmMapping` (`OH_Id`, `CT_Id`, `LLM_Id`) VALUES ((SELECT OH_Id FROM `AuthServer`.`Organization` WHERE OH_Name = "Cere Labs"), (SELECT CT_Id FROM `Content`.`ContentType` WHERE CT_Name = "excel_qa"), (SELECT LLM_Id FROM `LargeLanguageModel` WHERE LLM_Friendly_Name = "gpt 4o global"));

INSERT INTO `OrganizationContentLlmMapping` (`OH_Id`, `CT_Id`, `LLM_Id`) VALUES ((SELECT OH_Id FROM `AuthServer`.`Organization` WHERE OH_Name = "Cere Labs"), (SELECT CT_Id FROM `Content`.`ContentType` WHERE CT_Name = "extract_information_using_predefined_questions"), (SELECT LLM_Id FROM `LargeLanguageModel` WHERE LLM_Friendly_Name = "gpt 4o global"));

INSERT INTO `OrganizationContentLlmMapping` (`OH_Id`, `CT_Id`, `LLM_Id`) VALUES ((SELECT OH_Id FROM `AuthServer`.`Organization` WHERE OH_Name = "Cere Labs"), (SELECT CT_Id FROM `Content`.`ContentType` WHERE CT_Name = "sop_hygiene_check"), (SELECT LLM_Id FROM `LargeLanguageModel` WHERE LLM_Friendly_Name = "gpt 4o global"));

INSERT INTO `OrganizationContentLlmMapping` (`OH_Id`, `CT_Id`, `LLM_Id`) VALUES ((SELECT OH_Id FROM `AuthServer`.`Organization` WHERE OH_Name = "Cere Labs"), (SELECT CT_Id FROM `Content`.`ContentType` WHERE CT_Name = "batch_mode"), (SELECT LLM_Id FROM `LargeLanguageModel` WHERE LLM_Friendly_Name = "cere-gpt-4o-batch-global"));
/*!40000 ALTER TABLE `OrganizationContentLlmMapping` ENABLE KEYS */;
UNLOCK TABLES;
