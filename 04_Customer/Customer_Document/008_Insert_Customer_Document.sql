/*
============================================================
File Name  : 008_Insert_Customer_Document.sql
Module     : Customer
Table      : customer.Customer_Document
Description: Inserts sample customer documents.
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO customer.Customer_Document
(
    Customer_ID,
    Document_Type_ID,
    Document_Number,
    Document_Name,
    Issue_Date,
    Expiry_Date,
    Issuing_Authority,
    Is_Verified
)
VALUES

-- Customer 1 - PAN
(
    1,
    1,
    'ABCDE1234F',
    N'PAN Card',
    NULL,
    NULL,
    N'Income Tax Department',
    1
),

-- Customer 1 - Aadhaar
(
    1,
    2,
    '123456789012',
    N'Aadhaar Card',
    NULL,
    NULL,
    N'UIDAI',
    1
),

-- Customer 2 - PAN
(
    2,
    1,
    'BCDEF2345G',
    N'PAN Card',
    NULL,
    NULL,
    N'Income Tax Department',
    1
),

-- Customer 3 - PAN
(
    3,
    1,
    'CDEFG3456H',
    N'PAN Card',
    NULL,
    NULL,
    N'Income Tax Department',
    1
),

-- Customer 4 - PAN
(
    4,
    1,
    'DEFGH4567J',
    N'PAN Card',
    NULL,
    NULL,
    N'Income Tax Department',
    0
),

-- Customer 5 - PAN
(
    5,
    1,
    'EFGHI5678K',
    N'PAN Card',
    NULL,
    NULL,
    N'Income Tax Department',
    1
);
GO