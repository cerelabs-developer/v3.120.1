-- MySQL dump 10.13  Distrib 8.0.23, for Linux (x86_64)
--
-- Host: 10.10.1.53    Database: AuthServer
-- ------------------------------------------------------
-- Server version	8.0.22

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
-- Table structure for table `BusinessUsecase`
--

DROP TABLE IF EXISTS `BusinessUsecase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `BusinessUsecase` (
  `BU_Id` bigint NOT NULL AUTO_INCREMENT,
  `BU_Name` varchar(255) NOT NULL,
  PRIMARY KEY (`BU_Id`),
  UNIQUE KEY `BU_Id_UNIQUE` (`BU_Id`),
  UNIQUE KEY `BU_Name_UNIQUE` (`BU_Name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Functions`
--

DROP TABLE IF EXISTS `Functions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Functions` (
  `FN_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `FN_Name` varchar(255) NOT NULL,
  `BU_Id` bigint NOT NULL,
  PRIMARY KEY (`FN_Id`),
  UNIQUE KEY `FN_Id_UNIQUE` (`FN_Id`),
  UNIQUE KEY `FN_Name_UNIQUE` (`FN_Name`),
  KEY `fk_Functions_1_idx` (`BU_Id`),
  CONSTRAINT `fk_Functions_1` FOREIGN KEY (`BU_Id`) REFERENCES `BusinessUsecase` (`BU_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Organization`
--

DROP TABLE IF EXISTS `Organization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Organization` (
  `OH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `OH_Name` varchar(255) NOT NULL DEFAULT 'NA',
  `OH_Code` varchar(255) NOT NULL,
  `OH_Default_UH_Id` bigint NOT NULL DEFAULT '-1',
  `OH_Mail` varchar(255) NOT NULL,
  `ORT_Id` bigint unsigned NOT NULL,
  `OH_Ip` varchar(255) NOT NULL,
  PRIMARY KEY (`OH_Id`),
  UNIQUE KEY `OH_Id_UNIQUE` (`OH_Id`),
  UNIQUE KEY `OH_Code_UNIQUE` (`OH_Code`),
  UNIQUE KEY `OH_Name_UNIQUE` (`OH_Name`),
  UNIQUE KEY `OH_Mail_UNIQUE` (`OH_Mail`),
  KEY `fk_Organization_1_idx` (`ORT_Id`),
  CONSTRAINT `fk_Organization_1` FOREIGN KEY (`ORT_Id`) REFERENCES `OrganizationType` (`ORT_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `OrganizationBusinessUsecase`
--

DROP TABLE IF EXISTS `OrganizationBusinessUsecase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrganizationBusinessUsecase` (
  `OBU_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `OH_Id` bigint unsigned NOT NULL,
  `BU_Id` bigint NOT NULL,
  UNIQUE KEY `OBU_Id_UNIQUE` (`OBU_Id`),
  KEY `fk_OrganizationBusinessUsecase_1_idx` (`OH_Id`),
  KEY `fk_OrganizationBusinessUsecase_2_idx` (`BU_Id`),
  CONSTRAINT `fk_OrganizationBusinessUsecase_1` FOREIGN KEY (`OH_Id`) REFERENCES `Organization` (`OH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_OrganizationBusinessUsecase_2` FOREIGN KEY (`BU_Id`) REFERENCES `BusinessUsecase` (`BU_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `OrganizationType`
--

DROP TABLE IF EXISTS `OrganizationType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `OrganizationType` (
  `ORT_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ORT_OrganizationType` varchar(255) NOT NULL,
  PRIMARY KEY (`ORT_Id`),
  UNIQUE KEY `ORT_Id_UNIQUE` (`ORT_Id`),
  UNIQUE KEY `ORT_OrganizationType_UNIQUE` (`ORT_OrganizationType`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `RegistrationType`
--

DROP TABLE IF EXISTS `RegistrationType`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RegistrationType` (
  `RT_Id` bigint NOT NULL AUTO_INCREMENT,
  `RT_Name` varchar(255) NOT NULL,
  `RT_Enabled` tinyint(1) NOT NULL,
  PRIMARY KEY (`RT_Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Role`
--

DROP TABLE IF EXISTS `Role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Role` (
  `RH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `RH_RoleName` varchar(255) NOT NULL,
  `BU_Id` bigint NOT NULL,
  `RH_IsDefaultRoleForBusiness` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`RH_Id`),
  KEY `fk_Role_1_idx` (`BU_Id`),
  CONSTRAINT `fk_Role_1` FOREIGN KEY (`BU_Id`) REFERENCES `BusinessUsecase` (`BU_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `RoleFunctions`
--

DROP TABLE IF EXISTS `RoleFunctions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RoleFunctions` (
  `RF_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `RH_Id` bigint unsigned NOT NULL,
  `F_Id` bigint unsigned NOT NULL,
  PRIMARY KEY (`RF_Id`),
  UNIQUE KEY `RF_Id_UNIQUE` (`RF_Id`),
  KEY `fk_RoleFunctions_1_idx` (`RH_Id`),
  KEY `fk_RoleFunctions_2_idx` (`F_Id`),
  CONSTRAINT `fk_RoleFunctions_1` FOREIGN KEY (`RH_Id`) REFERENCES `Role` (`RH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_RoleFunctions_2` FOREIGN KEY (`F_Id`) REFERENCES `Functions` (`FN_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SpringSession`
--

DROP TABLE IF EXISTS `SpringSession`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SpringSession` (
  `PRIMARY_ID` char(36) NOT NULL,
  `SESSION_ID` char(36) NOT NULL,
  `CREATION_TIME` bigint NOT NULL,
  `LAST_ACCESS_TIME` bigint NOT NULL,
  `MAX_INACTIVE_INTERVAL` int NOT NULL,
  `EXPIRY_TIME` bigint NOT NULL,
  `PRINCIPAL_NAME` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`PRIMARY_ID`),
  UNIQUE KEY `SPRING_SESSION_IX1` (`SESSION_ID`),
  KEY `SPRING_SESSION_IX2` (`EXPIRY_TIME`),
  KEY `SPRING_SESSION_IX3` (`PRINCIPAL_NAME`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SpringSession_ATTRIBUTES`
--

DROP TABLE IF EXISTS `SpringSession_ATTRIBUTES`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `SpringSession_ATTRIBUTES` (
  `SESSION_PRIMARY_ID` char(36) NOT NULL,
  `ATTRIBUTE_NAME` varchar(255) NOT NULL,
  `ATTRIBUTE_BYTES` blob NOT NULL,
  PRIMARY KEY (`SESSION_PRIMARY_ID`,`ATTRIBUTE_NAME`),
  CONSTRAINT `SPRING_SESSION_ATTRIBUTES_FK` FOREIGN KEY (`SESSION_PRIMARY_ID`) REFERENCES `SpringSession` (`PRIMARY_ID`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ROW_FORMAT=DYNAMIC;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `User`
--

DROP TABLE IF EXISTS `User`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `User` (
  `UH_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `UH_FirstName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'NA',
  `UH_LastName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL DEFAULT 'NA',
  `UH_LoginName` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `UH_LoginPassword` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci DEFAULT NULL,
  `UH_LoginCreationDateTime` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `UH_LoginExpiryDateTime` datetime NOT NULL DEFAULT '0001-01-01 00:00:00',
  `OH_Id` bigint unsigned NOT NULL,
  `UH_Code` varchar(255) NOT NULL,
  `UH_IsVerified` bigint NOT NULL DEFAULT '-1',
  `UH_UserEmailId` varchar(255) NOT NULL DEFAULT 'NA',
  `UH_MobileNumber` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`UH_Id`),
  UNIQUE KEY `UH_Id_UNIQUE` (`UH_Id`),
  UNIQUE KEY `UH_Code_UNIQUE` (`UH_Code`),
  UNIQUE KEY `UH_MobileNumber_UNIQUE` (`UH_MobileNumber`),
  KEY `fk_User_1_idx` (`OH_Id`),
  CONSTRAINT `fk_User_1` FOREIGN KEY (`OH_Id`) REFERENCES `Organization` (`OH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `UserAuthConfig`
--

DROP TABLE IF EXISTS `UserAuthConfig`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserAuthConfig` (
  `UAC_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `UH_Id` bigint unsigned NOT NULL,
  `UH_AccessToken` varchar(1023) DEFAULT NULL,
  `UH_RefreshToken` varchar(1023) DEFAULT NULL,
  `UH_AccessTokenExpireTimeInMinutes` bigint NOT NULL DEFAULT '5256000',
  `UH_RefreshTokenExpireTimeInDays` bigint NOT NULL DEFAULT '3650',
  `UH_AuthorizationCode` varchar(1023) DEFAULT NULL,
  `UAT_Auth_Provider` bigint DEFAULT NULL,
  PRIMARY KEY (`UAC_Id`),
  UNIQUE KEY `UAC_Id_UNIQUE` (`UAC_Id`),
  KEY `fk_UserAuthConfig_1_idx` (`UH_Id`),
  KEY `fk_UserAuthConfig_2_idx` (`UAT_Auth_Provider`),
  CONSTRAINT `fk_UserAuthConfig_1` FOREIGN KEY (`UH_Id`) REFERENCES `User` (`UH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_UserAuthConfig_2` FOREIGN KEY (`UAT_Auth_Provider`) REFERENCES `RegistrationType` (`RT_Id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `UserRole`
--

DROP TABLE IF EXISTS `UserRole`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `UserRole` (
  `UR_Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `RH_Id` bigint unsigned NOT NULL,
  `UH_Id` bigint unsigned NOT NULL,
  PRIMARY KEY (`UR_Id`),
  UNIQUE KEY `UR_Id_UNIQUE` (`UR_Id`),
  KEY `fk_UserRole_1_idx` (`RH_Id`),
  KEY `fk_UserRole_2_idx` (`UH_Id`),
  CONSTRAINT `fk_UserRole_1` FOREIGN KEY (`RH_Id`) REFERENCES `Role` (`RH_Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_UserRole_2` FOREIGN KEY (`UH_Id`) REFERENCES `User` (`UH_Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping routines for database 'AuthServer'
--
/*!50003 DROP PROCEDURE IF EXISTS `checkIfGoogleUserExist` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `checkIfGoogleUserExist`(IN username_to_check VARCHAR(255))
BEGIN
	DECLARE RT_Google INT DEFAULT 2;
    DECLARE RT_Queryfic INT DEFAULT 1;
    DECLARE user_id VARCHAR(1024);
    DECLARE user_loginname VARCHAR(1024);
    DECLARE user_loginpassword VARCHAR(1024);
    DECLARE user_emailid VARCHAR(1024);
    DECLARE user_rt_id VARCHAR(1024);
    DECLARE user_message INT DEFAULT 0;

    SELECT UH_Id, UH_LoginName, UH_LoginPassword, UH_UserEmailId
    INTO user_id, user_loginname, user_loginpassword, user_emailid
    FROM AuthServer.User
    WHERE UH_UserEmailId = username_to_check;

    SELECT UAT_Auth_Provider
    INTO user_rt_id
    FROM AuthServer.UserAuthConfig
    WHERE UH_Id = user_id;

    IF user_rt_id = RT_Google THEN
		IF username_to_check = user_emailid THEN
			-- valid logged in using google
			SELECT 1 as user_message;
		ELSE
			-- Bad credentials, register using google
			SELECT 0 as user_message;
		END IF;
	ELSE
		SELECT user_message;
	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `CheckRegistrationType` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `CheckRegistrationType`(IN username_to_check VARCHAR(255), IN password_to_check VARCHAR(255), IN bool_password boolean)
BEGIN
	DECLARE RT_Google INT DEFAULT 2;
    DECLARE RT_Queryfic INT DEFAULT 1;
    DECLARE user_id VARCHAR(1024);
    DECLARE user_loginname VARCHAR(1024);
    DECLARE user_loginpassword VARCHAR(1024);
    DECLARE user_emailid VARCHAR(1024);
    DECLARE user_rt_id VARCHAR(1024);
    DECLARE user_message INT DEFAULT -1;

    SELECT UH_Id, UH_LoginName, UH_LoginPassword, UH_UserEmailId
    INTO user_id, user_loginname, user_loginpassword, user_emailid
    FROM AuthServer.User
    WHERE UH_LoginName = username_to_check;

     SELECT UAT_Auth_Provider
    INTO user_rt_id
    FROM AuthServer.UserAuthConfig
    WHERE UH_Id = user_id;
	
    IF user_rt_id = RT_Google THEN
		IF username_to_check = user_emailid THEN
			-- valid logged in using google
			SELECT 1 as user_message;
		ELSE
			-- Bad credentials, register using google
			SELECT 0 as user_message;
		END IF;
	ELSEIF user_rt_id = RT_Queryfic THEN
		IF username_to_check = user_loginname AND bool_password THEN
			-- valid logged in using queryfic
			SELECT 1 as user_message;
		ELSE
			-- Bad credentials 
			SELECT -1 as user_message;
		END IF;
	ELSE
		SELECT user_message;
	END IF;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `getRolesUsingFunctionId` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `getRolesUsingFunctionId`(IN function_id BIGINT)
BEGIN

SELECT Role.RH_Id, Role.RH_RoleName FROM AuthServer.Functions AS Functions
LEFT JOIN AuthServer.RoleFunctions AS RoleFunctions ON Functions.FN_Id = RoleFunctions.F_Id
LEFT JOIN AuthServer.Role AS Role ON Role.RH_Id = RoleFunctions.RH_Id
WHERE Functions.FN_Id = function_id;
 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetUserData` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUserData`(IN username varchar(255))
BEGIN
SET SESSION group_concat_max_len = 10000;
SELECT uh.UH_Id, UH_LoginName, UH_LoginPassword, 
UH_LoginExpiryDateTime, concat(RH_RoleName,':',GROUP_CONCAT(ft.FN_Name)) AS RoleFunctions FROM User uh 
inner join UserRole ur 
inner join Role rh 
inner join RoleFunctions rf
inner join Functions ft
on (uh.UH_Id=ur.UH_Id) and (ur.RH_Id=rh.RH_Id) and (rh.RH_Id=rf.RH_Id) and (rf.F_Id=ft.FN_Id)
where UH_LoginName=username
GROUP BY uh.UH_Id, uh.UH_LoginName, uh.UH_LoginPassword, uh.UH_LoginExpiryDateTime, rh.RH_RoleName;
 
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetUserDetailsAndAuhoritiesForQueryfic` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUserDetailsAndAuhoritiesForQueryfic`(IN p_username VARCHAR(255))
BEGIN
	SET SESSION group_concat_max_len = 10000;
	SELECT
        UH_LoginName AS username,
        UH_LoginPassword AS password,
        CONCAT(Role.RH_RoleName, ':', GROUP_CONCAT(Functions.FN_Name)) AS `RoleFunctions`,
        CASE WHEN UH_IsVerified = 1 THEN TRUE ELSE FALSE END AS enabled,
        FALSE AS some_field, -- Add your field as needed
        CASE WHEN UH_LoginExpiryDateTime > NOW() THEN FALSE ELSE TRUE END AS accExpired,
        FALSE AS another_field -- Add your field as needed
    FROM User
	JOIN UserRole ON User.UH_Id = UserRole.UH_id
    JOIN Role ON UserRole.RH_Id = Role.RH_Id
    JOIN RoleFunctions ON RoleFunctions.RH_Id = Role.RH_Id
    JOIN Functions ON Functions.FN_Id = RoleFunctions.F_Id
    WHERE User.UH_LoginName = p_username
    GROUP BY User.UH_LoginName, Role.RH_RoleName, User.UH_LoginPassword, User.UH_IsVerified, User.UH_LoginExpiryDateTime;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetUserDetailsAndAuthoritiesForGoogle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_AUTO_VALUE_ON_ZERO' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUserDetailsAndAuthoritiesForGoogle`(IN p_user_email VARCHAR(255))
BEGIN
    -- Get User Details
    SELECT
        UH_UserEmailId AS UH_UserEmailId,
        CONCAT(Role.RH_RoleName, ':', GROUP_CONCAT(Functions.FN_Name)) AS `RoleFunctions`,
        CASE WHEN UH_IsVerified = 1 THEN TRUE ELSE FALSE END AS enabled,
        FALSE AS some_field,
        CASE WHEN UH_LoginExpiryDateTime > NOW() THEN FALSE ELSE TRUE END AS accExpired,
        FALSE AS another_field
    FROM User
    JOIN UserRole ON User.UH_Id = UserRole.UH_id
    JOIN Role ON UserRole.RH_Id = Role.RH_Id
    JOIN RoleFunctions ON RoleFunctions.RH_Id = Role.RH_Id
    JOIN Functions ON Functions.FN_Id = RoleFunctions.F_Id
    WHERE User.UH_UserEmailId = p_user_email
    GROUP BY User.UH_LoginName, Role.RH_RoleName;
END ;;
DELIMITER ;

/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `checkIfMicrosoftUserExist` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `checkIfMicrosoftUserExist`(IN username_to_check VARCHAR(255))
BEGIN
	DECLARE RT_Microsoft INT DEFAULT 3;
    DECLARE RT_Queryfic INT DEFAULT 1;
    DECLARE user_id VARCHAR(1024);
    DECLARE user_loginname VARCHAR(1024);
    DECLARE user_loginpassword VARCHAR(1024);
    DECLARE user_emailid VARCHAR(1024);
    DECLARE user_rt_id VARCHAR(1024);
    DECLARE user_message INT DEFAULT 0;

    SELECT UH_Id, UH_LoginName, UH_LoginPassword, UH_UserEmailId
    INTO user_id, user_loginname, user_loginpassword, user_emailid
    FROM AuthServer.User
    WHERE UH_UserEmailId = username_to_check;

    SELECT UAT_Auth_Provider
    INTO user_rt_id
    FROM AuthServer.UserAuthConfig
    WHERE UH_Id = user_id;

    IF user_rt_id = RT_Microsoft THEN
		IF username_to_check = user_emailid THEN
			-- valid logged in using microsoft
			SELECT 1 as user_message;
		ELSE
			-- Bad credentials, register using microsoft
			SELECT 0 as user_message;
		END IF;
	ELSE
		SELECT user_message;
	END IF;
END ;;
DELIMITER ;

/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `GetUserDetailsAndAuthoritiesForMicrosoft` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetUserDetailsAndAuthoritiesForMicrosoft`(
    IN p_user_email VARCHAR(255)
)
BEGIN
    SELECT
        ANY_VALUE(U.UH_UserEmailId)   AS UH_UserEmailId,

        CONCAT(
            R.RH_RoleName,
            ':',
            GROUP_CONCAT(DISTINCT F.FN_Name ORDER BY F.FN_Name)
        ) AS RoleFunctions,

        CASE 
            WHEN ANY_VALUE(U.UH_IsVerified) = 1 
            THEN TRUE 
            ELSE FALSE 
        END AS enabled,

        FALSE AS some_field,

        CASE 
            WHEN ANY_VALUE(U.UH_LoginExpiryDateTime) > NOW() 
            THEN FALSE 
            ELSE TRUE 
        END AS accExpired,

        FALSE AS another_field

    FROM User U
    JOIN UserRole UR       ON U.UH_Id = UR.UH_Id
    JOIN Role R            ON UR.RH_Id = R.RH_Id
    JOIN RoleFunctions RF  ON RF.RH_Id = R.RH_Id
    JOIN Functions F       ON F.FN_Id = RF.F_Id

    WHERE U.UH_UserEmailId = p_user_email

    GROUP BY
        U.UH_LoginName,
        R.RH_RoleName;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-14 18:41:07
