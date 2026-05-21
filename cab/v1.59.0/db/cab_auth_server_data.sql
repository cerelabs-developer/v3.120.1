--
-- Dumping data for table `Functions`
--

/*!40000 ALTER TABLE `Functions` DISABLE KEYS */;
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('Generic_QBasedExtract',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('CAB',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ComparisonofstandardsCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('SummaryinnumberedlistformatCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('DetailofthedocumentCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AdvanceExtractCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AdvanceQueryCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AskqueryficCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('GeneratechronologyCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('GenericcontractscomparisonCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ComparecontractsCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('PerformwebcrawlingCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('CompareAMCCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AutogenerationofQuestionBankforSoPCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('FindreferencesCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AdvanceExtractindocxCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AutogenerationofQuestionBankindocxCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('GenerateorgchartgeneralCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AutogenerationofAssessmentSheetindocxCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('CoverageverificationCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('DocumentversioncomparisonCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ComparisonagainststandardCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('AddfiletocontentCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ExtractInformationfromContractCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('UploadfileCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ExtracthighlightsCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('GeneratechronologyinpdfCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('Hygiene_Check_Correction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('IdentifyIndependentClaimAndCategoryForPDFFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('IdentifyIndependentClaimAndCategoryForHtmlFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('GeneratePatentFocusFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('IdentifyIUPACnameforStructuralFormulaFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('PerformText2SQLCustomActionFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ProcessPatentFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('Patent_Processing',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ThinkGhar_User_Questionnaire',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('GenerateListingCustomFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('BDSProjectTypeFunction',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('ThinkGhar_Consultant_Generate_Final_Report',1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('Responsibility_Extracts', 1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('SOPExtractsProjectTypeFunction', 1); 
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('SOP_Guideline_Check', 1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('SOP_Hygiene_Check', 1);
INSERT INTO `Functions` (`FN_Name`, `BU_Id`) VALUES ('Training_Assessment_Sheet', 1);
/*!40000 ALTER TABLE `Functions` ENABLE KEYS */;

--
-- Dumping data for table `RoleFunctions`
--

/*!40000 ALTER TABLE `RoleFunctions` DISABLE KEYS */;
INSERT INTO `RoleFunctions` (`RH_Id`, `F_Id`) 
VALUES ((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ComparisonofstandardsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SummaryinnumberedlistformatCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="DetailofthedocumentCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceExtractCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceQueryCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AskqueryficCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratechronologyCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GenericcontractscomparisonCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ComparecontractsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="PerformwebcrawlingCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="CompareAMCCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofQuestionBankforSoPCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="FindreferencesCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceExtractindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofQuestionBankindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GenerateorgchartgeneralCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofAssessmentSheetindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="CoverageverificationCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="DocumentversioncomparisonCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ComparisonagainststandardCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="AddfiletocontentCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ExtractInformationfromContractCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="UploadfileCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ExtracthighlightsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratechronologyinpdfCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="Hygiene_Check_Correction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIndependentClaimAndCategoryForPDFFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIndependentClaimAndCategoryForHtmlFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratePatentFocusFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIUPACnameforStructuralFormulaFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="PerformText2SQLCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ProcessPatentFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="Patent_Processing")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="ThinkGhar_User_Questionnaire")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="GenerateListingCustomFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="BDSProjectTypeFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="Responsibility_Extracts")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOPExtractsProjectTypeFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOP_Guideline_Check")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="SOP_Hygiene_Check")),
((SELECT RH_Id from Role WHERE RH_RoleName="Admin"), (SELECT FN_Id from Functions WHERE FN_Name="Training_Assessment_Sheet")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ComparisonofstandardsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SummaryinnumberedlistformatCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="DetailofthedocumentCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceExtractCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceQueryCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AskqueryficCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratechronologyCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GenericcontractscomparisonCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ComparecontractsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="PerformwebcrawlingCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="CompareAMCCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofQuestionBankforSoPCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="FindreferencesCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceExtractindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofQuestionBankindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GenerateorgchartgeneralCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofAssessmentSheetindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="CoverageverificationCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="DocumentversioncomparisonCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ComparisonagainststandardCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="AddfiletocontentCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ExtractInformationfromContractCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="UploadfileCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ExtracthighlightsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratechronologyinpdfCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="Hygiene_Check_Correction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIndependentClaimAndCategoryForPDFFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIndependentClaimAndCategoryForHtmlFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratePatentFocusFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIUPACnameforStructuralFormulaFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="PerformText2SQLCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ProcessPatentFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="Patent_Processing")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="ThinkGhar_User_Questionnaire")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="GenerateListingCustomFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="BDSProjectTypeFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="Responsibility_Extracts")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOPExtractsProjectTypeFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOP_Guideline_Check")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="SOP_Hygiene_Check")),
((SELECT RH_Id from Role WHERE RH_RoleName="Demo"), (SELECT FN_Id from Functions WHERE FN_Name="Training_Assessment_Sheet")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ComparisonofstandardsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SummaryinnumberedlistformatCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="DetailofthedocumentCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceExtractCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceQueryCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AskqueryficCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratechronologyCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GenericcontractscomparisonCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ComparecontractsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="PerformwebcrawlingCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="CompareAMCCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofQuestionBankforSoPCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="FindreferencesCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AdvanceExtractindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofQuestionBankindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GenerateorgchartgeneralCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AutogenerationofAssessmentSheetindocxCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="CoverageverificationCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="DocumentversioncomparisonCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ComparisonagainststandardCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="AddfiletocontentCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ExtractInformationfromContractCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="UploadfileCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ExtracthighlightsCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratechronologyinpdfCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="Hygiene_Check_Correction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIndependentClaimAndCategoryForPDFFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIndependentClaimAndCategoryForHtmlFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GeneratePatentFocusFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="IdentifyIUPACnameforStructuralFormulaFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="PerformText2SQLCustomActionFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ProcessPatentFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="Patent_Processing")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="ThinkGhar_User_Questionnaire")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="GenerateListingCustomFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="BDSProjectTypeFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="Responsibility_Extracts")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOPExtractsProjectTypeFunction")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOP_Guideline_Check")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="SOP_Hygiene_Check")),
((SELECT RH_Id from Role WHERE RH_RoleName="Client"), (SELECT FN_Id from Functions WHERE FN_Name="Training_Assessment_Sheet"));

/*!40000 ALTER TABLE `RoleFunctions` ENABLE KEYS */;
