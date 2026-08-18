/*
============================================================
File Name  : 001_Create_Account_Type.sql
Module     : Reference
Table      : reference.Account_Type
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores all account types offered by the bank.
============================================================
*/

USE CoreBankingDB;
GO
IF OBJECT_ID('reference.Account_Type', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Account_Type;
END;
GO
CREATE TABLE reference.Account_Type
(
    Account_Type_ID INT IDENTITY(1,1) NOT NULL,

    Account_Type_Code VARCHAR(10) NOT NULL,

    Account_Type_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Minimum_Balance DECIMAL(18,2) NOT NULL,

    Interest_Rate DECIMAL(5,2) NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Type_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Type_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Account_Type
        PRIMARY KEY CLUSTERED (Account_Type_ID),





        

    CONSTRAINT UQ_Account_Type_Code
        UNIQUE (Account_Type_Code),

    CONSTRAINT UQ_Account_Type_Name
        UNIQUE (Account_Type_Name),

    CONSTRAINT CK_Account_Type_Minimum_Balance
        CHECK (Minimum_Balance >= 0),

    CONSTRAINT CK_Account_Type_Interest_Rate
        CHECK (Interest_Rate >= 0)
);
GO