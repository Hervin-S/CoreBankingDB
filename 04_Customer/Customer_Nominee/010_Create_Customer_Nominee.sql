/*
============================================================
File Name  : 010_Create_Customer_Nominee.sql
Module     : Customer
Table      : customer.Customer_Nominee
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores nominee information associated with
             customers.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer_Nominee', 'U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer_Nominee;
END;
GO

CREATE TABLE customer.Customer_Nominee
(
    Customer_Nominee_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Nominee_Relationship_ID INT NOT NULL,

    Nominee_First_Name NVARCHAR(100) NOT NULL,

    Nominee_Middle_Name NVARCHAR(100) NULL,

    Nominee_Last_Name NVARCHAR(100) NOT NULL,

    Date_Of_Birth DATE NULL,

    Mobile_Number VARCHAR(15) NULL,

    Email VARCHAR(255) NULL,

    Address_Line1 NVARCHAR(200) NULL,

    Address_Line2 NVARCHAR(200) NULL,

    City_ID INT NULL,

    State_ID INT NULL,

    Country_ID INT NULL,

    Postal_Code VARCHAR(15) NULL,

    Nomination_Percentage DECIMAL(5,2) NOT NULL
        CONSTRAINT DF_Customer_Nominee_Percentage
        DEFAULT (100.00),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Nominee_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Nominee_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer_Nominee
        PRIMARY KEY CLUSTERED(Customer_Nominee_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_Nominee_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Customer_Nominee_Relationship
        FOREIGN KEY(Nominee_Relationship_ID)
        REFERENCES reference.Nominee_Relationship
        (Nominee_Relationship_ID),

    CONSTRAINT FK_Customer_Nominee_City
        FOREIGN KEY(City_ID)
        REFERENCES reference.City(City_ID),

    CONSTRAINT FK_Customer_Nominee_State
        FOREIGN KEY(State_ID)
        REFERENCES reference.State(State_ID),

    CONSTRAINT FK_Customer_Nominee_Country
        FOREIGN KEY(Country_ID)
        REFERENCES reference.Country(Country_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Customer_Nominee_DOB
        CHECK
        (
            Date_Of_Birth IS NULL
            OR Date_Of_Birth <= CAST(GETDATE() AS DATE)
        ),

    CONSTRAINT CK_Customer_Nominee_Percentage
        CHECK
        (
            Nomination_Percentage > 0
            AND Nomination_Percentage <= 100
        )
);
GO