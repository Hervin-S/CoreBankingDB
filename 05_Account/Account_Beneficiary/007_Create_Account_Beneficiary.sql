/*
============================================================
File Name  : 007_Create_Account_Beneficiary.sql
Module     : Account
Table      : account.Account_Beneficiary
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores beneficiaries associated with bank
             accounts.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('account.Account_Beneficiary', 'U') IS NOT NULL
BEGIN
    DROP TABLE account.Account_Beneficiary;
END;
GO

CREATE TABLE account.Account_Beneficiary
(
    Account_Beneficiary_ID BIGINT IDENTITY(1,1) NOT NULL,

    Account_ID BIGINT NOT NULL,

    Beneficiary_First_Name NVARCHAR(100) NOT NULL,

    Beneficiary_Middle_Name NVARCHAR(100) NULL,

    Beneficiary_Last_Name NVARCHAR(100) NOT NULL,

    Relationship_Name NVARCHAR(50) NOT NULL,

    Date_Of_Birth DATE NULL,

    Mobile_Number VARCHAR(15) NULL,

    Email VARCHAR(255) NULL,

    Address_Line1 NVARCHAR(200) NULL,

    Address_Line2 NVARCHAR(200) NULL,

    City_ID INT NULL,

    State_ID INT NULL,

    Country_ID INT NULL,

    Postal_Code VARCHAR(15) NULL,

    Beneficiary_Percentage DECIMAL(5,2) NOT NULL
        CONSTRAINT DF_Account_Beneficiary_Percentage
        DEFAULT (100.00),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Account_Beneficiary_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Account_Beneficiary_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Account_Beneficiary
        PRIMARY KEY CLUSTERED(Account_Beneficiary_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Account_Beneficiary_Account
        FOREIGN KEY(Account_ID)
        REFERENCES account.Account(Account_ID),

    CONSTRAINT FK_Account_Beneficiary_City
        FOREIGN KEY(City_ID)
        REFERENCES reference.City(City_ID),

    CONSTRAINT FK_Account_Beneficiary_State
        FOREIGN KEY(State_ID)
        REFERENCES reference.State(State_ID),

    CONSTRAINT FK_Account_Beneficiary_Country
        FOREIGN KEY(Country_ID)
        REFERENCES reference.Country(Country_ID),

    -----------------------------------------------------
    -- Check Constraint
    -----------------------------------------------------

    CONSTRAINT CK_Account_Beneficiary_Percentage
        CHECK
        (
            Beneficiary_Percentage > 0
            AND Beneficiary_Percentage <= 100
        )
);
GO