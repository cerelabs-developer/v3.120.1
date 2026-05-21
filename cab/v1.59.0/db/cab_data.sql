-- ModuleHeader Table
-- M
INSERT INTO `ModuleHeader` (MH_Name, MTH_Id, MH_Parameter)
SELECT * FROM (SELECT 'CABMetadataReader' AS MH_Name, (select MTH_Id from ModuleType where MTH_Name = "GeneralModule") AS MTH_Id, '{\"execution\":{\"type\":\"service\"},\"communication\":{\"type\":\"amqp\"},\"Inputs\":[],\"outputs\":[],\"DataPath\":{\"DataRoot\":\"\",\"TDRoot\":\".Custom_Action_Bot_Transaction_Data\"}}' AS MH_Parameter) AS temp
WHERE NOT EXISTS (SELECT MH_Name FROM ModuleHeader WHERE MH_Name = 'CABMetadataReader') LIMIT 1;
-- 
-- 
INSERT INTO `ModuleHeader` (MH_Name, MTH_Id, MH_Parameter)
SELECT * FROM (SELECT 'CABGenerateOndemandContent' AS MH_Name, (select MTH_Id from ModuleType where MTH_Name = "GeneralModule") AS MTH_Id, '{\"execution\":{\"type\":\"service\"},\"communication\":{\"type\":\"amqp\"},\"Inputs\":[],\"outputs\":[],\"DataPath\":{\"DataRoot\":\"\",\"TDRoot\":\".Custom_Action_Bot_Transaction_Data\"}}' AS MH_Parameter) AS temp
WHERE NOT EXISTS (SELECT MH_Name FROM ModuleHeader WHERE MH_Name = 'CABGenerateOndemandContent') LIMIT 1;
-- 
-- 
INSERT INTO `ModuleHeader` (MH_Name, MTH_Id, MH_Parameter)
SELECT * FROM (SELECT 'CABDataAggregator' AS MH_Name, (select MTH_Id from ModuleType where MTH_Name = "GeneralModule") AS MTH_Id, '{\"execution\":{\"type\":\"service\"},\"communication\":{\"type\":\"amqp\"},\"Inputs\":[],\"outputs\":[],\"DataPath\":{\"DataRoot\":\"\",\"TDRoot\":\".Custom_Action_Bot_Transaction_Data\"}}' AS MH_Parameter) AS temp
WHERE NOT EXISTS (SELECT MH_Name FROM ModuleHeader WHERE MH_Name = 'CABDataAggregator') LIMIT 1;
-- 
-- 
-- 
INSERT INTO `ModuleHeader` (MH_Name, MTH_Id, MH_Parameter)
SELECT * FROM (SELECT 'CABErrorHandler' AS MH_Name, (select MTH_Id from ModuleType where MTH_Name = "GeneralModule") AS MTH_Id, '{\"execution\":{\"type\":\"service\"},\"communication\":{\"type\":\"amqp\"},\"Inputs\":[],\"outputs\":[],\"DataPath\":{\"DataRoot\":\"\",\"TDRoot\":\".Custom_Action_Bot_Transaction_Data\"}}' AS MH_Parameter) AS temp
WHERE NOT EXISTS (SELECT MH_Name FROM ModuleHeader WHERE MH_Name = 'CABErrorHandler') LIMIT 1;
-- 
-- procedure for inserting data in ModuleStatus

DROP PROCEDURE IF EXISTS `temp_proc_module_status`;
DELIMITER ;;
CREATE PROCEDURE `temp_proc_module_status`()
BEGIN
DEClARE temp_mh_id bigint DEFAULT 0;
-- 
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABMetadataReader' into temp_mh_id;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABMetadataReader_Success' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Success") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABMetadataReader_Success') LIMIT 1;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABMetadataReader_Fail' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Fail") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABMetadataReader_Fail') LIMIT 1;
-- 
-- 
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABGenerateOndemandContent' into temp_mh_id;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABGenerateOndemandContent_Success' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Success") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABGenerateOndemandContent_Success') LIMIT 1;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABGenerateOndemandContent_Fail' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Fail") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABGenerateOndemandContent_Fail') LIMIT 1;
-- 

