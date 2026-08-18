/*
============================================================
File Name  : 025_Create_City.sql
Module     : Reference
Table      : reference.City
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores cities for each state.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.City','U') IS NOT NULL
BEGIN
    DROP TABLE reference.City;
END;
GO

CREATE TABLE reference.City
(
    City_ID INT IDENTITY(1,1) NOT NULL,

    State_ID INT NOT NULL,

    City_Code VARCHAR(10) NOT NULL,

    City_Name NVARCHAR(100) NOT NULL,

    Display_Order TINYINT NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_City_Is_Active DEFAULT(1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_City_Created_Date DEFAULT(SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_City
        PRIMARY KEY CLUSTERED(City_ID),

    CONSTRAINT FK_City_State
        FOREIGN KEY(State_ID)
        REFERENCES reference.State(State_ID),

    CONSTRAINT UQ_City_State_Code
        UNIQUE(State_ID, City_Code),

    CONSTRAINT UQ_City_State_Name
        UNIQUE(State_ID, City_Name)
);
GO