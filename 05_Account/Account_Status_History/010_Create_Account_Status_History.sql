/*
============================================================
File Name  : 010_Create_Account_Status_History.sql
Module     : Account
Table      : account.Account_Status_History
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores historical status changes of bank
             accounts.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('account.Account_Status_History', 'U') IS NOT NULL
BEGIN
    DROP TABLE account.Account_Status_History;
END;
GO

CREATE TABLE account.Account_Status_History
(
    Account_Status_History_ID BIGINT IDENTITY(1,1) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Account_Status_ID INT NOT NULL,

    Status_Start_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Status_History_Start_Date
        DEFAULT (SYSDATETIME()),

    Status_End_Date DATETIME2 NULL,

    Status_Reason NVARCHAR(500) NULL,

    Changed_By NVARCHAR(100) NULL,

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Status_History_Created_Date
        DEFAULT (SYSDATETIME()),

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Account_Status_History
        PRIMARY KEY CLUSTERED(Account_Status_History_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Account_Status_History_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    CONSTRAINT FK_Account_Status_History_Status
        FOREIGN KEY(Account_Status_ID)
        REFERENCES reference.Account_Status(Account_Status_ID),

    -----------------------------------------------------
    -- Check Constraint
    -----------------------------------------------------

    CONSTRAINT CK_Account_Status_History_Dates
        CHECK
        (
            Status_End_Date IS NULL
            OR Status_End_Date >= Status_Start_Date
        )
);
GO