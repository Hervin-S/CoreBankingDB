/*
============================================================
File Name  : 004_Create_Customer_Address.sql
Module     : Customer
Table      : customer.Customer_Address
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores addresses associated with customers.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer_Address', 'U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer_Address;
END;
GO

CREATE TABLE customer.Customer_Address
(
    Customer_Address_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Address_Type_ID INT NOT NULL,

    Address_Line1 NVARCHAR(200) NOT NULL,

    Address_Line2 NVARCHAR(200) NULL,

    Landmark NVARCHAR(100) NULL,

    City_ID INT NOT NULL,

    State_ID INT NOT NULL,

    Country_ID INT NOT NULL,

    Postal_Code VARCHAR(15) NOT NULL,

    Is_Primary BIT NOT NULL
        CONSTRAINT DF_Customer_Address_Is_Primary
        DEFAULT (0),

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Address_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Address_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer_Address
        PRIMARY KEY CLUSTERED(Customer_Address_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_Address_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Customer_Address_Type
        FOREIGN KEY(Address_Type_ID)
        REFERENCES reference.Address_Type(Address_Type_ID),

    CONSTRAINT FK_Customer_Address_City
        FOREIGN KEY(City_ID)
        REFERENCES reference.City(City_ID),

    CONSTRAINT FK_Customer_Address_State
        FOREIGN KEY(State_ID)
        REFERENCES reference.State(State_ID),

    CONSTRAINT FK_Customer_Address_Country
        FOREIGN KEY(Country_ID)
        REFERENCES reference.Country(Country_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Customer_Address_Postal_Code
        CHECK (LTRIM(RTRIM(Postal_Code)) <> '')
);
GO