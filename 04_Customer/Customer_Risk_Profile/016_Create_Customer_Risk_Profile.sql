/*
============================================================
File Name  : 016_Create_Customer_Risk_Profile.sql
Module     : Customer
Table      : customer.Customer_Risk_Profile
Author     : Hervin
Project    : Enterprise Core Banking Database
Description: Stores customer risk classification and
             assessment information.
============================================================
*/

USE CoreBankingDB;
GO

IF OBJECT_ID('customer.Customer_Risk_Profile', 'U') IS NOT NULL
BEGIN
    DROP TABLE customer.Customer_Risk_Profile;
END;
GO

CREATE TABLE customer.Customer_Risk_Profile
(
    Customer_Risk_Profile_ID BIGINT IDENTITY(1,1) NOT NULL,

    Customer_ID BIGINT NOT NULL,

    Risk_Level_ID INT NOT NULL,

    Risk_Score DECIMAL(5,2) NULL,

    Assessment_Date DATE NOT NULL
        CONSTRAINT DF_Customer_Risk_Profile_Assessment_Date
        DEFAULT (CAST(GETDATE() AS DATE)),

    Next_Review_Date DATE NULL,

    Risk_Reason NVARCHAR(500) NULL,

    Reviewed_By NVARCHAR(100) NULL,

    Is_Active BIT NOT NULL
        CONSTRAINT DF_Customer_Risk_Profile_Is_Active
        DEFAULT (1),

    Created_Date DATETIME2 NOT NULL
        CONSTRAINT DF_Customer_Risk_Profile_Created_Date
        DEFAULT (SYSDATETIME()),

    Updated_Date DATETIME2 NULL,

    -----------------------------------------------------
    -- Primary Key
    -----------------------------------------------------

    CONSTRAINT PK_Customer_Risk_Profile
        PRIMARY KEY CLUSTERED(Customer_Risk_Profile_ID),

    -----------------------------------------------------
    -- Foreign Keys
    -----------------------------------------------------

    CONSTRAINT FK_Customer_Risk_Profile_Customer
        FOREIGN KEY(Customer_ID)
        REFERENCES customer.Customer(Customer_ID),

    CONSTRAINT FK_Customer_Risk_Profile_Risk_Level
        FOREIGN KEY(Risk_Level_ID)
        REFERENCES reference.Risk_Level(Risk_Level_ID),

    -----------------------------------------------------
    -- Check Constraints
    -----------------------------------------------------

    CONSTRAINT CK_Customer_Risk_Profile_Score
        CHECK
        (
            Risk_Score IS NULL
            OR
            (
                Risk_Score >= 0
                AND Risk_Score <= 100
            )
        ),

    CONSTRAINT CK_Customer_Risk_Profile_Review_Date
        CHECK
        (
            Next_Review_Date IS NULL
            OR Next_Review_Date >= Assessment_Date
        )
);
GO