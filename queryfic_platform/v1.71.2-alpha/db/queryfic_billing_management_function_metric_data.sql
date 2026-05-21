LOCK TABLES `FunctionMetric` WRITE, `AuthServer`.`Functions` READ,`Metric` READ;  
/*!40000 ALTER TABLE `FunctionMetric` DISABLE KEYS */;
INSERT INTO `FunctionMetric` (`F_Id`, `M_Id`) VALUES ((SELECT FN_Id FROM `AuthServer`.`Functions` WHERE FN_Name = "Generic_QAFast"),(SELECT M_Id FROM `Metric` WHERE KB_M_Name = "No_Of_Pages"));
INSERT INTO `FunctionMetric` (`F_Id`,`M_Id`) VALUES ((SELECT FN_Id from `AuthServer`.`Functions` WHERE FN_Name="Generic_QAFast"), (SELECT M_Id from `Metric` WHERE KB_M_Name="No_Of_Summary"));
INSERT INTO `FunctionMetric` (`F_Id`,`M_Id`) VALUES ((SELECT FN_Id from `AuthServer`.`Functions` WHERE FN_Name="Generic_QAFast"), (SELECT M_Id from `Metric` WHERE KB_M_Name="No_Of_Tokens"));

INSERT INTO `FunctionMetric` (`F_Id`, `M_Id`) VALUES ((SELECT FN_Id FROM `AuthServer`.`Functions` WHERE FN_Name = "Ondemand_Content_Generation"),(SELECT M_Id FROM `Metric` WHERE KB_M_Name = "No_Of_Pages"));
INSERT INTO `FunctionMetric` (`F_Id`,`M_Id`) VALUES ((SELECT FN_Id from `AuthServer`.`Functions` WHERE FN_Name="Ondemand_Content_Generation"), (SELECT M_Id from `Metric` WHERE KB_M_Name="No_Of_Summary"));
INSERT INTO `FunctionMetric` (`F_Id`,`M_Id`) VALUES ((SELECT FN_Id from `AuthServer`.`Functions` WHERE FN_Name="Ondemand_Content_Generation"), (SELECT M_Id from `Metric` WHERE KB_M_Name="No_Of_Tokens"));

/*!40000 ALTER TABLE `FunctionMetric` ENABLE KEYS */;
UNLOCK TABLES;