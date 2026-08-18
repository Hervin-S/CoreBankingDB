/*
============================================================
File Name  : 007_Create_Customer_Document.sql
Module     : Customer
Table      : customer.Customer_Document
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores documents submitted by customers.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer_Document', 'U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer_Document;
END;
GO

CREATE TABLE customer.Customer_Document
(
    Customer_Document_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Document_Type_ID INT NOT NULL,

    Document_Number VARCHAR(50) NOT NULL,

    Document_Name NVARCHAR(200) NULL,

    Issue_Date DATE NULL,

    Expiry_Date DATE NULL,

    Issuing_Authority NVARCHAR(200) NULL,

    Is_Verified BIT NOT NULL
        CONSTRAINT DF_Customer_Document_Is_Verified
        DEFAULT (0),

    Verified_Date DATETIME2 NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Document_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Document_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer_Document
        PRIMARY KEY CLUSTERED(Customer_Document_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_Document_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Customer_Document_Type
        FOREIGN KEY(Document_Type_ID)
        REFERENCES reference.Document_Type(Document_Type_ID),

    -----------------------------------------------------
    -- Unique Constraint
    -----------------------------------------------------

    CONSTRAINT UQ_Customer_Document_Number
        UNIQUE(Document_Type_ID, Document_Number),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Customer_Document_Date
        CHECK
        (
            Expiry_Date IS NULL
            OR Issue_Date IS NULL
            OR Expiry_Date >= Issue_Date
        )
);
GO