-- 
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABDataAggregator' into temp_mh_id;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABDataAggregator_Success' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Success") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABDataAggregator_Success') LIMIT 1;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABDataAggregator_Fail' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Fail") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABDataAggregator_Fail') LIMIT 1;
-- 
-- 
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABErrorHandler' into temp_mh_id;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABErrorHandler_Success' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Success") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABErrorHandler_Success') LIMIT 1;

INSERT INTO `ModuleStatus` (MH_Id, MS_Name, STH_Id)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, 'Status_CABErrorHandler_Fail' AS MS_Name, (SELECT STH_Id FROM StatusType WHERE STH_Name="Fail") AS STH_Id) AS temp
WHERE NOT EXISTS (SELECT MS_Name FROM ModuleStatus WHERE MS_Name = 'Status_CABErrorHandler_Fail') LIMIT 1;
-- 
END;;
DELIMITER ;

call `temp_proc_module_status`;
DROP PROCEDURE `temp_proc_module_status`;


-- UseCaseHeader BankStatement as Team bot 
INSERT INTO `UseCaseHeader` (UCH_Name, UCH_Code)
SELECT * FROM (SELECT 'CustomAction' AS UCH_Name, 'CAB' AS UCH_Code) AS temp
WHERE NOT EXISTS (SELECT UCH_Name FROM UseCaseHeader WHERE UCH_Name = 'CustomAction') LIMIT 1;



-- procedure for dumping data into Workflow_template and Workflow_template_module
DROP PROCEDURE IF EXISTS `temp_proc_wt_and_wtm`;
DELIMITER ;;
CREATE PROCEDURE `temp_proc_wt_and_wtm`()
BEGIN


DEClARE temp_mh_id bigint DEFAULT 0;
DEClARE temp_uch_id bigint DEFAULT 0;
DEClARE temp_wtm_parameter text DEFAULT '';
DEClARE temp_wt_id bigint DEFAULT 0;
DEClARE temp_wtm_id bigint DEFAULT 0;
DEClARE temp_is_wtm_id bigint DEFAULT 0;
DEClARE temp_ie_wtm_id bigint DEFAULT 0;
DEClARE temp_mrt_id bigint DEFAULT 0;


-- WorkflowTemplate
SELECT UCH_Id from UseCaseHeader where UCH_Name='CustomAction' into temp_uch_id;

INSERT INTO `WorkflowTemplate` (WT_Name, UCH_Id)
SELECT * FROM (SELECT 'WT_CustomActionBot' AS WT_Name, temp_uch_id AS UCH_Id) AS temp
WHERE NOT EXISTS (SELECT WT_Name, UCH_Id FROM WorkflowTemplate WHERE WT_Name = 'WT_CustomActionBot' and UCH_Id = temp_uch_id) LIMIT 1;


-- WorkflowTemplateModule
SELECT WT_Id from WorkflowTemplate where WT_Name='WT_CustomActionBot' into temp_wt_id;
SELECT MRT_Id from ModuleRoleType where MRT_ModuleRoleName='Other' into temp_mrt_id;
Delete from WorkflowTemplateModule where WT_Id=temp_wt_id;

