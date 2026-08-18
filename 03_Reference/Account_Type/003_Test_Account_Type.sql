/*
============================================================
File Name  : 003_Test_Account_Type.sql
Purpose    : Verify Account_Type data
============================================================
*/

USE CoreBankingDB;
GO

SELECT *
FROM reference.Account_Type
ORDER BY Account_Type_ID;