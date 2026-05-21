-- MySQL dump 10.13  Distrib 8.0.26, for Linux (x86_64)
--
-- Host: 10.10.1.81    Database: Dtect
-- ------------------------------------------------------
-- Server version	8.0.25

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Dumping data for table `ksl`
--

/*!40000 ALTER TABLE `ksl` DISABLE KEYS */;

INSERT INTO `ksl` (ksl_name)
SELECT * FROM (SELECT 'CustomActionBot_BDKSL' AS ksl_name) AS temp
WHERE NOT EXISTS (SELECT * FROM ksl WHERE ksl_name = 'CustomActionBot_BDKSL') LIMIT 1;

INSERT INTO `ksl` (ksl_name)
SELECT * FROM (SELECT 'CustomActionBot_TDKSL' AS ksl_name) AS temp
WHERE NOT EXISTS (SELECT * FROM ksl WHERE ksl_name = 'CustomActionBot_TDKSL') LIMIT 1;

INSERT INTO `ksl` (ksl_name)
SELECT * FROM (SELECT 'CustomActionBot_TLKSL' AS ksl_name) AS temp
WHERE NOT EXISTS (SELECT * FROM ksl WHERE ksl_name = 'CustomActionBot_TLKSL') LIMIT 1;
/*!40000 ALTER TABLE `ksl` ENABLE KEYS */;

--
-- Dumping data for table `version`
--

/*!40000 ALTER TABLE `version` DISABLE KEYS */;
INSERT INTO `version` (`ksl_id`, `version_name`, `ksl_file`, `version_code`, `creation_date`)
SELECT * FROM (SELECT (SELECT `ksl_id` FROM `ksl` WHERE `ksl_name`='CustomActionBot_BDKSL') AS ksl_id, '1.0.0' AS version_name, _binary '{\"Custom_Action_Bot_Defination\":{\"isA\":\"TBox\",\"hasProperty\":{},\"hasInferior\":{\"BotOutput\":{\"hasCardinality\":{\"m\":{}},\"hasProperty\":{\"BotOutput_Name\":{},\"BotOutput_Benchmark_Low\":{},\"BotOutput_File_Format\":{},\"BotOutput_Benchmark_High\":{},\"Representation\":{\"hasProperty\":{\"Default_Caption\":{},\"Type\":{}}},\"Component_Version_Code\":{}},\"hasValue\":[{\"hasProperty\":{\"BotOutput_Name\":{\"hasValue\":\"bot_output_for_cab\"},\"BotOutput_Benchmark_Low\":{\"hasValue\":\"\"},\"BotOutput_File_Format\":{\"hasValue\":\"json\"},\"BotOutput_Benchmark_High\":{\"hasValue\":\"\"},\"Representation\":{\"hasProperty\":{\"Default_Caption\":{\"hasValue\":\"BotOutput\"},\"Type\":{\"hasValue\":\"Bot_Output\"}}},\"Component_Version_Code\":{\"hasValue\":\"cab-bot-output-lambda_1.0.0\"}}},{\"hasProperty\":{\"BotOutput_Name\":{\"hasValue\":\"metric_consumption_output\"},\"BotOutput_Benchmark_Low\":{\"hasValue\":\"\"},\"BotOutput_File_Format\":{\"hasValue\":\"json\"},\"BotOutput_Benchmark_High\":{\"hasValue\":\"\"},\"Representation\":{\"hasProperty\":{\"Default_Caption\":{\"hasValue\":\"BotOutput\"},\"Type\":{\"hasValue\":\"Bot_Output\"}}},\"Component_Version_Code\":{\"hasValue\":\"metric-consumption-output_1.0.0\"}}}]},\"CustomOutput\":{\"hasCardinality\":{\"m\":{}},\"hasProperty\":{\"Output_Name\":{},\"Output_File_Format\":{},\"Output_Lambda_Component_Version_Code\":{},\"Bot_Outputs_Required\":{}},\"hasValue\":[{\"hasProperty\":{\"Output_Name\":{\"hasValue\":\"custom_output_for_cab\"},\"Output_File_Format\":{\"hasValue\":\"pdf\"},\"Output_Lambda_Component_Version_Code\":{\"hasValue\":\"cab-custom-output-lambda_1.0.0\"},\"Bot_Outputs_Required\":{}}}]}}}}' AS ksl_file, '60a7bfc5-ffee-4dad-afa8-f338a330810d' AS version_code, '2024-06-19 10:56:25' AS creation_date) AS temp
WHERE NOT EXISTS (SELECT * FROM version WHERE version_code = '60a7bfc5-ffee-4dad-afa8-f338a330810d') LIMIT 1;