--
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABMetadataReader' into temp_mh_id;
INSERT INTO WorkflowTemplateModule (MH_Id, MRT_Id, WTM_Order, WT_Id, WTM_Parameters)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, temp_mrt_id AS MRT_Id, 1 AS WTM_Order, temp_wt_id AS WT_Id, '{\"Sections\":{\"DataPath\":{\"Representation\":\"KeyValue\",\"Properties\":{\"DataRoot\":{\"DefaultValue\":\"\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"TDRoot\":{\"DefaultValue\":\".Custom_Action_Bot_Transaction_Data\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]}}},\"Outputs\":{\"Representation\":\"KeyValue\",\"Properties\":{\"Client_File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Client_File_SCK\",\"OtherValues\":[]},\"Object_Format\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Format\",\"OtherValues\":[]},\"Object_Source_File_Name\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Source_File_Name\",\"OtherValues\":[]},\"Object_Type\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Type\",\"OtherValues\":[]},\"File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.File_SCK\",\"OtherValues\":[]},\"Metadata_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Metadata_SCK\",\"OtherValues\":[]}}},\"Communication\":{\"Representation\":\"KeyValue\",\"Properties\":{\"password\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"gAAAAABkPOFUefjfDJmLQ31aykg0rvUpVbm3c5-sSesnidmnnueom0yLCFKm-5WrWkhEIDtLCNvw124qiLRIxTa8F5Tz_2KTSg==\",\"OtherValues\":[]},\"servername\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"rabbitmq\",\"OtherValues\":[]},\"exchange_type\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"topic\",\"OtherValues\":[]},\"username\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"test\",\"OtherValues\":[]}}}},\"ModuleName\":\"CABMetadataReader\"}' AS WTM_Parameters) AS temp
WHERE NOT EXISTS (SELECT * FROM WorkflowTemplateModule WHERE MH_Id = temp_mh_id and WTM_Order = 1 and WT_Id=temp_wt_id) LIMIT 1;
-- 

--
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABGenerateOndemandContent' into temp_mh_id;
INSERT INTO WorkflowTemplateModule (MH_Id, MRT_Id, WTM_Order, WT_Id, WTM_Parameters)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, temp_mrt_id AS MRT_Id, 2 AS WTM_Order, temp_wt_id AS WT_Id, '{\"ModuleName\":\"CABGenerateOndemandContent\",\"Sections\":{\"DataPath\":{\"Representation\":\"KeyValue\",\"Properties\":{\"DataRoot\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"\",\"OtherValues\":[]},\"TDRoot\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".Custom_Action_Bot_Transaction_Data\",\"OtherValues\":[]}}},\"Outputs\":{\"Representation\":\"KeyValue\",\"Properties\":{\"Response_File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasProperty.Response_File_SCK\",\"OtherValues\":[]},\"JSON_File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasProperty.JSON_File_SCK\",\"OtherValues\":[]},\"MetricConsumption_NumberOfTokens\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasProperty.MetricConsumption\",\"OtherValues\":[]},\"Error_Output_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasProperty.Error_Output_SCK\",\"OtherValues\":[]}}},\"Inputs\":{\"Representation\":\"KeyValue\",\"Properties\":{\"Client_File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Client_File_SCK\",\"OtherValues\":[]},\"Object_Format\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Format\",\"OtherValues\":[]},\"Metadata_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Metadata_SCK\",\"OtherValues\":[]},\"Object_Source_File_Name\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Source_File_Name\",\"OtherValues\":[]},\"File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.File_SCK\",\"OtherValues\":[]}}},\"Communication\":{\"Representation\":\"KeyValue\",\"Properties\":{\"password\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"gAAAAABkPOFUefjfDJmLQ31aykg0rvUpVbm3c5-sSesnidmnnueom0yLCFKm-5WrWkhEIDtLCNvw124qiLRIxTa8F5Tz_2KTSg==\",\"OtherValues\":[]},\"servername\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"rabbitmq\",\"OtherValues\":[]},\"exchange_type\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"topic\",\"OtherValues\":[]},\"username\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"test\",\"OtherValues\":[]}}}}}' AS WTM_Parameters) AS temp
WHERE NOT EXISTS (SELECT * FROM WorkflowTemplateModule WHERE MH_Id = temp_mh_id and WTM_Order = 2 and WT_Id=temp_wt_id) LIMIT 1;
--  

