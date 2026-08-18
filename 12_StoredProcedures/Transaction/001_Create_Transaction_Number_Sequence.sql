/*
============================================================
File Name  : 001_Create_Transaction_Number_Sequence.sql
Module     : Stored Procedures / Transaction
Object     : banking.Seq_Transaction_Number
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Generates unique transaction numbers.
============================================================
*/

USE CoreBankingDB;
GO

IF NOT EXISTS
(
    SELECT 1
    FROM sys.sequences
    WHERE name = 'Seq_Transaction_Number'
      AND schema_id = SCHEMA_ID('banking')
)
BEGIN

    CREATE SEQUENCE banking.Seq_Transaction_Number
        AS BIGINT
        START WITH 1000000001
        INCREMENT BY 1;

END;
GO