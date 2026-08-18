/*
============================================================
File Name  : 013_Create_Account_Interest_Rate.sql
Module     : Account
Table      : account.Account_Interest_Rate
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores account-specific interest rates and
             their effective periods.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('account.Account_Interest_Rate', 'U') IS NOT NULL
BEGIN
    DROP TABLE account.Account_Interest_Rate;
END;
GO

CREATE TABLE account.Account_Interest_Rate
(
    Account_Interest_Rate_ID BIGINT IDENTITY(1,1) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Interest_Rate DECIMAL(7,4) NOT NULL,

    Effective_From DATE NOT NULL,

    Effective_To DATE NULL,

    Rate_Reason NVARCHAR(300) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Interest_Rate_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Interest_Rate_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Account_Interest_Rate
        PRIMARY KEY CLUSTERED(Account_Interest_Rate_ID),

    -----------------------------------------------------
    -- Foreign Key
    -----------------------------------------------------

    CONSTRAINT FK_Account_Interest_Rate_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Account_Interest_Rate_Value
        CHECK
        (
            Interest_Rate >= 0
            AND Interest_Rate <= 100
        ),

    CONSTRAINT CK_Account_Interest_Rate_Dates
        CHECK
        (
            Effective_To IS NULL
            OR Effective_To >= Effective_From
        )
);
GO