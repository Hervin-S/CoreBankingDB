/*
============================================================
File Name  : 030_Test_Address_Type.sql
Module     : Reference
Table      : reference.Address_Type
Description: Validates Address_Type master data.
============================================================
*/

USE CoreBankingDB;
GO

SELECT
    Address_Type_ID,
    Address_Type_Code,
    Address_Type_Name,
    Description,
    Display_Order,
    Is_Active,
    Created_Date
FROM reference.Address_Type
ORDER BY Display_Order;
GO