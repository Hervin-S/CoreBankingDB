/*
============================================================
File Name  : 016_Create_KYC_Status.sql
Module     : Reference
Table      : reference.KYC_Status
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores customer KYC verification status.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.KYC_Status','U') IS NOT NULL
BEGIN
    DROP TABLE reference.KYC_Status;
END;
GO

CREATE TABLE reference.KYC_Status
(
    KYC_Status_ID INT IDENTITY(1,1) NOT NULL,

    KYC_Status_Code VARCHAR(10) NOT NULL,

    KYC_Status_Name NVARCHAR(50) NOT NULL,

    Description NVARCHAR(200) NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_KYC_Status_Is_Active DEFAULT(1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_KYC_Status_Created_Date DEFAULT(SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_KYC_Status
        PRIMARY KEY(KYC_Status_ID),

    CONSTRAINT UQ_KYC_Status_Code
        UNIQUE(KYC_Status_Code),

    CONSTRAINT UQ_KYC_Status_Name
        UNIQUE(KYC_Status_Name)
);
GO