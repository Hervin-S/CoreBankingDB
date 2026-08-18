/*
============================================================
File Name  : 028_Create_Address_Type.sql
Module     : Reference
Table      : reference.Address_Type
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores valid customer address types.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Address_Type', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Address_Type;
END;
GO

CREATE TABLE reference.Address_Type
(
    Address_Type_ID INT IDENTITY(1,1) NOT NULL,

    Address_Type_Code VARCHAR(20) NOT NULL,

    Address_Type_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Address_Type_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Address_Type_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Address_Type
        PRIMARY KEY CLUSTERED(Address_Type_ID),

    CONSTRAINT UQ_Address_Type_Code
        UNIQUE(Address_Type_Code),

    CONSTRAINT UQ_Address_Type_Name
        UNIQUE(Address_Type_Name)
);
GO