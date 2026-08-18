/*
============================================================
File Name  : 040_Create_Risk_Level.sql
Module     : Reference
Table      : reference.Risk_Level
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores customer risk classifications.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Risk_Level', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Risk_Level;
END;
GO

CREATE TABLE reference.Risk_Level
(
    Risk_Level_ID INT IDENTITY(1,1) NOT NULL,

    Risk_Level_Code VARCHAR(20) NOT NULL,

    Risk_Level_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Risk_Level_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Risk_Level_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Risk_Level
        PRIMARY KEY CLUSTERED(Risk_Level_ID),

    CONSTRAINT UQ_Risk_Level_Code
        UNIQUE(Risk_Level_Code),

    CONSTRAINT UQ_Risk_Level_Name
        UNIQUE(Risk_Level_Name)
);
GO