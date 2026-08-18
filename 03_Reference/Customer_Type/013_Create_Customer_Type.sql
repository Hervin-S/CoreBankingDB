/*
============================================================
File Name  : 013_Create_Customer_Type.sql
Module     : Reference
Table      : reference.Customer_Type
Author     : Hervin
Project    : Enterprise Core Banking Database
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Customer_Type','U') IS NOT NULL
BEGIN
    DROP TABLE reference.Customer_Type;
END;
GO

CREATE TABLE reference.Customer_Type
(
    Customer_Type_ID INT IDENTITY(1,1) NOT NULL,

    Customer_Type_Code VARCHAR(10) NOT NULL,

    Customer_Type_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Type_Is_Active DEFAULT(1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Type_Created DEFAULT(SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Customer_Type
        PRIMARY KEY(Customer_Type_ID),

    CONSTRAINT UQ_Customer_Type_Code
        UNIQUE(Customer_Type_Code),

    CONSTRAINT UQ_Customer_Type_Name
        UNIQUE(Customer_Type_Name)
);
GO