--
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABDataAggregator' into temp_mh_id;
INSERT INTO WorkflowTemplateModule (MH_Id, MRT_Id, WTM_Order, WT_Id, WTM_Parameters)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, temp_mrt_id AS MRT_Id, 3 AS WTM_Order, temp_wt_id AS WT_Id, '{\"Sections\":{\"DataPath\":{\"Representation\":\"KeyValue\",\"Properties\":{\"TDRoot\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".Custom_Action_Bot_Transaction_Data\",\"OtherValues\":[]}}},\"Inputs\":{\"Representation\":\"KeyValue\",\"Properties\":{\"MetricConsumption_NumberOfTokens\":{\"DefaultValue\":\".hasProperty.MetricConsumption\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"Response_File_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasProperty.Response_File_SCK\",\"OtherValues\":[]},\"JSON_File_SCK\":{\"DefaultValue\":\".hasProperty.JSON_File_SCK\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"Object_Source_File_Name\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Source_File_Name\",\"OtherValues\":[]},\"Metadata_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasInferior.Input.hasProperty.Metadata_SCK\",\"OtherValues\":[]}}},\"Communication\":{\"Representation\":\"KeyValue\",\"Properties\":{\"password\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"gAAAAABkPOFUefjfDJmLQ31aykg0rvUpVbm3c5-sSesnidmnnueom0yLCFKm-5WrWkhEIDtLCNvw124qiLRIxTa8F5Tz_2KTSg==\",\"OtherValues\":[]},\"servername\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"rabbitmq\",\"OtherValues\":[]},\"exchange_type\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"topic\",\"OtherValues\":[]},\"username\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"test\",\"OtherValues\":[]}}}},\"ModuleName\":\"CABDataAggregator\"}' AS WTM_Parameters) AS temp
WHERE NOT EXISTS (SELECT * FROM WorkflowTemplateModule WHERE MH_Id = temp_mh_id and WTM_Order = 3 and WT_Id=temp_wt_id) LIMIT 1;
--  

-- special for error handler

SELECT MRT_Id from ModuleRoleType where MRT_ModuleRoleName='ErrorHandler' into temp_mrt_id;
SELECT MH_Id from ModuleHeader WHERE MH_Name='CABErrorHandler' into temp_mh_id;
INSERT INTO WorkflowTemplateModule (MH_Id, MRT_Id, WTM_Order, WT_Id, WTM_Parameters)
SELECT * FROM (SELECT temp_mh_id AS MH_Id, temp_mrt_id AS MRT_Id, -1 AS WTM_Order, temp_wt_id AS WT_Id,'{\"Sections\":{\"DataPath\":{\"Representation\":\"KeyValue\",\"Properties\":{\"DataRoot\":{\"DefaultValue\":\"\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"UseParentDataRoot\":{\"DefaultValue\":\"False\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"TDRoot\":{\"DefaultValue\":\".Custom_Action_Bot_Transaction_Data\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]}}},\"Inputs\":{\"Representation\":\"KeyValue\",\"Properties\":{\"Response_File_SCK\":{\"DefaultValue\":\".hasProperty.Response_File_SCK\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"JSON_File_SCK\":{\"DefaultValue\":\".hasProperty.JSON_File_SCK\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"MetricConsumption_NumberOfTokens\":{\"DefaultValue\":\".hasProperty.MetricConsumption\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"Metadata_SCK\":{\"DefaultValue\":\".hasInferior.Input.hasProperty.Metadata_SCK\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"Object_Source_File_Name\":{\"DefaultValue\":\".hasInferior.Input.hasProperty.Object_Source_File_Name\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"Error_Output_SCK\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".hasProperty.Error_Output_SCK\",\"OtherValues\":[]}}},\"Communication\":{\"Representation\":\"KeyValue\",\"Properties\":{\"password\":{\"DefaultValue\":\"gAAAAABkPOFUefjfDJmLQ31aykg0rvUpVbm3c5-sSesnidmnnueom0yLCFKm-5WrWkhEIDtLCNvw124qiLRIxTa8F5Tz_2KTSg==\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"servername\":{\"DefaultValue\":\"rabbitmq\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"exchange_type\":{\"DefaultValue\":\"topic\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]},\"username\":{\"DefaultValue\":\"test\",\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"OtherValues\":[]}}}},\"ModuleName\":\"CABErrorHandler\"}' AS WTM_Parameters) AS temp
WHERE NOT EXISTS (SELECT * FROM WorkflowTemplateModule WHERE MH_Id = temp_mh_id and WTM_Order = -1 and WT_Id=temp_wt_id) LIMIT 1;
--  

