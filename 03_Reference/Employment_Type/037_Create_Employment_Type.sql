/*
============================================================
File Name  : 037_Create_Employment_Type.sql
Module     : Reference
Table      : reference.Employment_Type
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores valid employment classifications.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Employment_Type', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Employment_Type;
END;
GO

CREATE TABLE reference.Employment_Type
(
    Employment_Type_ID INT IDENTITY(1,1) NOT NULL,

    Employment_Type_Code VARCHAR(20) NOT NULL,

    Employment_Type_Name NVARCHAR(100) NOT NULL,

    Description NVARCHAR(200) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Employment_Type_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Employment_Type_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Employment_Type
        PRIMARY KEY CLUSTERED(Employment_Type_ID),

    CONSTRAINT UQ_Employment_Type_Code
        UNIQUE(Employment_Type_Code),

    CONSTRAINT UQ_Employment_Type_Name
        UNIQUE(Employment_Type_Name)
);
GO