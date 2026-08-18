/*
============================================================
File Name  : 001_Create_Account.sql
Module     : Account
Table      : account.Account
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores customer bank account information.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('account.Account', 'U') IS NOT NULL
BEGIN
    DROP TABLE account.Account;
END;
GO

CREATE TABLE account.Account
(
    Account_ID BIGINT IDENTITY(1,1) NOT NULL,

    Account_Number VARCHAR(20) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Account_Type_ID INT NOT NULL,

    Account_Status_ID INT NOT NULL,

    Currency_ID INT NOT NULL,

    Opening_Date DATE NOT NULL
        CONSTRAINT DF_Account_Opening_Date
        DEFAULT (CAST(GETDATE() AS DATE)),

    Closing_Date DATE NULL,

    Current_Balance DECIMAL(19,4) NOT NULL
        CONSTRAINT DF_Account_Current_Balance
        DEFAULT (0.0000),

    Minimum_Balance DECIMAL(19,4) NOT NULL
        CONSTRAINT DF_Account_Minimum_Balance
        DEFAULT (0.0000),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Account
        PRIMARY KEY CLUSTERED(Account_ID),

    -----------------------------------------------------
    -- Unique Constraint
    -----------------------------------------------------

    CONSTRAINT UQ_Account_Number
        UNIQUE(Account_Number),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Account_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Account_Type
        FOREIGN KEY(Account_Type_ID)
        REFERENCES reference.Account_Type(Account_Type_ID),

    CONSTRAINT FK_Account_Status
        FOREIGN KEY(Account_Status_ID)
        REFERENCES reference.Account_Status(Account_Status_ID),

    CONSTRAINT FK_Account_Currency
        FOREIGN KEY(Currency_ID)
        REFERENCES reference.Currency(Currency_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Account_Balance
        CHECK(Current_Balance >= 0),

    CONSTRAINT CK_Account_Minimum_Balance
        CHECK(Minimum_Balance >= 0),

    CONSTRAINT CK_Account_Closing_Date
        CHECK
        (
            Closing_Date IS NULL
            OR Closing_Date >= Opening_Date
        )
);
GO