END;;
DELIMITER ;

-- call above procedure and drop
call `temp_proc_wt_and_wtm`;
DROP PROCEDURE `temp_proc_wt_and_wtm`;

-- dumping to BotType

DROP PROCEDURE IF EXISTS `temp_proc_bot_type`;
DELIMITER ;;
CREATE PROCEDURE `temp_proc_bot_type`()
BEGIN
DEClARE temp_uch_id bigint DEFAULT 0;
DEClARE temp_bt_bot_type bigint DEFAULT 0;

-- CustomActionTeamBot
SELECT UCH_Id from UseCaseHeader WHERE UCH_Name='CustomAction' into temp_uch_id;
SELECT BT_BotType from BotTypeName where BTN_BotTypeName='Team' into temp_bt_bot_type;
INSERT INTO `BotType` (BT_BotName, UCH_Id, BT_BotType, BT_Parameters, BT_IsRootBot)
SELECT * FROM (SELECT 'CustomActionTeamBot' AS BT_BotName, temp_uch_id AS UCH_Id, temp_bt_bot_type AS BT_BotType, '{\"Sections\":{\"KSLVersionCodes\":{\"Representation\":\"KeyValue\",\"Properties\":{\"TL_KSL_Version_Code\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"f86def79-1da5-4fce-99a9-294482c8adac\",\"OtherValues\":[]}}},\"Dashboards\":{\"Representation\":\"KeyValue\",\"Properties\":{\"Dashboards\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":{\"List_Of_Dashboards\":[{\"Dashboard_Name\":\"Download output\",\"Dashboard_Invocation_Url\":\"InvokeDownloader\",\"Dashboard_Type\":\"Default\",\"Dashboard_Button_Class\":\"far fa-arrow-alt-circle-down\",\"Dashboard_Url_Parameters\":\"TH_Id\",\"Dashboard_Code\":\"Downloader\"}]},\"OtherValues\":[]}}},\"UsecaseFunctions\":{\"Representation\":\"KeyValue\",\"Properties\":{\"DefaultUsecaseFunction\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"Generic_Custom_Action\",\"OtherValues\":[]}}}}}' AS BT_Parameters, '1' AS BT_IsRootBot) AS temp
WHERE NOT EXISTS (SELECT BT_BotName FROM BotType WHERE BT_BotName = 'CustomActionTeamBot') LIMIT 1;

