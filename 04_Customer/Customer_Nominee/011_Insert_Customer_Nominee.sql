/*
============================================================
File Name  : 011_Insert_Customer_Nominee.sql
Module     : Customer
Table      : customer.Customer_Nominee
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO customer.Customer_Nominee
(
    Customer_ID,
    Nominee_Relationship_ID,
    Nominee_First_Name,
    Nominee_Middle_Name,
    Nominee_Last_Name,
    Date_Of_Birth,
    Mobile_Number,
    Email,
    Address_Line1,
    Address_Line2,
    City_ID,
    State_ID,
    Country_ID,
    Postal_Code,
    Nomination_Percentage
)
VALUES
(
    1,
    1,
    N'Anitha',
    NULL,
    N'Selvakumar',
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
    2,
    N'Ramesh',
    NULL,
    N'Sharma',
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
    3,
    N'Karthik',
    NULL,
    N'Krishnan',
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