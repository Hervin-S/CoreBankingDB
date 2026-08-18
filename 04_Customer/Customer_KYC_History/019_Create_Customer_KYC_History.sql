/*
============================================================
File Name  : 019_Create_Customer_KYC_History.sql
Module     : Customer
Table      : customer.Customer_KYC_History
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores historical KYC status changes for
             customers.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer_KYC_History', 'U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer_KYC_History;
END;
GO

CREATE TABLE customer.Customer_KYC_History
(
    Customer_KYC_History_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    KYC_Status_ID INT NOT NULL,

    KYC_Review_Date DATE NOT NULL,

    KYC_Expiry_Date DATE NULL,

    KYC_Remarks NVARCHAR(500) NULL,

    Verified_By NVARCHAR(100) NULL,

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_KYC_History_Created_Date
        DEFAULT (SYSDATETIME()),

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer_KYC_History
        PRIMARY KEY CLUSTERED(Customer_KYC_History_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_KYC_History_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Customer_KYC_History_Status
        FOREIGN KEY(KYC_Status_ID)
        REFERENCES reference.KYC_Status(KYC_Status_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Customer_KYC_History_Expiry
        CHECK
        (
            KYC_Expiry_Date IS NULL
            OR KYC_Expiry_Date >= KYC_Review_Date
        )
);
GO