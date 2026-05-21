

DELIMITER ;;
DROP PROCEDURE IF EXISTS `Temp_MigrationProcedure`;
CREATE PROCEDURE `Temp_MigrationProcedure`()
BEGIN
	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'vib-filter-and-search-vectors-lambda_1.0.3') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='vib-filter-and-search-vectors-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('vib-filter-and-search-vectors-lambda','vib-filter-and-search-vectors-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'vib-filter-and-search-vectors-lambda'),'vib-filter-and-search-vectors-lambda_1.0.3','vib-filter-and-search-vectors-lambda_1.0.3','{"module":"vib_filter_and_search_vectors_lambda","class":"VIBFilterAndSearchVectorsLambda"}','1.0.3',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'vib-response-formatter-lambda_1.0.5') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='vib-response-formatter-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('vib-response-formatter-lambda','vib-response-formatter-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'vib-response-formatter-lambda'),'vib-response-formatter-lambda_1.0.5','vib-response-formatter-lambda_1.0.5','{"module":"vib_response_formatter_lambda","class":"VIBResponseFormatterLambda"}','1.0.5',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'vib-generate-prompt-lambda_1.1.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='vib-generate-prompt-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('vib-generate-prompt-lambda','vib-generate-prompt-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'vib-generate-prompt-lambda'),'vib-generate-prompt-lambda_1.1.0','vib-generate-prompt-lambda_1.1.0','{"module":"vib_generate_prompt_lambda","class":"VIBGeneratePromptLambda"}','1.1.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	
	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'epc-legal-team-summary-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='epc-legal-team-summary-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('epc-legal-team-summary-lambda','epc-legal-team-summary-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'epc-legal-team-summary-lambda'),'epc-legal-team-summary-lambda_1.0.0','epc-legal-team-summary-lambda_1.0.0','{"module":"epc_legal_team_summary_lambda","class":"EPCLegalTeamSummaryLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'epc-execution-team-summary-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='epc-execution-team-summary-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('epc-execution-team-summary-lambda','epc-execution-team-summary-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'epc-execution-team-summary-lambda'),'epc-execution-team-summary-lambda_1.0.0','epc-execution-team-summary-lambda_1.0.0','{"module":"epc_execution_team_summary_lambda","class":"EPCExecutionTeamSummaryLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;
	
	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'generic-contract-comparison-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='generic-contract-comparison-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('generic-contract-comparison-lambda','generic-contract-comparison-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'generic-contract-comparison-lambda'),'generic-contract-comparison-lambda_1.0.0','generic-contract-comparison-lambda_1.0.0','{"module":"generic_contract_comparison_lambda","class":"GenericContractComparisonLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'odcs-generic-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='odcs-generic-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('odcs-generic-lambda','odcs-generic-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'odcs-generic-lambda'),'odcs-generic-lambda_1.0.0','odcs-generic-lambda_1.0.0','{"module":"odcs_generic_lambda","class":"OdcsGenericLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;
	
	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'contract-comparison-lambda-for-godrej_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='contract-comparison-lambda-for-godrej') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('contract-comparison-lambda-for-godrej','contract-comparison-lambda-for-godrej',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'contract-comparison-lambda-for-godrej'),'contract-comparison-lambda-for-godrej_1.0.0','contract-comparison-lambda-for-godrej_1.0.0','{"module":"contract_comparison_lambda_for_godrej","class":"ContractComparisonLambdaForGodrej"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'qa-response-formatter-for-sql-data_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='qa-response-formatter-for-sql-data') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('qa-response-formatter-for-sql-data','qa-response-formatter-for-sql-data',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'qa-response-formatter-for-sql-data'),'qa-response-formatter-for-sql-data_1.0.0','qa-response-formatter-for-sql-data_1.0.0','{"module":"qa_response_formatter_for_sql_data","class":"QAResponseFormatterForSQLData"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'qa-retrieve-schema-for-tabular-data_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='qa-retrieve-schema-for-tabular-data') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('qa-retrieve-schema-for-tabular-data','qa-retrieve-schema-for-tabular-data',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'qa-retrieve-schema-for-tabular-data'),'qa-retrieve-schema-for-tabular-data_1.0.0','qa-retrieve-schema-for-tabular-data_1.0.0','{"module":"qa_retrieve_schema_for_tabular_data","class":"QARetrieveSchemaForTabularData"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'qa-retrieve-sql-query-for-tabular-data_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='qa-retrieve-sql-query-for-tabular-data') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('qa-retrieve-sql-query-for-tabular-data','qa-retrieve-sql-query-for-tabular-data',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'qa-retrieve-sql-query-for-tabular-data'),'qa-retrieve-sql-query-for-tabular-data_1.0.0','qa-retrieve-sql-query-for-tabular-data_1.0.0','{"module":"qa_retrieve_sql_query_for_tabular_data","class":"QARetrieveSQLQueryForTabularData"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'generate-text-embedding-using-ada-002-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='generate-text-embedding-using-ada-002-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('generate-text-embedding-using-ada-002-lambda','generate-text-embedding-using-ada-002-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'generate-text-embedding-using-ada-002-lambda'),'generate-text-embedding-using-ada-002-lambda_1.0.0','generate-text-embedding-using-ada-002-lambda_1.0.0','{"module":"generate_text_embedding_using_ada_002_lambda","class":"GenerateTextEmbeddingUsingAda002Lambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'generate-text-embedding-using-gte-large-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='generate-text-embedding-using-gte-large-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('generate-text-embedding-using-gte-large-lambda','generate-text-embedding-using-gte-large-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'generate-text-embedding-using-gte-large-lambda'),'generate-text-embedding-using-gte-large-lambda_1.0.0','generate-text-embedding-using-gte-large-lambda_1.0.0','{"module":"generate_text_embedding_using_gte_large_lambda","class":"GenerateTextEmbeddingUsingGteLargeLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

	IF NOT EXISTS(SELECT CV_Code FROM ComponentVersion WHERE CV_Code = 'generic-annual-report-lambda_1.0.0') THEN
		IF NOT EXISTS(SELECT C_Name FROM Component WHERE C_Name='generic-annual-report-lambda') THEN
			INSERT INTO Component (C_SourceRepoName,C_Name,CPT_Id,CM_Parameters) VALUES ('generic-annual-report-lambda','generic-annual-report-lambda',1,null);
		END IF;
			INSERT INTO ComponentVersion (C_Id,CV_Code,CV_SourceRepoName,CV_KSL,CV_Version,CV_DeployableLink,CV_InvocationURL,CV_Manifest,CV_Parameters) VALUES ((SELECT C_Id FROM Component WHERE C_Name= 'generic-annual-report-lambda'),'generic-annual-report-lambda_1.0.0','generate-text-embedding-using-gte-large-lambda_1.0.0','{"module":"generic_annual_report_lambda","class":"GenericAnnualReportLambda"}','1.0.0',null,null,'{"environmentVariable": " "}',null);
	END IF;

END;;
DELIMITER ;
Call `Temp_MigrationProcedure`();
DROP PROCEDURE IF EXISTS `Temp_MigrationProcedure`;

