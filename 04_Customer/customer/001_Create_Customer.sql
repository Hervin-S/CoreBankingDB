/*
============================================================
File Name  : 001_Create_Customer.sql
Module     : Customer
Table      : customer.Customer
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores core customer information.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer','U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer;
END;
GO

CREATE TABLE customer.Customer
(
    Customer_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_Number VARCHAR(20) NOT NULL,

    First_Name NVARCHAR(100) NOT NULL,

    Middle_Name NVARCHAR(100) NULL,

    Last_Name NVARCHAR(100) NOT NULL,

    Date_Of_Birth DATE NOT NULL,

    Gender_ID INT NOT NULL,

    Customer_Type_ID INT NOT NULL,

    KYC_Status_ID INT NOT NULL,

    PAN_Number CHAR(10) NOT NULL,

    Aadhaar_Number CHAR(12) NOT NULL,

    Email VARCHAR(255) NOT NULL,

    Primary_Mobile VARCHAR(15) NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer
        PRIMARY KEY CLUSTERED(Customer_ID),

    -----------------------------------------------------
    -- Unique Constraints
    -----------------------------------------------------

    CONSTRAINT UQ_Customer_Number
        UNIQUE(Customer_Number),

    CONSTRAINT UQ_Customer_PAN
        UNIQUE(PAN_Number),

    CONSTRAINT UQ_Customer_Aadhaar
        UNIQUE(Aadhaar_Number),

    CONSTRAINT UQ_Customer_Email
        UNIQUE(Email),

    CONSTRAINT UQ_Customer_Mobile
        UNIQUE(Primary_Mobile),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_Gender
        FOREIGN KEY(Gender_ID)
        REFERENCES reference.Gender(Gender_ID),

    CONSTRAINT FK_Customer_Customer_Type
        FOREIGN KEY(Customer_Type_ID)
        REFERENCES reference.Customer_Type(Customer_Type_ID),

    CONSTRAINT FK_Customer_KYC_Status
        FOREIGN KEY(KYC_Status_ID)
        REFERENCES reference.KYC_Status(KYC_Status_ID),

    -----------------------------------------------------
    -- Check Constraint
    -----------------------------------------------------

    CONSTRAINT CK_Customer_DOB
        CHECK(Date_Of_Birth <= CAST(GETDATE() AS DATE))
);
GO 