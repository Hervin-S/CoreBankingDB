/*
============================================================
File Name  : 007_Create_Currency.sql
Module     : Reference
Table      : reference.Currency
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores supported currencies.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Currency', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Currency;
END;
GO

CREATE TABLE reference.Currency
(
    Currency_ID INT IDENTITY(1,1) NOT NULL,

    Currency_Code CHAR(3) NOT NULL,

    Currency_Name NVARCHAR(50) NOT NULL,

    Currency_Symbol NVARCHAR(10) NOT NULL,

    ISO_Numeric_Code SMALLINT NOT NULL,

    Decimal_Places TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Currency_Is_Active DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Currency_Created_Date DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Currency
        PRIMARY KEY CLUSTERED (Currency_ID),

    CONSTRAINT UQ_Currency_Code
        UNIQUE (Currency_Code),

    CONSTRAINT UQ_Currency_Name
        UNIQUE (Currency_Name),

    CONSTRAINT UQ_Currency_ISO_Code
        UNIQUE (ISO_Numeric_Code),

    CONSTRAINT CK_Currency_Decimal_Places
        CHECK (Decimal_Places BETWEEN 0 AND 4)
);
GO