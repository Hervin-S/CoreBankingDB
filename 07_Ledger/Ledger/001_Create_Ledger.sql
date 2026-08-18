/*
============================================================
File Name  : 001_Create_Ledger.sql
Module     : Ledger
Table      : banking.Ledger
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores the accounting ledger associated with
             bank accounts.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('banking.Ledger', 'U') IS NOT NULL
BEGIN
    DROP TABLE banking.Ledger;
END;
GO

CREATE TABLE banking.Ledger
(
    Ledger_ID BIGINT IDENTITY(1,1) NOT NULL,

    Ledger_Number VARCHAR(30) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Currency_ID INT NOT NULL,

    Opening_Balance DECIMAL(19,4) NOT NULL
        CONSTRAINT DF_Ledger_Opening_Balance
        DEFAULT (0.0000),

    Current_Balance DECIMAL(19,4) NOT NULL
        CONSTRAINT DF_Ledger_Current_Balance
        DEFAULT (0.0000),

    Ledger_Date DATE NOT NULL
        CONSTRAINT DF_Ledger_Ledger_Date
        DEFAULT (CAST(GETDATE() AS DATE)),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Ledger_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Ledger_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Ledger
        PRIMARY KEY CLUSTERED(Ledger_ID),

    -----------------------------------------------------
    -- Unique Constraints
    -----------------------------------------------------

    CONSTRAINT UQ_Ledger_Number
        UNIQUE(Ledger_Number),

    CONSTRAINT UQ_Ledger_Account
        UNIQUE(Account_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Ledger_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    CONSTRAINT FK_Ledger_Currency
        FOREIGN KEY(Currency_ID)
        REFERENCES reference.Currency(Currency_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Ledger_Opening_Balance
        CHECK(Opening_Balance >= 0),

    CONSTRAINT CK_Ledger_Current_Balance
        CHECK(Current_Balance >= 0)
);
GO