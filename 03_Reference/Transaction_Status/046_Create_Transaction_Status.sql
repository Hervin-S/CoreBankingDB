/*
============================================================
File Name  : 046_Create_Transaction_Status.sql
Module     : Reference
Table      : reference.Transaction_Status
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores valid transaction processing statuses.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Transaction_Status', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Transaction_Status;
END;
GO

CREATE TABLE reference.Transaction_Status
(
    Transaction_Status_ID INT IDENTITY(1,1) NOT NULL,

    Transaction_Status_Code VARCHAR(30) NOT NULL,

    Transaction_Status_Name NVARCHAR(100) NOT NULL,

    Description NVARCHAR(300) NULL,

    Is_Final BIT NOT NULL
        CONSTRAINT DF_Transaction_Status_Is_Final
        DEFAULT (0),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Transaction_Status_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Transaction_Status_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Transaction_Status
        PRIMARY KEY CLUSTERED(Transaction_Status_ID),

    CONSTRAINT UQ_Transaction_Status_Code
        UNIQUE(Transaction_Status_Code),

    CONSTRAINT UQ_Transaction_Status_Name
        UNIQUE(Transaction_Status_Name)
);
GO