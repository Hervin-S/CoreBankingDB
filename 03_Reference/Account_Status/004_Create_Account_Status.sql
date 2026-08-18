/*
============================================================
File Name  : 004_Create_Account_Status.sql
Module     : Reference
Table      : reference.Account_Status
Author     : Hervin
Project    : Enterprise Core Banking Database
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Account_Status', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Account_Status;
END;
GO

CREATE TABLE reference.Account_Status
(
    Account_Status_ID INT IDENTITY(1,1) NOT NULL,

    Status_Code VARCHAR(10) NOT NULL,

    Status_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Status_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Status_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Account_Status
        PRIMARY KEY CLUSTERED (Account_Status_ID),

    CONSTRAINT UQ_Account_Status_Code
        UNIQUE (Status_Code),

    CONSTRAINT UQ_Account_Status_Name
        UNIQUE (Status_Name)
);
GO