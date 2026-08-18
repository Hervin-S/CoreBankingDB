/*
============================================================
File Name  : 004_Create_Account_Holder.sql
Module     : Account
Table      : account.Account_Holder
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Maps customers to bank accounts and identifies
             the holder role.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('account.Account_Holder', 'U') IS NOT NULL
BEGIN
    DROP TABLE account.Account_Holder;
END;
GO

CREATE TABLE account.Account_Holder
(
    Account_Holder_ID BIGINT IDENTITY(1,1) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Holder_Role VARCHAR(20) NOT NULL,

    Ownership_Percentage DECIMAL(5,2) NOT NULL
        CONSTRAINT DF_Account_Holder_Ownership_Percentage
        DEFAULT (100.00),

    Is_Primary_Holder BIT NOT NULL
        CONSTRAINT DF_Account_Holder_Is_Primary
        DEFAULT (0),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Holder_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Holder_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Account_Holder
        PRIMARY KEY CLUSTERED(Account_Holder_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Account_Holder_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    CONSTRAINT FK_Account_Holder_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    -----------------------------------------------------
    -- Unique Constraint
    -----------------------------------------------------

    CONSTRAINT UQ_Account_Holder
        UNIQUE(Account_ID, Customer_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Account_Holder_Ownership
        CHECK
        (
            Ownership_Percentage > 0
            AND Ownership_Percentage <= 100
        ),

    CONSTRAINT CK_Account_Holder_Role
        CHECK
        (
            Holder_Role IN
            (
                'PRIMARY',
                'JOINT',
                'AUTHORIZED'
            )
        )
);
GO