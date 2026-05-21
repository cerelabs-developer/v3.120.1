--
-- Table structure for table `Task`
--

DROP TABLE IF EXISTS `Task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Task` (
`T_Id` bigint NOT NULL AUTO_INCREMENT,
  `UH_Id` bigint DEFAULT NULL,
  `FN_Id` bigint NOT NULL,
  `T_Context_Key` varchar(255) DEFAULT NULL,
  `T_Object_Source_File_Name` varchar(255) DEFAULT NULL,
  `T_Object_Format` varchar(255) DEFAULT NULL,
  `ARDO_Id` bigint DEFAULT NULL,
  `ARSC_Id` smallint DEFAULT NULL,
  `T_Request_Received_Timestamp` datetime DEFAULT NULL,
  `T_Output_Received_Timestamp` datetime DEFAULT NULL,
  `T_Metadata` text,
  `T_Usecase_Order` smallint NOT NULL,
  `T_Parent_Task_Id` bigint NOT NULL DEFAULT '-1',
  `T_Root_Tr_Context_Key` varchar(255) DEFAULT NULL,
  `T_Usecase_Code` varchar(255) NOT NULL,
  `TT_Id` bigint DEFAULT '2',
  PRIMARY KEY (`T_Id`),
  UNIQUE KEY `T_Context_Key` (`T_Context_Key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `TaskObjectType`
--

DROP TABLE IF EXISTS `TaskObjectType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TaskObjectType` (
  `TOT_Id` bigint NOT NULL AUTO_INCREMENT,
  `TOT_Name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`TOT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `TaskObject`
--

DROP TABLE IF EXISTS `TaskObject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TaskObject` (
  `TO_Id` bigint NOT NULL AUTO_INCREMENT,
  `T_Id` bigint NOT NULL,
  `TOT_Id` bigint NOT NULL,
  `TO_Storage_Key` varchar(255) NOT NULL,
  PRIMARY KEY (`TO_Id`),
  KEY `T_Id` (`T_Id`),
  KEY `TaskObject_ibfk_2` (`TOT_Id`),
  CONSTRAINT `TaskObject_ibfk_1` FOREIGN KEY (`T_Id`) REFERENCES `Task` (`T_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `TaskObject_ibfk_2` FOREIGN KEY (`TOT_Id`) REFERENCES `TaskObjectType` (`TOT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `TaskType`
--

DROP TABLE IF EXISTS `TaskType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TaskAdapter`.`TaskType` (
  `TT_Id` BIGINT NOT NULL AUTO_INCREMENT,
  `TT_Name` VARCHAR(255) NOT NULL,
  `TT_Friendly_Name` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`TT_Id`));
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Dumping routines for database 'TaskAdapter'
--
/*!50003 DROP PROCEDURE IF EXISTS `DeleteTaskAdapterData` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'IGNORE_SPACE,ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `DeleteTaskAdapterData`(IN p_CK VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during TaskAdapter data delete' AS "RESULT";
        RESIGNAL;
    END;
    START TRANSACTION;
    -- Step 3: TaskAdapter
    -- TaskObject Deletion

    DELETE FROM TaskObject 
    WHERE T_Id = (SELECT T_Id FROM Task WHERE T_Context_Key = p_CK);
    -- Task Deletion
    DELETE FROM Task WHERE T_Context_Key = p_CK;
    COMMIT;
    SELECT 'Delete TaskAdapter data successful' AS "RESULT";
END ;;
DELIMITER ;

DROP PROCEDURE IF EXISTS `DeleteTaskAdapterData`;
DELIMITER //

CREATE PROCEDURE `DeleteTaskAdapterData`(IN p_CK VARCHAR(255))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION, SQLWARNING
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred during TaskAdapter data delete' AS "RESULT";
        RESIGNAL;
    END;

    START TRANSACTION;
    -- Step 3: TaskAdapter
    -- TaskObject Deletion

    DELETE FROM TaskObject 
    WHERE T_Id = (SELECT T_Id FROM Task WHERE T_Context_Key = p_CK);

    -- Task Deletion
    DELETE FROM Task WHERE T_Context_Key = p_CK;

    COMMIT;

    SELECT 'Delete TaskAdapter data successful' AS "RESULT";
END //

DELIMITER ;



DROP PROCEDURE IF EXISTS `GetAllTaskOutput`;
DELIMITER //

CREATE PROCEDURE `GetAllTaskOutput`(IN tr_context_key VARCHAR(255))
BEGIN
	DECLARE task_id INT;
    DECLARE task_output_object VARCHAR(255) DEFAULT "OutputObject";
    DECLARE done BOOLEAN DEFAULT FALSE;
    DECLARE Task_For_T_Root_Tr_Context_Key CURSOR FOR SELECT T_Id FROM Task WHERE T_Root_Tr_Context_Key = tr_context_key;
    
    -- Declare handler for no more rows
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
	DROP TABLE IF EXISTS task_temp;
	CREATE TEMPORARY TABLE task_temp (Context_Key VARCHAR(255), Usecase_Order INT, TO_Storage_Key VARCHAR(255), FN_Name VARCHAR(255), TaskStatus INT, Usecase_Code VARCHAR(255));
    
    OPEN Task_For_T_Root_Tr_Context_Key;
		l1: LOOP
			FETCH Task_For_T_Root_Tr_Context_Key INTO task_id;
            IF done THEN
				LEAVE l1; -- Exit loop if no more rows
			END IF;            
            
            INSERT INTO task_temp(Context_Key, Usecase_Order, TO_Storage_Key, FN_Name, TaskStatus, Usecase_Code) 
            VALUES ((SELECT T_Context_Key FROM Task WHERE T_Id = task_id), 
            (SELECT T_Usecase_Order FROM Task WHERE T_Id = task_id), 
            (SELECT TO_Storage_Key 
            FROM TaskObject 
            WHERE T_Id = task_id AND 
            TOT_Id = (SELECT TOT_Id FROM TaskObjectType WHERE TOT_Name = task_output_object)),
            (SELECT FN_Name FROM `AuthServer`.`Functions` WHERE FN_Id = (SELECT FN_Id FROM Task WHERE T_Root_Tr_Context_Key = tr_context_key LIMIT 1)), (SELECT ARSC_Id FROM Task WHERE T_Id = task_id), (SELECT T_Usecase_Code FROM Task WHERE T_Id = task_id));
            
		END LOOP l1;
	CLOSE Task_For_T_Root_Tr_Context_Key;
    SELECT * from task_temp;
END //

DELIMITER ;

DELIMITER //

CREATE DEFINER=`root`@`%` PROCEDURE `DeleteTaskUsingContextKey`(
    IN p_Context_Key CHAR(36)
)
BEGIN
	DECLARE v_child_deleted INT DEFAULT 0;
    DECLARE v_parent_deleted INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

        DELETE FROM TaskAdapter.Task
        WHERE T_Id IN (
            SELECT T_Id FROM (
                SELECT T_Id
                FROM TaskAdapter.Task
                WHERE T_Root_Tr_Context_Key = p_Context_Key
            ) t
        );
        SET v_child_deleted = ROW_COUNT();

        DELETE FROM TaskAdapter.Task
        WHERE T_Id IN (
            SELECT T_Id FROM (
                SELECT T_Id
                FROM TaskAdapter.Task
                WHERE T_Context_Key = p_Context_Key
            ) t
        );
        SET v_parent_deleted = ROW_COUNT();

    COMMIT;

    SELECT 
        v_child_deleted AS ChildRowsDeleted,
        v_parent_deleted AS ParentRowsDeleted,
        (v_child_deleted + v_parent_deleted) AS TotalRowsDeleted;
END //

DELIMITER ;

DELIMITER //

CREATE DEFINER=`root`@`%` PROCEDURE `Empty_Task_Tables`()
BEGIN
    -- Disable safe updates just in case
    SET SQL_SAFE_UPDATES = 0;

    -- Delete all tasks (TaskObject rows will be deleted automatically)
    DELETE FROM Task;

    -- Optional: reset auto-increment
    ALTER TABLE Task AUTO_INCREMENT = 1;
    ALTER TABLE TaskObject AUTO_INCREMENT = 1;

    SET SQL_SAFE_UPDATES = 1;
END //

DELIMITER ;

DELIMITER //

CREATE DEFINER=`root`@`%` PROCEDURE `Get_AllDistinct_ContextKeys_By_User`(
    IN p_UH_Id INT, 
    IN p_TaskTypeName VARCHAR(255), 
    IN p_StartIndex INT,
    IN p_PageSize INT,          -- kept but NOT used
    IN p_SortDirection VARCHAR(4)
)
BEGIN
    DECLARE v_TT_Id INT;

    -- Validate sort direction
    IF UPPER(p_SortDirection) NOT IN ('ASC', 'DESC') THEN
        SET p_SortDirection = 'DESC';
    END IF;

    -- Get TaskType Id
    SELECT TT_Id
    INTO v_TT_Id
    FROM TaskType
    WHERE TT_Name = p_TaskTypeName
    LIMIT 1;

    -- Return ALL tasks (no pagination)
    IF UPPER(p_SortDirection) = 'ASC' THEN

        SELECT
            T.T_Id,
            T.T_Context_Key,
            T.T_Object_Source_File_Name,
            T.T_Metadata,
            T.T_Object_Format,
            T.T_Request_Received_Timestamp,
            T.T_Output_Received_Timestamp,
            T.T_Usecase_Code,
            T.FN_Id,
            T.ARSC_Id
        FROM Task T
        WHERE T.UH_Id = p_UH_Id
          AND T.TT_Id = v_TT_Id
          AND T.T_Parent_Task_Id = -1
        ORDER BY T.T_Request_Received_Timestamp ASC;

    ELSE

        SELECT
            T.T_Id,
            T.T_Context_Key,
            T.T_Object_Source_File_Name,
            T.T_Metadata,
            T.T_Object_Format,
            T.T_Request_Received_Timestamp,
            T.T_Output_Received_Timestamp,
            T.T_Usecase_Code,
            T.FN_Id,
            T.ARSC_Id
        FROM Task T
        WHERE T.UH_Id = p_UH_Id
          AND T.TT_Id = v_TT_Id
          AND T.T_Parent_Task_Id = -1
        ORDER BY T.T_Request_Received_Timestamp DESC;

    END IF;
END //

DELIMITER ;