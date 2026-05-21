--
-- Table structure for table `CustomFunction`
--

DROP TABLE IF EXISTS `CustomFunction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomFunction` (
  `CF_Id` bigint NOT NULL AUTO_INCREMENT,
  `CF_Name` varchar(255) NOT NULL,
  `CF_Friendly_Name` varchar(255) NOT NULL,
  `CF_Lambda_Module_Name` varchar(255) NOT NULL,
  `CF_Lambda_Class_Name` varchar(255) NOT NULL,
  `CF_Prompt_Code` varchar(255) NOT NULL,
  `CF_Input_Widget` longblob,
  `CF_Title` varchar(255) NOT NULL,
  `CAC_Description` varchar(255) NOT NULL,
  `CAC_Filename` varchar(255) NOT NULL,
  `CRT_Id` smallint NOT NULL,
  PRIMARY KEY (`CF_Id`),
  UNIQUE KEY `CF_Id_UNIQUE` (`CF_Id`),
  UNIQUE KEY `CF_Name_UNIQUE` (`CF_Name`),
  KEY `CF_Id_INDEX` (`CF_Id`),
  KEY `CF_Name_INDEX` (`CF_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `CustomActionStatus`
--

DROP TABLE IF EXISTS `CustomActionStatus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomActionStatus` (
  `CAS_Id` smallint NOT NULL AUTO_INCREMENT,
  `CAS_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`CAS_Id`),
  UNIQUE KEY `CAS_Id_UNIQUE` (`CAS_Id`),
  UNIQUE KEY `CAS_Name_UNIQUE` (`CAS_Name`),
  KEY `CAS_Id_INDEX` (`CAS_Id`),
  KEY `CAS_Name_INDEX` (`CAS_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `QueryficBrowser`
--

DROP TABLE IF EXISTS `QueryficBrowser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `QueryficBrowser` (
  `QB_Id` smallint NOT NULL AUTO_INCREMENT,
  `QB_Name` varchar(255) NOT NULL,
  `QB_Friendly_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`QB_Id`),
  UNIQUE KEY `QB_Id_UNIQUE` (`QB_Id`),
  UNIQUE KEY `QB_Name_UNIQUE` (`QB_Name`),
  UNIQUE KEY `QB_Friendly_Name_UNIQUE` (`QB_Friendly_Name`),
  KEY `QB_Id_INDEX` (`QB_Id`),
  KEY `QB_Name_INDEX` (`QB_Name`),
  KEY `QB_Friendly_Name_INDEX` (`QB_Friendly_Name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ActionTypes`
--

DROP TABLE IF EXISTS `ActionTypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ActionTypes` (
  `AT_Id` bigint NOT NULL AUTO_INCREMENT,
  `AT_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`AT_Id`),
  UNIQUE KEY `AT_Id_UNIQUE` (`AT_Id`),
  UNIQUE KEY `AT_Name_UNIQUE` (`AT_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CustomAction`
--

DROP TABLE IF EXISTS `CustomAction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomAction` (
  `CA_Id` bigint NOT NULL AUTO_INCREMENT,
  `CA_Name` varchar(255) NOT NULL,
  `CF_Id` bigint NOT NULL,
  `CA_Input_Widget` longblob,
  `CA_Title` varchar(255) NOT NULL,
  `CA_Description` varchar(255) NOT NULL,
  `CA_Filename` varchar(255) NOT NULL,
  `CA_Output_Variable_Name` varchar(255) NOT NULL DEFAULT '',
  `UH_Id` bigint NOT NULL,
  `CAS_Id` smallint NOT NULL,
  `CA_Created_On_Timestamp` datetime NOT NULL,
  `CA_Updated_On_Timestamp` datetime DEFAULT NULL,
  `AT_Id` bigint NOT NULL DEFAULT '1',
  `FN_Id` bigint NOT NULL DEFAULT '-1',
  PRIMARY KEY (`CA_Id`),
  UNIQUE KEY `CA_Id_UNIQUE` (`CA_Id`),
  KEY `CA_Id_INDEX` (`CA_Id`),
  KEY `CA_Name_INDEX` (`CA_Name`),
  KEY `CF_Id_INDEX` (`CF_Id`),
  KEY `CAS_Id_INDEX` (`CAS_Id`),
  CONSTRAINT `fk_CustomAction_1` FOREIGN KEY (`CF_Id`) REFERENCES `CustomFunction` (`CF_Id`),
  CONSTRAINT `fk_CustomAction_2` FOREIGN KEY (`CAS_Id`) REFERENCES `CustomActionStatus` (`CAS_Id`),
  CONSTRAINT `fk_CustomAction_3` FOREIGN KEY (`AT_Id`) REFERENCES `ActionTypes` (`AT_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `CustomActionConfiguration`
--

DROP TABLE IF EXISTS `CustomActionConfiguration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomActionConfiguration` (
  `CAC_Id` bigint NOT NULL AUTO_INCREMENT,
  `CA_Id` bigint NOT NULL,
  `CAC_Custom_Action_Friendly_Name` varchar(255) DEFAULT NULL,
  `CAC_Title` varchar(255) NOT NULL,
  `CAC_Description` varchar(255) DEFAULT NULL,
  `CAC_Filename` varchar(255) DEFAULT NULL,
  `CRT_Id` smallint NOT NULL,
  `UH_Id` bigint NOT NULL,
  `CAS_Id` smallint NOT NULL,
  PRIMARY KEY (`CAC_Id`),
  UNIQUE KEY `CAC_Id_UNIQUE` (`CAC_Id`),
  UNIQUE KEY `CAC_Custom_Action_Friendly_Name_UNIQUE` (`CAC_Custom_Action_Friendly_Name`),
  KEY `fk_CustomActionConfiguration_1_idx` (`CA_Id`),
  KEY `fk_CustomActionConfiguration_2_idx` (`CAS_Id`),
  KEY `CAC_Id_INDEX` (`CAC_Id`),
  KEY `CA_Id_INDEX` (`CA_Id`),
  KEY `UH_Id_INDEX` (`UH_Id`),
  KEY `CAS_Id_INDEX` (`CAS_Id`),
  CONSTRAINT `fk_CustomActionConfiguration_1` FOREIGN KEY (`CA_Id`) REFERENCES `CustomAction` (`CA_Id`),
  CONSTRAINT `fk_CustomActionConfiguration_2` FOREIGN KEY (`CAS_Id`) REFERENCES `CustomActionStatus` (`CAS_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;


--
-- Table structure for table `CustomActionModuleMapping`
--

DROP TABLE IF EXISTS `CustomActionModuleMapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomActionModuleMapping` (
  `CAMM_Id` bigint NOT NULL AUTO_INCREMENT,
  `CA_Id` bigint NOT NULL,
  `QB_Id` smallint NOT NULL,
  `DT_Id` bigint DEFAULT NULL,
  `FT_Id` bigint DEFAULT NULL,
  `TT_Id` bigint DEFAULT NULL,
  PRIMARY KEY (`CAMM_Id`),
  UNIQUE KEY `CAMM_Id_UNIQUE` (`CAMM_Id`),
  KEY `fk_CustomActionModuleMapping_1_idx` (`CA_Id`),
  KEY `fk_CustomActionModuleMapping_2_idx` (`QB_Id`),
  KEY `CA_Id_INDEX` (`CA_Id`),
  KEY `QB_Id_INDEX` (`QB_Id`),
  KEY `DT_Id_INDEX` (`DT_Id`),
  KEY `FT_Id_INDEX` (`FT_Id`),
  KEY `TT_Id_INDEX` (`TT_Id`),
  CONSTRAINT `fk_CustomActionModuleMapping_1` FOREIGN KEY (`CA_Id`) REFERENCES `CustomAction` (`CA_Id`),
  CONSTRAINT `fk_CustomActionModuleMapping_2` FOREIGN KEY (`QB_Id`) REFERENCES `QueryficBrowser` (`QB_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `InitAction`
--

DROP TABLE IF EXISTS `InitAction`;
CREATE TABLE `InitAction` (
  `IA_Id` bigint NOT NULL AUTO_INCREMENT,
  `IA_Name` varchar(255) NOT NULL,
  `IA_Friendly_Name` varchar(255) NOT NULL,
  `IA_Lambda_Module_Name` varchar(255) NOT NULL,
  `IA_Lambda_Class_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`IA_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Table structure for table `CustomActionInitMapping`
--

DROP TABLE IF EXISTS `CustomActionInitMapping`;
CREATE TABLE `CustomActionInitMapping` (
  `CAIM_Id` bigint NOT NULL AUTO_INCREMENT,
  `CA_Id` bigint NOT NULL,
  `IA_Id` bigint NOT NULL,
  PRIMARY KEY (`CAIM_Id`),
  UNIQUE KEY `CAIM_Id_UNIQUE` (`CAIM_Id`),
  KEY `fk_CustomActionInitMapping_1_idx` (`CA_Id`),
  KEY `fk_CustomActionInitMapping_2_idx` (`IA_Id`),
  CONSTRAINT `fk_CustomActionInitMapping_1` FOREIGN KEY (`CA_Id`) REFERENCES `CustomAction` (`CA_Id`),
  CONSTRAINT `fk_CustomActionInitMapping_2` FOREIGN KEY (`IA_Id`) REFERENCES `InitAction` (`IA_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Table structure for table `CustomActionProjectType`
--

DROP TABLE IF EXISTS `CustomActionProjectType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CustomActionProjectType` (
  `CAPRT_Id` bigint NOT NULL AUTO_INCREMENT,
  `CA_Id` bigint NOT NULL,
  `PRT_Id` bigint NOT NULL,
  PRIMARY KEY (`CAPRT_Id`),
  UNIQUE KEY `CAPRT_Id_UNIQUE` (`CAPRT_Id`),
  KEY `fk_CustomActionProjectType_1_idx` (`CA_Id`),
  CONSTRAINT `fk_CustomActionProjectType_1` FOREIGN KEY (`CA_Id`) REFERENCES `CustomAction` (`CA_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `BrowserInitActionMapping`
--

DROP TABLE IF EXISTS `BrowserInitActionMapping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BrowserInitActionMapping` (
  `BIAM_Id` bigint NOT NULL AUTO_INCREMENT,
  `QB_Id` smallint NOT NULL,
  `BIAM_BrowserSubType` bigint NOT NULL,
  `IA_Id` bigint NOT NULL,
  PRIMARY KEY (`BIAM_Id`),
  UNIQUE KEY `BIAM_Id_UNIQUE` (`BIAM_Id`),
  KEY `fk_BrowserInitActionMapping_1_idx` (`IA_Id`),
  KEY `fk_BrowserInitActionMapping_2_idx` (`QB_Id`),
  CONSTRAINT `fk_BrowserInitActionMapping_1` FOREIGN KEY (`IA_Id`) REFERENCES `InitAction` (`IA_Id`),
  CONSTRAINT `fk_BrowserInitActionMapping_2` FOREIGN KEY (`QB_Id`) REFERENCES `QueryficBrowser` (`QB_Id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'CustomFunction'
--

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `DoChecksForCreatingCustomAction`(
    IN _function_name VARCHAR(255),
    IN _username VARCHAR(255),
    IN _ca_name VARCHAR(255),
    IN _status VARCHAR(255),
    IN _action_type_name VARCHAR(255)
)
BEGIN
    DECLARE CF_Id_ BIGINT;
    DECLARE UH_Id_ BIGINT;
    DECLARE CAS_Id_ SMALLINT;
    DECLARE CA_Count_ INT;
    DECLARE valid_ BOOL;
    DECLARE AT_Id_ BIGINT;

    SELECT CF_Id INTO CF_Id_
    FROM CustomFunction
    WHERE CF_Friendly_Name = _function_name;

    IF CF_Id_ IS NULL THEN
        SET CF_Id_ = -1;
    END IF;

    SELECT UH_Id INTO UH_Id_
    FROM AuthServer.User
    WHERE UH_LoginName = _username;

    IF UH_Id_ IS NULL THEN
        SET UH_Id_ = -1;
    END IF;

    SELECT COUNT(*) INTO CA_Count_
    FROM CustomAction
    WHERE CA_Name = _ca_name
    AND UH_ID IN (
        SELECT UH_Id
        FROM AuthServer.User
        WHERE OH_Id = (
            SELECT OH_Id
            FROM AuthServer.User
            WHERE UH_LoginName = _username
        )
    );

    IF CA_Count_ > 0 THEN
        SET valid_ = false;
	ELSE SET valid_ = true;
    END IF;

    SELECT CAS_Id INTO CAS_Id_
    FROM CustomActionStatus
    WHERE CAS_Name = _status;

    IF CAS_Id_ IS NULL THEN
        SET CAS_Id_ = -1;
    END IF;

    SELECT AT_Id INTO AT_Id_
    FROM ActionTypes
    WHERE AT_Name = _action_type_name;

    IF AT_Id_ IS NULL THEN
        SET AT_Id_ = 1;
    END IF;

	SELECT CF_Id_, UH_Id_, CAS_Id_, valid_, AT_Id_;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `FetchRecordsByNames`(
    IN names_list TEXT
)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE current_name VARCHAR(255);
    DECLARE cur CURSOR FOR SELECT CA_Name FROM temp_names;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS temp_names;

    CREATE TEMPORARY TABLE temp_names (
        CA_Name VARCHAR(255)
    );

    SET @sql = CONCAT('INSERT INTO temp_names (CA_Name) VALUES ', REPLACE(names_list, ',', '), ('));
    SET @sql = CONCAT('INSERT INTO temp_names (CA_Name) VALUES (', @sql, ');');
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    OPEN cur;

    DROP TEMPORARY TABLE IF EXISTS temp_results;
    CREATE TEMPORARY TABLE temp_results LIKE CustomAction; -- Adjust to match the schema of CustomAction

    read_loop: LOOP
        FETCH cur INTO current_name;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO temp_results
        SELECT * FROM CustomAction WHERE CA_Name = current_name;
    END LOOP;

    CLOSE cur;

    SELECT * FROM temp_results;

    DROP TEMPORARY TABLE temp_names;
    DROP TEMPORARY TABLE temp_results;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetCustomActionByName`(
    IN _name VARCHAR(255)
)
BEGIN
    SELECT *
    FROM CustomAction
    WHERE CA_Name = _name;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetCustomActionForUpdate`(
    IN _name VARCHAR(255),
    IN _function_name VARCHAR(255),
    IN _username VARCHAR(255)
)
BEGIN
    SELECT * FROM CustomAction
    WHERE CA_Name = _name
    AND CF_Id = (
		SELECT CF_Id FROM CustomFunction
		WHERE CF_Friendly_Name = _function_name
    )
    AND UH_Id IN (
		SELECT UH_Id FROM AuthServer.User
		WHERE OH_Id IN (
			SELECT OH_Id FROM AuthServer.User
			WHERE UH_LoginName = _username
		)
    ); 
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetCustomActionModuleMappings`(
    IN custom_action_schema VARCHAR(100),
    IN auth_server_schema VARCHAR(100),
    IN knowledge_schema VARCHAR(100),
    IN username VARCHAR(100),
    IN custom_action_status VARCHAR(100),
    IN queryfic_browser VARCHAR(100),
    IN document_type VARCHAR(100),
    IN folder_type VARCHAR(100),
    IN topic_type VARCHAR(100)
)
BEGIN
    SET @sql = CONCAT('SELECT 
				camm.CAMM_Id,
                camm.CA_Id,
                camm.QB_Id,
                camm.DT_Id,
                camm.FT_Id,
                camm.TT_Id,
                f.FN_Name
                FROM ', custom_action_schema ,'.CustomActionModuleMapping camm
                JOIN ', custom_action_schema ,'.CustomAction ca ON camm.CA_Id = ca.CA_Id
                JOIN ', auth_server_schema ,'.User u ON ca.UH_Id = u.UH_Id
                JOIN ', custom_action_schema ,'.CustomActionStatus cas ON ca.CAS_Id = cas.CAS_Id
                JOIN ', custom_action_schema ,'.QueryficBrowser qb ON camm.QB_Id = qb.QB_Id
                LEFT JOIN ', knowledge_schema ,'.DocumentType dt ON camm.DT_Id = dt.DT_Id
                LEFT JOIN ', knowledge_schema ,'.FolderType ft ON camm.FT_Id = ft.FT_Id
                LEFT JOIN ', knowledge_schema ,'.TopicType tt ON camm.TT_Id = tt.TT_Id
                LEFT JOIN ', auth_server_schema,'.Functions f ON ca.FN_Id = f.FN_Id
                WHERE u.OH_Id = (SELECT OH_Id FROM ', auth_server_schema ,'.User WHERE UH_LoginName = ?) 
                  AND cas.CAS_Name = ?');

	IF queryfic_browser IS NOT NULL THEN
        SET @sql = CONCAT(@sql, ' AND qb.QB_Friendly_Name = ?');
    END IF;

    IF document_type IS NOT NULL THEN
        SET @sql = CONCAT(@sql, ' AND dt.DT_Name = ?');
    END IF;

    IF folder_type IS NOT NULL THEN
        SET @sql = CONCAT(@sql, ' AND ft.FT_Name = ?');
    END IF;

    IF topic_type IS NOT NULL THEN
        SET @sql = CONCAT(@sql, ' AND tt.TT_Name = ?');
    END IF;

    PREPARE stmt FROM @sql;
    SET @param_count = 2;

    SET @uh_loginname = username;
    SET @cas_name = custom_action_status;
    
    IF queryfic_browser IS NOT NULL THEN
        SET @param_count = @param_count + 1;
		SET @qb_friendly_name = queryfic_browser;
	END IF;

    IF document_type IS NOT NULL THEN
        SET @param_count = @param_count + 1;
        SET @dt_name = document_type;
    END IF;

    IF folder_type IS NOT NULL THEN
        SET @param_count = @param_count + 1;
        SET @ft_name = folder_type;
    END IF;

    IF topic_type IS NOT NULL THEN
        SET @param_count = @param_count + 1;
        SET @tt_name = topic_type;
    END IF;

    CASE @param_count
        WHEN 2 THEN
            EXECUTE stmt USING @uh_loginname, @cas_name;
        WHEN 3 THEN
            EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name;
        WHEN 4 THEN
            IF document_type IS NOT NULL THEN
                EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @dt_name;
            ELSEIF folder_type IS NOT NULL THEN
                EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @ft_name;
            ELSE
                EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @tt_name;
            END IF;
        WHEN 5 THEN
            IF document_type IS NOT NULL AND folder_type IS NOT NULL THEN
                EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @dt_name, @ft_name;
            ELSEIF document_type IS NOT NULL AND topic_type IS NOT NULL THEN
                EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @dt_name, @tt_name;
            ELSE
                EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @ft_name, @tt_name;
            END IF;
        WHEN 6 THEN
            EXECUTE stmt USING @uh_loginname, @cas_name, @qb_friendly_name, @dt_name, @ft_name, @tt_name;
    END CASE;

    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetRecords`(
    IN names_list TEXT
)
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE current_name VARCHAR(255);
    DECLARE cur CURSOR FOR SELECT name FROM temp_names;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    DROP TEMPORARY TABLE IF EXISTS temp_names;

    CREATE TEMPORARY TABLE temp_names (
        name VARCHAR(255)
    );

    SET @sql = CONCAT('INSERT INTO temp_names (name) VALUES ', REPLACE(names_list, ',', '), ('));
    SET @sql = CONCAT('INSERT INTO temp_names (name) VALUES (', @sql, ');');
    PREPARE stmt FROM @sql;
    EXECUTE stmt;
    DEALLOCATE PREPARE stmt;

    OPEN cur;

    DROP TEMPORARY TABLE IF EXISTS temp_results;
    CREATE TEMPORARY TABLE temp_results LIKE CustomAction;

    read_loop: LOOP
        FETCH cur INTO current_name;
        IF done THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO temp_results
        SELECT * FROM CustomAction WHERE CA_Name = current_name;
    END LOOP;

    CLOSE cur;

    SELECT * FROM temp_results;

    DROP TEMPORARY TABLE temp_names;
    DROP TEMPORARY TABLE temp_results;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUserByUsername`(
	IN _username VARCHAR(255)
)
BEGIN
	SELECT * FROM AuthServer.User
    WHERE UH_LoginName = _username;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetCustomActionsBasedOnRoles`(
	IN rolesList VARCHAR(255),
    IN customFunctionSchemaName VARCHAR(255),
    IN authServerSchemaName VARCHAR(255)
)
BEGIN
    -- Construct the dynamic SQL with the schema names
    SET @dynamicSQL = CONCAT(
        'SELECT DISTINCT(CustomAction.CA_Id), CustomAction.CA_Name FROM ', 
        customFunctionSchemaName, '.CustomAction AS CustomAction ',
        'LEFT JOIN ', authServerSchemaName, '.RoleFunctions AS RoleFunctions ON RoleFunctions.F_Id = CustomAction.FN_Id ',
        'LEFT JOIN ', authServerSchemaName, '.Role AS Role ON Role.RH_Id = RoleFunctions.RH_Id ',
        'WHERE FIND_IN_SET(Role.RH_RoleName, ?)');

    -- Prepare the dynamic SQL query
    PREPARE stmt FROM @dynamicSQL;

    -- Execute the prepared statement with rolesList as a parameter
    SET @roles_data = rolesList;
    EXECUTE stmt USING @roles_data;

    -- Clean up the prepared statement
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetCustomActionForProjectType`(
    IN custom_action_schema VARCHAR(255),
    IN auth_server_schema VARCHAR(255),
    IN knowledge_schema VARCHAR(255),
    IN username VARCHAR(255),
    IN custom_action_status VARCHAR(255),
    IN project_type VARCHAR(255)
)
BEGIN
    SET @sql = CONCAT('SELECT
				ca.CA_Id,
				ca.CA_Name,
                ca.FN_Id,
                f.FN_Name
                FROM ', custom_action_schema ,'.CustomActionProjectType capt
                JOIN ', custom_action_schema ,'.CustomAction ca ON capt.CA_Id = ca.CA_Id
                JOIN ', auth_server_schema ,'.User u ON ca.UH_Id = u.UH_Id
                JOIN ', custom_action_schema ,'.CustomActionStatus cas ON ca.CAS_Id = cas.CAS_Id
                LEFT JOIN ', knowledge_schema ,'.ProjectType pt ON capt.PRT_Id = pt.PRT_Id
                LEFT JOIN ', auth_server_schema,'.Functions f ON ca.FN_Id = f.FN_Id
                WHERE u.OH_Id = (SELECT OH_Id FROM ', auth_server_schema ,'.User WHERE UH_LoginName = ?) 
                  AND pt.PRT_Name = ? AND cas.CAS_Name = ?');

	PREPARE stmt FROM @sql;
    SET @username = username;
    SET @project_type = project_type;
    SET @custom_action_status = custom_action_status;
    EXECUTE stmt USING @username, @project_type, @custom_action_status;
    DEALLOCATE PREPARE stmt;
END ;;
DELIMITER ;

DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `tasklistia`(
    IN _username VARCHAR(255)
)
BEGIN
    DECLARE UH_Id_ BIGINT;
    DECLARE AT_Id_ BIGINT;
    DECLARE CAS_Id_ SMALLINT;

    -- Get user id safely
    SELECT UH_Id INTO UH_Id_
    FROM AuthServer.User
    WHERE UH_LoginName = _username
    LIMIT 1;

    IF UH_Id_ IS NULL THEN
        SET UH_Id_ = -1;
    END IF;

    -- Get AT_Id for 'task list ia'
    SELECT AT_Id INTO AT_Id_
    FROM ActionTypes
    WHERE AT_Name = 'task list ia'
    LIMIT 1;

    IF AT_Id_ IS NULL THEN
        SET AT_Id_ = 1;
    END IF;

    -- Get CAS_Id for 'show'
    SELECT CAS_Id INTO CAS_Id_
    FROM CustomActionStatus
    WHERE CAS_Name = 'show'
    LIMIT 1;

    IF CAS_Id_ IS NULL THEN
        SET CAS_Id_ = -1;
    END IF;

    -- Return all columns; include username
    SELECT
        CA.CA_Id,
        CA.CA_Name,
        CA.CA_Title,
        CA.CA_Description,
        CA.CA_Input_Widget,
        CA.CA_Output_Variable_Name,
        CA.CA_FileName,
        CA.CA_Created_On_Timestamp AS created_on,
        CA.CA_Updated_On_Timestamp AS last_updated_on,
        CA.AT_Id,
        CA.CF_Id,
        CF.CF_Friendly_Name AS function_name,
        CF.CF_Prompt_Code AS prompt_code,
        CAS.CAS_Name AS status,
        UH.UH_LoginName AS username,
        TRUE AS is_valid
    FROM CustomAction CA
    LEFT JOIN CustomFunction CF ON CA.CF_Id = CF.CF_Id
    LEFT JOIN CustomActionStatus CAS ON CA.CAS_Id = CAS.CAS_Id
    LEFT JOIN AuthServer.User UH ON CA.UH_Id = UH.UH_Id
    WHERE CA.AT_Id = AT_Id_
      AND CA.CAS_Id = CAS_Id_
      AND CA.UH_Id = UH_Id_;
END;;
DELIMITER ;