INSERT INTO `version` (`ksl_id`, `version_name`, `ksl_file`, `version_code`, `creation_date`)
SELECT * FROM (SELECT (SELECT `ksl_id` FROM `ksl` WHERE `ksl_name`='CustomActionBot_TDKSL') AS ksl_id, '1.2.0' AS version_name, _binary '{\"Custom_Action_Bot_Transaction_Data\":{\"isA\":\"TBox\",\"hasProperty\":{\"Errors\":{},\"Response_File_SCK\":{},\"JSON_File_SCK\":{},\"MetricConsumption\":{},\"Error_Output_SCK\":{}},\"hasInferior\":{\"Input\":{\"hasProperty\":{\"Object_Format\":{},\"Object_Source_File_Name\":{},\"Object_Type\":{},\"File_SCK\":{},\"Client_File_SCK\":{},\"Metadata_SCK\":{}}},\"BotOutput\":{\"hasInferior\":{\"bot_output_for_cab\":{\"hasCardinality\":{\"m\":{}},\"hasProperty\":{\"Output_Name\":{},\"File_Name\":{},\"File_Format\":{},\"File_Sck\":{}}}}},\"CustomOutput\":{\"hasInferior\":{\"custom_output_for_cab\":{\"hasCardinality\":{\"m\":{}},\"hasProperty\":{\"Output_Name\":{},\"File_Name\":{},\"File_Format\":{},\"File_Sck\":{}}}}}}}}' AS ksl_file, '551a9ce7-d0ca-4796-bc45-e29a32389b34' AS version_code, '2025-09-29 03:49:24' AS creation_date) AS temp
WHERE NOT EXISTS (SELECT * FROM version WHERE version_code = 'bbde26dc-1583-43b4-9dbb-f89619627af4') LIMIT 1;

INSERT INTO `version` (`ksl_id`, `version_name`, `ksl_file`, `version_code`, `creation_date`)
SELECT * FROM (SELECT (SELECT `ksl_id` FROM `ksl` WHERE `ksl_name`='CustomActionBot_TLKSL') AS ksl_id, '1.0.0' AS version_name, _binary '{\"RootBot\":{\"isA\":{\"TBox\":{}},\"hasProperty\":{\"Name\":\"CustomActionTeamBot\",\"Type\":\"Teambot\",\"Participants\":[{\"Name\":\"CustomActionBot\",\"Type\":\"Solobot\",\"StageName\":\"CustomActionBot_1_Stage\",\"Weight\":\"1\",\"showStage\":\"1\",\"Modules\":[{\"Name\":\"CABMetadataReader\",\"Type\":\"module\",\"Weight\":\"1\",\"StageName\":\"CABMetadataReader1Stage\",\"showStage\":\"1\",\"ExpectedProcessingTimeInSeconds\":\"10\"},{\"Name\":\"CABGenerateOndemandContent\",\"Type\":\"module\",\"Weight\":\"1\",\"StageName\":\"CABGenerateOndemandContent2Stage\",\"showStage\":\"1\",\"ExpectedProcessingTimeInSeconds\":\"10\"},{\"Name\":\"CABDataAggregator\",\"Type\":\"module\",\"Weight\":\"1\",\"StageName\":\"CABDataAggregator3Stage\",\"showStage\":\"1\",\"ExpectedProcessingTimeInSeconds\":\"10\"}]}]}}}' AS ksl_file, 'f86def79-1da5-4fce-99a9-294482c8adac' AS version_code, '2024-06-19 10:55:52' AS creation_date) AS temp
WHERE NOT EXISTS (SELECT * FROM version WHERE version_code = 'f86def79-1da5-4fce-99a9-294482c8adac') LIMIT 1;
/*!40000 ALTER TABLE `version` ENABLE KEYS */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-12-11 18:17:23