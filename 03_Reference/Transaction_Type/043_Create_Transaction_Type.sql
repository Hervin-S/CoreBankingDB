/*
============================================================
File Name  : 043_Create_Transaction_Type.sql
Module     : Reference
Table      : reference.Transaction_Type
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores valid banking transaction types.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Transaction_Type', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Transaction_Type;
END;
GO

CREATE TABLE reference.Transaction_Type
(
    Transaction_Type_ID INT IDENTITY(1,1) NOT NULL,

    Transaction_Type_Code VARCHAR(30) NOT NULL,

    Transaction_Type_Name NVARCHAR(100) NOT NULL,

    Description NVARCHAR(300) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Transaction_Type_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Transaction_Type_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Transaction_Type
        PRIMARY KEY CLUSTERED(Transaction_Type_ID),

    CONSTRAINT UQ_Transaction_Type_Code
        UNIQUE(Transaction_Type_Code),

    CONSTRAINT UQ_Transaction_Type_Name
        UNIQUE(Transaction_Type_Name)
);
GO