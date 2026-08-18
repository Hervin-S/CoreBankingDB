/*
============================================================
File Name  : 019_Create_Country.sql
Module     : Reference
Table      : reference.Country
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores supported countries.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Country','U') IS NOT NULL
BEGIN
    DROP TABLE reference.Country;
END;
GO

CREATE TABLE reference.Country
(
    Country_ID INT IDENTITY(1,1) NOT NULL,

    Country_Code CHAR(3) NOT NULL,

    Country_Name NVARCHAR(100) NOT NULL,

    ISO_Code CHAR(2) NOT NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Country_Is_Active DEFAULT(1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Country_Created_Date DEFAULT(SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Country
        PRIMARY KEY CLUSTERED (Country_ID),

    CONSTRAINT UQ_Country_Code
        UNIQUE(Country_Code),

    CONSTRAINT UQ_Country_Name
        UNIQUE(Country_Name),

    CONSTRAINT UQ_Country_ISO
        UNIQUE(ISO_Code)
);
GO