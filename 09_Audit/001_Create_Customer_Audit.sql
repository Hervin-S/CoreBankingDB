/*
============================================================
File Name  : 001_Create_Customer_Audit.sql
Module     : Audit
Table      : audit.Customer_Audit
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Stores history of important changes made to customer data.
Sensitive identifiers such as PAN and Aadhaar are not stored.
============================================================
*/

USE CoreBankingDB;
GO

IF SCHEMA_ID('audit') IS NULL
BEGIN
    EXEC('CREATE SCHEMA audit');
END;
GO

IF OBJECT_ID('audit.Customer_Audit', 'U') IS NOT NULL
BEGIN
    DROP TABLE audit.Customer_Audit;
END;
GO

CREATE TABLE audit.Customer_Audit
(
    Customer_Audit_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Action_Type VARCHAR(10) NOT NULL,

    Old_Email VARCHAR(255) NULL,
    New_Email VARCHAR(255) NULL,

    Old_Mobile VARCHAR(15) NULL,
    New_Mobile VARCHAR(15) NULL,

    Old_Is_Active BIT NULL,
    New_Is_Active BIT NULL,

    Changed_By VARCHAR(128) NOT NULL,

    Changed_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Audit_Changed_Date
        DEFAULT (SYSDATETIME()),

    CONSTRAINT PK_Customer_Audit
        PRIMARY KEY CLUSTERED(Customer_Audit_ID),

    CONSTRAINT CK_Customer_Audit_Action
        CHECK(Action_Type IN ('INSERT', 'UPDATE', 'DELETE'))
);
GO