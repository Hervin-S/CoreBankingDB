/*
============================================================
File Name  : 004_Create_Ledger_Entry.sql
Module     : Ledger
Table      : banking.Ledger_Entry
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores individual debit and credit entries
             posted to account ledgers.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('banking.Ledger_Entry', 'U') IS NOT NULL
BEGIN
    DROP TABLE banking.Ledger_Entry;
END;
GO

CREATE TABLE banking.Ledger_Entry
(
    Ledger_Entry_ID BIGINT IDENTITY(1,1) NOT NULL,

    Ledger_ID BIGINT NOT NULL,

    Transaction_ID BIGINT NOT NULL,

    Transaction_Entry_ID BIGINT NULL,

    Entry_Type CHAR(1) NOT NULL,

    Amount DECIMAL(19,4) NOT NULL,

    Balance_After_Entry DECIMAL(19,4) NOT NULL,

    Entry_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Ledger_Entry_Entry_Date
        DEFAULT (SYSDATETIME()),

    Description NVARCHAR(500) NULL,

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Ledger_Entry_Created_Date
        DEFAULT (SYSDATETIME()),

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Ledger_Entry
        PRIMARY KEY CLUSTERED(Ledger_Entry_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Ledger_Entry_Ledger
        FOREIGN KEY(Ledger_ID)
        REFERENCES banking.Ledger(Ledger_ID),

    CONSTRAINT FK_Ledger_Entry_Transaction
        FOREIGN KEY(Transaction_ID)
        REFERENCES banking.Account_Transaction(Transaction_ID),

    CONSTRAINT FK_Ledger_Entry_Transaction_Entry
        FOREIGN KEY(Transaction_Entry_ID)
        REFERENCES banking.Transaction_Entry(Transaction_Entry_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Ledger_Entry_Type
        CHECK(Entry_Type IN ('D','C')),

    CONSTRAINT CK_Ledger_Entry_Amount
        CHECK(Amount > 0),

    CONSTRAINT CK_Ledger_Entry_Balance
        CHECK(Balance_After_Entry >= 0)
);
GO