/*
============================================================
File Name  : 009_Test_Customer_Document.sql
Module     : Customer
Table      : customer.Customer_Document
============================================================
*/

USE CoreBankingDB;
GO

SELECT
    cd.Customer_Document_ID,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    dt.Document_Type_Code,
    dt.Document_Type_Name,

    cd.Document_Number,
    cd.Document_Name,
    cd.Issue_Date,
    cd.Expiry_Date,
    cd.Issuing_Authority,
    cd.Is_Verified,
    cd.Verified_Date,
    cd.Is_Active,
    cd.Created_Date

FROM customer.Customer_Document cd

INNER JOIN customer.Customer c
    ON cd.Customer_ID = c.Customer_ID

INNER JOIN reference.Document_Type dt
    ON cd.Document_Type_ID = dt.Document_Type_ID

ORDER BY
    cd.Customer_ID,
    cd.Customer_Document_ID;
GO