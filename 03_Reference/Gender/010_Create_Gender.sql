/*
============================================================
File Name  : 010_Create_Gender.sql
Module     : Reference
Table      : reference.Gender
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores supported gender values.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Gender', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Gender;
END;
GO

CREATE TABLE reference.Gender
(
    Gender_ID INT IDENTITY(1,1) NOT NULL,

    Gender_Code CHAR(1) NOT NULL,

    Gender_Name NVARCHAR(20) NOT NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Gender_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Gender_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Gender
        PRIMARY KEY CLUSTERED (Gender_ID),

    CONSTRAINT UQ_Gender_Code
        UNIQUE (Gender_Code),

    CONSTRAINT UQ_Gender_Name
        UNIQUE (Gender_Name),

    CONSTRAINT UQ_Gender_Display_Order
        UNIQUE (Display_Order)
);
GO