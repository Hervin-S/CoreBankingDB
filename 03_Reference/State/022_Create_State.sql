/*
============================================================
File Name  : 022_Create_State.sql
Module     : Reference
Table      : reference.State
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores states/provinces for each country.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.State','U') IS NOT NULL
BEGIN
    DROP TABLE reference.State;
END;
GO

CREATE TABLE reference.State
(
    State_ID INT IDENTITY(1,1) NOT NULL,

    Country_ID INT NOT NULL,

    State_Code VARCHAR(10) NOT NULL,

    State_Name NVARCHAR(100) NOT NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_State_Is_Active DEFAULT(1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_State_Created_Date DEFAULT(SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_State
        PRIMARY KEY CLUSTERED(State_ID),

    CONSTRAINT FK_State_Country
        FOREIGN KEY(Country_ID)
        REFERENCES reference.Country(Country_ID),

    CONSTRAINT UQ_State_Country_Code
        UNIQUE(Country_ID, State_Code),

    CONSTRAINT UQ_State_Country_Name
        UNIQUE(Country_ID, State_Name)
);
GO