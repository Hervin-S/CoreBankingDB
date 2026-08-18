/*
============================================================
File Name  : 003_fn_Get_Customer_Accounts.sql
Module     : Functions
Function   : fn_Get_Customer_Accounts
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Returns all accounts belonging to a customer.
============================================================
*/

USE CoreBankingDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_Get_Customer_Accounts
(
    @Customer_ID BIGINT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        a.Account_ID,
        a.Account_Number,
        a.Customer_ID,

        at.Account_Type_Code,
        at.Account_Type_Name,

        ast.Status_Code,
        ast.Status_Name,

        c.Currency_Code,
        c.Currency_Name,

        a.Opening_Date,
        a.Closing_Date,
        a.Current_Balance,
        a.Minimum_Balance,
        a.Is_Active,
        a.Created_Date,
        a.Updated_Date

    FROM account.Account AS a

    INNER JOIN reference.Account_Type AS at
        ON a.Account_Type_ID = at.Account_Type_ID

    INNER JOIN reference.Account_Status AS ast
        ON a.Account_Status_ID = ast.Account_Status_ID

    INNER JOIN reference.Currency AS c
        ON a.Currency_ID = c.Currency_ID

    WHERE a.Customer_ID = @Customer_ID
);
GO