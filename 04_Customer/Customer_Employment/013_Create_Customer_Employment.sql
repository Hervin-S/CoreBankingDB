/*
============================================================
File Name  : 013_Create_Customer_Employment.sql
Module     : Customer
Table      : customer.Customer_Employment
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores customer employment and income details.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer_Employment', 'U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer_Employment;
END;
GO

CREATE TABLE customer.Customer_Employment
(
    Customer_Employment_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Employment_Type_ID INT NOT NULL,

    Employer_Name NVARCHAR(200) NULL,

    Job_Title NVARCHAR(150) NULL,

    Industry NVARCHAR(150) NULL,

    Work_City_ID INT NULL,

    Annual_Income DECIMAL(18,2) NULL,

    Employment_Start_Date DATE NULL,

    Employment_End_Date DATE NULL,

    Is_Current BIT NOT NULL
        CONSTRAINT DF_Customer_Employment_Is_Current
        DEFAULT (1),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Employment_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Employment_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer_Employment
        PRIMARY KEY CLUSTERED(Customer_Employment_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_Employment_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Customer_Employment_Type
        FOREIGN KEY(Employment_Type_ID)
        REFERENCES reference.Employment_Type(Employment_Type_ID),

    CONSTRAINT FK_Customer_Employment_City
        FOREIGN KEY(Work_City_ID)
        REFERENCES reference.City(City_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Customer_Employment_Income
        CHECK
        (
            Annual_Income IS NULL
            OR Annual_Income >= 0
        ),

    CONSTRAINT CK_Customer_Employment_Dates
        CHECK
        (
            Employment_End_Date IS NULL
            OR Employment_Start_Date IS NULL
            OR Employment_End_Date >= Employment_Start_Date
        )
);
GO