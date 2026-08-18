/*
============================================================
File Name  : 004_Create_Transaction_Entry.sql
Module     : Transaction
Table      : banking.Transaction_Entry
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores debit and credit accounting entries
             associated with banking transactions.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('banking.Transaction_Entry', 'U') IS NOT NULL
BEGIN
    DROP TABLE banking.Transaction_Entry;
END;
GO

CREATE TABLE banking.Transaction_Entry
(
    Transaction_Entry_ID BIGINT IDENTITY(1,1) NOT NULL,

    Transaction_ID BIGINT NOT NULL,

    Account_ID BIGINT NOT NULL,

    Entry_Type CHAR(1) NOT NULL,

    Amount DECIMAL(19,4) NOT NULL,

    Entry_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Transaction_Entry_Entry_Date
        DEFAULT (SYSDATETIME()),

    Description NVARCHAR(300) NULL,

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Transaction_Entry_Created_Date
        DEFAULT (SYSDATETIME()),

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Transaction_Entry
        PRIMARY KEY CLUSTERED(Transaction_Entry_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Transaction_Entry_Transaction
        FOREIGN KEY(Transaction_ID)
        REFERENCES banking.Account_Transaction(Transaction_ID),

    CONSTRAINT FK_Transaction_Entry_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Transaction_Entry_Type
        CHECK(Entry_Type IN ('D','C')),

    CONSTRAINT CK_Transaction_Entry_Amount
        CHECK(Amount > 0)
);
GO