-- 
SELECT BT_BotType from BotTypeName where BTN_BotTypeName='Solo' into temp_bt_bot_type;
INSERT INTO `BotType` (BT_BotName, BT_BotType, BT_Parameters, BT_IsRootBot)
SELECT * FROM (SELECT 'CustomActionBot' AS BT_BotName, temp_bt_bot_type AS BT_BotType, '{\"Sections\":{\"CustomOutput\":{\"Representation\":\"KeyValue\",\"Properties\":{\"CustomOutput\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":{\"ListofCustomOutputs\":[{\"CustomOutputName\":\"custom_output_for_cab\",\"Purpose\":\"Download\",\"Location\":\".Custom_Action_Bot_Transaction_Data.hasInferior.CustomOutput.hasInferior.custom_output_for_cab\"}]},\"OtherValues\":[]}}},\"BotOutput\":{\"Representation\":\"KeyValue\",\"Properties\":{\"BotOutput\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":{\"ListofBotOutputs\":[{\"BotOutputName\":\"bot_output_for_cab\",\"Purpose\":\"Publish\",\"Location\":\".Custom_Action_Bot_Transaction_Data.hasInferior.BotOutput.hasInferior.bot_output_for_cab\"},{\"BotOutputName\":\"metric_consumption_output\",\"Purpose\":\"\",\"Location\":\".Custom_Action_Bot_Transaction_Data.hasInferior.BotOutput.hasInferior.bot_output_for_cab\"}]},\"OtherValues\":[]}}},\"CustomOutputToBeGenerated\":{\"Representation\":\"KeyValue\",\"Properties\":{\"CustomOutputToBeGenerated\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"custom_output_for_cab\",\"OtherValues\":[]}}},\"ErrorHandlerKey\":{\"Representation\":\"KeyValue\",\"Properties\":{\"Errors\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".Custom_Action_Bot_Transaction_Data.hasProperty.Errors\",\"OtherValues\":[]}}},\"KSLVersionCodes\":{\"Representation\":\"KeyValue\",\"Properties\":{\"BD_KSL_Version_Code\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"60a7bfc5-ffee-4dad-afa8-f338a330810d\",\"OtherValues\":[]},\"TD_KSL_Version_Code\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"551a9ce7-d0ca-4796-bc45-e29a32389b34\",\"OtherValues\":[]}}},\"BotOutputToBeGenerated\":{\"Representation\":\"KeyValue\",\"Properties\":{\"BotOutputToBeGenerated\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"bot_output_for_cab,metric_consumption_output\",\"OtherValues\":[]}}},\"KSLRoot\":{\"Representation\":\"KeyValue\",\"Properties\":{\"BD_KSL_Root\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\".Custom_Action_Bot_Defination\",\"OtherValues\":[]}}}}}' AS BT_Parameters, '0' AS BT_IsRootBot) AS temp
WHERE NOT EXISTS (SELECT BT_BotName FROM BotType WHERE BT_BotName = 'CustomActionBot') LIMIT 1;

END;;
DELIMITER ;

-- call above procedure
call `temp_proc_bot_type`;
DROP PROCEDURE `temp_proc_bot_type`;


-- dumping to BotTypeParticipant

DROP PROCEDURE IF EXISTS `temp_proc_bot_type_participants`;
DELIMITER ;;
CREATE PROCEDURE `temp_proc_bot_type_participants`()
BEGIN
DEClARE temp_team_bt_id bigint DEFAULT 0;
DEClARE temp_solo_bt_id bigint DEFAULT 0;
DEClARE temp_solo_wt_id bigint DEFAULT 0;
DEClARE temp_btp_botrole bigint DEFAULT 0;
DEClARE temp_bft_id bigint DEFAULT 0;

SELECT BTP_BotRole from BotParticipantRole where BTP_BotRoleName='InitiatorAndFinal' into temp_btp_botrole;
SELECT BFT_Id from BotFunctionType where BFT_BotFunction='None' into temp_bft_id;

-- CustomActionTeamBot
SELECT BT_Id from BotType WHERE BT_BotName='CustomActionTeamBot' into temp_team_bt_id;
SELECT BT_Id from BotType WHERE BT_BotName='CustomActionBot' into temp_solo_bt_id;
INSERT INTO `BotTypeParticipant` (BT_Id, BTP_ParticipantId, BTP_BotRole, BFT_Id, BTP_IsParticipantABot)
SELECT * FROM (SELECT temp_team_bt_id AS BT_Id, temp_solo_bt_id AS BTP_ParticipantId, temp_btp_botrole AS BTP_BotRole, temp_bft_id AS BFT_Id, 1 AS BTP_IsParticipantABot) as temp
WHERE NOT EXISTS (SELECT BT_Id, BTP_ParticipantId FROM BotTypeParticipant WHERE 
BT_Id = temp_team_bt_id AND BTP_ParticipantId = temp_solo_bt_id) LIMIT 1;

