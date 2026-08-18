/*
============================================================
File Name  : 034_Create_Nominee_Relationship.sql
Module     : Reference
Table      : reference.Nominee_Relationship
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores valid nominee relationships.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('reference.Nominee_Relationship', 'U') IS NOT NULL
BEGIN
    DROP TABLE reference.Nominee_Relationship;
END;
GO

CREATE TABLE reference.Nominee_Relationship
(
    Nominee_Relationship_ID INT IDENTITY(1,1) NOT NULL,

    Relationship_Code VARCHAR(20) NOT NULL,

    Relationship_Name NVARCHAR(50) NOT NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Nominee_Relationship_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Nominee_Relationship_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    CONSTRAINT PK_Nominee_Relationship
        PRIMARY KEY CLUSTERED(Nominee_Relationship_ID),

    CONSTRAINT UQ_Nominee_Relationship_Code
        UNIQUE(Relationship_Code),

    CONSTRAINT UQ_Nominee_Relationship_Name
        UNIQUE(Relationship_Name)
);
GO