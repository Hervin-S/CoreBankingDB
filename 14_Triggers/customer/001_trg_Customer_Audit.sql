/*
============================================================
File Name  : 001_trg_Customer_Audit.sql
Module     : Triggers / Customer
Trigger    : trg_Customer_Audit
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Automatically records INSERT, UPDATE and DELETE operations
performed on customer.Customer.
============================================================
*/

USE CoreBankingDB;
GO

CREATE OR ALTER TRIGGER customer.trg_Customer_Audit
ON customer.Customer
AFTER INSERT, UPDATE, DELETE
AS
BEGIN

    SET NOCOUNT ON;

    INSERT INTO audit.Customer_Audit
    (
        Customer_ID,
        Action_Type,

        Old_Email,
        New_Email,

        Old_Mobile,
        New_Mobile,

        Old_Is_Active,
        New_Is_Active,

        Changed_By,
        Changed_Date
    )

    SELECT

        COALESCE(d.Customer_ID, i.Customer_ID),

        CASE
            WHEN d.Customer_ID IS NULL THEN 'INSERT'
            WHEN i.Customer_ID IS NULL THEN 'DELETE'
            ELSE 'UPDATE'
        END,

        d.Email,
        i.Email,

        d.Primary_Mobile,
        i.Primary_Mobile,

        d.Is_Active,
        i.Is_Active,

        ORIGINAL_LOGIN(),
        SYSDATETIME()

    FROM inserted AS i

    FULL OUTER JOIN deleted AS d
        ON i.Customer_ID = d.Customer_ID;

END;
GO