--
SELECT WT_Id from WorkflowTemplate WHERE WT_Name='WT_CustomActionBot' into temp_solo_wt_id;
INSERT INTO `BotTypeParticipant` (BT_Id, BTP_ParticipantId, BFT_Id, BTP_IsParticipantABot)
SELECT * FROM (SELECT temp_solo_bt_id AS BT_Id, temp_solo_wt_id AS BTP_ParticipantId, temp_bft_id AS BFT_Id, 0 AS BTP_IsParticipantABot) as temp
WHERE NOT EXISTS (SELECT BT_Id, BTP_ParticipantId FROM BotTypeParticipant 
WHERE BT_Id = temp_solo_bt_id AND BTP_ParticipantId = temp_solo_wt_id) LIMIT 1;

END;;
DELIMITER ;

-- call above procedure
call `temp_proc_bot_type_participants`;
DROP PROCEDURE `temp_proc_bot_type_participants`;



-- -- dumping to BotTypeConnector

DROP PROCEDURE IF EXISTS `temp_proc_bot_type_connectors`;
DELIMITER ;;
CREATE PROCEDURE `temp_proc_bot_type_connectors`()
BEGIN
DEClARE temp_btp_id bigint DEFAULT 0;
DEClARE temp_bt_id bigint DEFAULT 0;
DEClARE temp_ct_id bigint DEFAULT 0;
DEClARE temp_btc_id bigint DEFAULT 0;
DEClARE temp_btc_basic_type bigint DEFAULT 0;
DEClARE temp_btc_extender_type bigint DEFAULT 0;

SELECT BTC_Type from BotConnectorType where BTC_TypeName='Basic' into temp_btc_basic_type;
SELECT BTC_Type from BotConnectorType where BTC_TypeName='Extender' into temp_btc_extender_type;

-- Dtect_API (Outside TO Solo bot)
SELECT CT_Id from ConnectorType WHERE CT_Name = 'D-tect_API' into temp_ct_id;
SELECT BT_Id from BotType WHERE BT_BotName='CustomActionTeamBot' into temp_bt_id;
SELECT BTP_Id from BotTypeParticipant WHERE BT_Id=temp_bt_id into temp_btp_id;
INSERT INTO `BotTypeConnector` (CT_Id, BTC_Type, BTC_To_BTP_Id, BTC_Parameters)
SELECT * FROM (SELECT temp_ct_id AS CT_Id, temp_btc_basic_type AS BTC_Type, temp_btp_id AS BTC_To_BTP_Id, '{"EntityName":"D-tect_API","Sections":{}}' AS BTC_Parameters) as temp
WHERE NOT EXISTS (SELECT CT_Id, BTC_To_BTP_Id FROM BotTypeConnector WHERE CT_Id = temp_ct_id AND 
BTC_To_BTP_Id = temp_btp_id) LIMIT 1;


-- D-tect_API (Extender)
SELECT CT_Id from ConnectorType WHERE CT_Name = 'D-tect_API' into temp_ct_id;
SELECT BTC_Id from BotTypeConnector WHERE CT_Id=temp_ct_id AND BTC_To_BTP_Id=temp_btp_id into temp_btc_id;
INSERT INTO `BotTypeConnector` (CT_Id, BTC_Type, BTC_RefId, BTC_Parameters)
SELECT * FROM (SELECT temp_ct_id AS CT_Id, temp_btc_extender_type AS BTC_Type, temp_btc_id AS BTC_RefId, '{}' AS BTC_Parameters) as temp
WHERE NOT EXISTS (SELECT BTC_RefId FROM BotTypeConnector WHERE  
BTC_RefId = temp_btc_id) LIMIT 1;


