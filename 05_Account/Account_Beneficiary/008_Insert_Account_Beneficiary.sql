/*
============================================================
File Name  : 008_Insert_Account_Beneficiary.sql
Module     : Account
Table      : account.Account_Beneficiary
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO account.Account_Beneficiary
(
    Account_ID,
    Beneficiary_First_Name,
    Beneficiary_Middle_Name,
    Beneficiary_Last_Name,
    Relationship_Name,
    Date_Of_Birth,
    Mobile_Number,
    Email,
    Address_Line1,
    Address_Line2,
    City_ID,
    State_ID,
    Country_ID,
    Postal_Code,
    Beneficiary_Percentage
)
VALUES
(
    1,
    N'Anitha',
    NULL,
    N'Selvakumar',
    N'Spouse',
    '2002-06-15',
    '9876543220',
    'anitha@example.com',
    N'12 Main Street',
    N'Anna Nagar',
    1,
    1,
    1,
    '600040',
    100.00
),
(
    2,
    N'Ramesh',
    NULL,
    N'Selvakumar',
    N'Parent',
    '1968-04-12',
    '9876543221',
    'ramesh@example.com',
    N'25 Gandhi Street',
    N'Tallakulam',
    3,
    1,
    1,
    '625002',
    100.00
),
(
    3,
    N'Karthik',
    NULL,
    N'Krishnan',
    N'Sibling',
    '2000-09-10',
    '9876543222',
    'karthik@example.com',
    N'78 Beach Road',
    N'Sathya Nagar',
    4,
    1,
    1,
    '628001',
    100.00
);
GO