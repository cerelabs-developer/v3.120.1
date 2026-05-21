-- ====================================================
-- Stored Procedure - GetMetadataDetails
-- ====================================================
DROP procedure IF EXISTS `GetMetadataDetails`;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetMetadataDetails`(
    IN pstr_client_type TEXT,
    IN pstr_industry TEXT,
    IN pstr_business_function TEXT,
    IN pstr_document_type TEXT
)
BEGIN

    SELECT DISTINCT
        mct.MDCT_Name AS client_type,
        mct.MDCT_Industry AS industry,
        mct.MDCT_Type_Of_Business_Function AS business_function,

        (
            SELECT DISTINCT omds2.OMS_Value
            FROM ObjectMetaDataStore omds2

            INNER JOIN MetaDataMaster mdm2
                ON mdm2.MDM_Id = omds2.MDM_Id

            WHERE
                mdm2.MDM_Name = 'document_type'

                AND omds2.QDO_Id IN
                (
                    SELECT omds1.QDO_Id
                    FROM ObjectMetaDataStore omds1
                    WHERE
                        omds1.OMS_Value COLLATE utf8mb4_unicode_ci
                        LIKE CONCAT('%', mct.MDCT_Name, '%')
                )

            LIMIT 1

        ) AS document_type

    FROM MetadataClientType mct

    WHERE

        (
            pstr_client_type IS NULL
            OR pstr_client_type = ''
            OR mct.MDCT_Name COLLATE utf8mb4_unicode_ci
               LIKE CONCAT('%', pstr_client_type, '%')
        )

        AND

        (
            pstr_industry IS NULL
            OR pstr_industry = ''
            OR mct.MDCT_Industry COLLATE utf8mb4_unicode_ci
               LIKE CONCAT('%', pstr_industry, '%')
        )
        AND

        (
            pstr_business_function IS NULL
            OR pstr_business_function = ''
            OR mct.MDCT_Type_Of_Business_Function COLLATE utf8mb4_unicode_ci
               LIKE CONCAT('%', pstr_business_function, '%')
        );

END ;;
DELIMITER ;


DROP procedure IF EXISTS `GetClientMetadataValueFromUuid`;
DELIMITER ;;
CREATE DEFINER=`root`@`%` PROCEDURE `GetClientMetadataValueFromUuid`(
    IN p_uuid JSON
)
BEGIN

    SELECT 
        QDO.QDO_DataObjectUUID,
		QDO.QDO_FilePath,
        QDO.QDO_DataObjectName,
        OMS.OMS_Value,
        MDCT.MDCT_Name,
        MDCT.MDCT_Industry,
        MDCT.MDCT_Type_Of_Business_Function
    FROM JSON_TABLE(
        p_uuid,
        '$[*]' COLUMNS (
            uuid VARCHAR(255) PATH '$'
        )
    ) AS U

    JOIN QDataObject QDO
        ON QDO.QDO_DataObjectUUID = U.uuid

    JOIN ObjectMetaDataStore OMS
        ON QDO.QDO_Id = OMS.QDO_Id

    LEFT JOIN MetadataClientType MDCT
        ON OMS.OMS_Value COLLATE utf8mb4_unicode_ci
           LIKE CONCAT('%', MDCT.MDCT_Name, '%')

    WHERE OMS.MDM_Id = 1;

END ;;
DELIMITER ;