-- RabbitMQ_Publisher ( Solo bot To Outside )
SELECT CT_Id from ConnectorType WHERE CT_Name = 'RabbitMQ_Publisher' into temp_ct_id;
SELECT BT_Id from BotType WHERE BT_BotName='CustomActionTeamBot' into temp_bt_id;
SELECT BTP_Id from BotTypeParticipant WHERE BT_Id=temp_bt_id into temp_btp_id;
INSERT INTO `BotTypeConnector` (CT_Id, BTC_Type, BTC_From_BTP_Id, BTC_Parameters)
SELECT * FROM (SELECT temp_ct_id AS CT_Id, temp_btc_basic_type AS BTC_Type, temp_btp_id AS BTC_From_BTP_Id, '{\"EntityName\":\"RabbitMQ_Publisher\",\"Sections\":{\"Execution\":{\"Representation\":\"KeyValue\",\"Properties\":{\"ExchangeName\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"base_adapter\",\"OtherValues\":[]},\"ExchangeType\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"topic\",\"OtherValues\":[]},\"QueueName\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"TaskAdapter_output\",\"OtherValues\":[]},\"HostName\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"rabbitmq\",\"OtherValues\":[]},\"UserName\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"test\",\"OtherValues\":[]},\"Password\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"test\",\"OtherValues\":[]},\"RoutingKey\":{\"Editable\":\"True\",\"ControlType\":\"Textbox\",\"DefaultValue\":\"*.TaskAdapter_output\",\"OtherValues\":[]}}}}}' AS BTC_Parameters) as temp
WHERE NOT EXISTS (SELECT CT_Id, BTC_From_BTP_Id FROM BotTypeConnector WHERE CT_Id = temp_ct_id AND 
BTC_From_BTP_Id = temp_btp_id) LIMIT 1;

-- PublishOnURL (Extender)
SELECT CT_Id from ConnectorType WHERE CT_Name = 'RabbitMQ_Publisher' into temp_ct_id;
SELECT BTC_Id from BotTypeConnector WHERE CT_Id=temp_ct_id AND BTC_From_BTP_Id=temp_btp_id into temp_btc_id;
INSERT INTO `BotTypeConnector` (CT_Id, BTC_Type, BTC_RefId, BTC_Parameters)
SELECT * FROM (SELECT temp_ct_id AS CT_Id, temp_btc_extender_type AS BTC_Type, temp_btc_id AS BTC_RefId, '{}' AS BTC_Parameters) as temp
WHERE NOT EXISTS (SELECT BTC_RefId FROM BotTypeConnector WHERE  
BTC_RefId = temp_btc_id) LIMIT 1;


END;;
DELIMITER ;

-- call above procedure
call `temp_proc_bot_type_connectors`;
DROP PROCEDURE `temp_proc_bot_type_connectors`;

-- dumping to VersionInfo

DROP PROCEDURE IF EXISTS `temp_proc_bot_version`;
DELIMITER ;;
CREATE PROCEDURE `temp_proc_bot_version`()
BEGIN
DEClARE temp_et_id bigint DEFAULT 0;
DEClARE temp_bt_id bigint DEFAULT 0;

SELECT ETN_EntityTypeID from EntityTypeName WHERE ETN_EntityTypeName = 'Bot' into temp_et_id;
SELECT BT_Id from BotType WHERE BT_BotName = 'CustomActionTeamBot' into temp_bt_id;
INSERT INTO VersionInfo (VI_EntityTemplateID, ETN_EntityTypeID, VI_Version)
SELECT * FROM (SELECT temp_bt_id AS VI_EntityTemplateID, temp_et_id AS ETN_EntityTypeID, '1.56.3' AS VI_Version) AS temp
WHERE NOT EXISTS (SELECT VI_Version FROM VersionInfo WHERE VI_Version = '1.56.3') LIMIT 1;
END;;
DELIMITER ;

-- call above procedure
call `temp_proc_bot_version`;
DROP PROCEDURE `temp_proc_bot_version`;



