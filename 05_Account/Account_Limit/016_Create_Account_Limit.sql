/*
============================================================
File Name  : 016_Create_Account_Limit.sql
Module     : Account
Table      : account.Account_Limit
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores transaction limits configured for
             individual bank accounts.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('account.Account_Limit', 'U') IS NOT NULL
BEGIN
    DROP TABLE account.Account_Limit;
END;
GO

CREATE TABLE account.Account_Limit
(
    Account_Limit_ID BIGINT IDENTITY(1,1) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Limit_Type VARCHAR(30) NOT NULL,

    Limit_Amount DECIMAL(19,4) NOT NULL,

    Daily_Limit DECIMAL(19,4) NULL,

    Monthly_Limit DECIMAL(19,4) NULL,

    Effective_From DATE NOT NULL,

    Effective_To DATE NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Limit_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Limit_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Account_Limit
        PRIMARY KEY CLUSTERED(Account_Limit_ID),

    -----------------------------------------------------
    -- Foreign Key
    -----------------------------------------------------

    CONSTRAINT FK_Account_Limit_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    -----------------------------------------------------
    -- Unique Constraint
    -----------------------------------------------------

    CONSTRAINT UQ_Account_Limit
        UNIQUE(Account_ID, Limit_Type, Effective_From),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Account_Limit_Amount
        CHECK(Limit_Amount >= 0),

    CONSTRAINT CK_Account_Limit_Daily
        CHECK
        (
            Daily_Limit IS NULL
            OR Daily_Limit >= 0
        ),

    CONSTRAINT CK_Account_Limit_Monthly
        CHECK
        (
            Monthly_Limit IS NULL
            OR Monthly_Limit >= 0
        ),

    CONSTRAINT CK_Account_Limit_Dates
        CHECK
        (
            Effective_To IS NULL
            OR Effective_To >= Effective_From
        )
);
GO