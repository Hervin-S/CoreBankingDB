/*
============================================================
File Name  : 049_Create_Transaction_Channel.sql
Module     : Reference
Table      : reference.Transaction_Channel
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores channels through which banking
             transactions can be initiated.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Transaction_Channel', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Transaction_Channel;
END;
GO

CREATE TABLE reference.Transaction_Channel
(
    Transaction_Channel_ID INT IDENTITY(1,1) NOT NULL,

    Transaction_Channel_Code VARCHAR(30) NOT NULL,

    Transaction_Channel_Name NVARCHAR(100) NOT NULL,

    Description NVARCHAR(300) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Transaction_Channel_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Transaction_Channel_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Transaction_Channel
        PRIMARY KEY CLUSTERED(Transaction_Channel_ID),

    CONSTRAINT UQ_Transaction_Channel_Code
        UNIQUE(Transaction_Channel_Code),

    CONSTRAINT UQ_Transaction_Channel_Name
        UNIQUE(Transaction_Channel_Name)
);
GO