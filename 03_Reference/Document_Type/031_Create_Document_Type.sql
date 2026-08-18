/*
============================================================
File Name  : 031_Create_Document_Type.sql
Module     : Reference
Table      : reference.Document_Type
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores supported customer document types.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Document_Type', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Document_Type;
END;
GO

CREATE TABLE reference.Document_Type
(
    Document_Type_ID INT IDENTITY(1,1) NOT NULL,

    Document_Type_Code VARCHAR(20) NOT NULL,

    Document_Type_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Document_Type_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Document_Type_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Document_Type
        PRIMARY KEY CLUSTERED(Document_Type_ID),

    CONSTRAINT UQ_Document_Type_Code
        UNIQUE(Document_Type_Code),

    CONSTRAINT UQ_Document_Type_Name
        UNIQUE(Document_Type_Name)
);
GO