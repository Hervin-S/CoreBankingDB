/*
============================================================
File Name  : 014_Insert_Customer_Employment.sql
Module     : Customer
Table      : customer.Customer_Employment
Author     : Hervin
Description: Inserts sample customer employment records.
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO customer.Customer_Employment
(
    Customer_ID,
    Employment_Type_ID,
    Employer_Name,
    Job_Title,
    Industry,
    Work_City_ID,
    Annual_Income,
    Employment_Start_Date,
    Employment_End_Date,
    Is_Current
)
VALUES

-- Customer 1 - Hervin
(
    1,
    1,
    N'Tech Solutions Private Limited',
    N'Data Engineer',
    N'Information Technology',
    1,
    750000.00,
    '2024-06-01',
    NULL,
    1
),

-- Customer 2 - Rahul
(
    2,
    1,
    N'Global Finance Limited',
    N'Financial Analyst',
    N'Banking and Finance',
    2,
    900000.00,
    '2022-04-15',
    NULL,
    1
),

-- Customer 3 - Priya
(
    3,
    4,
    N'Krishnan Consulting',
    N'Business Consultant',
    N'Consulting',
    3,
    1100000.00,
    '2021-08-01',
    NULL,
    1
),

-- Customer 4 - Arun
(
    4,
    3,
    N'Arun Enterprises',
    N'Business Owner',
    N'Retail',
    4,
    1500000.00,
    '2019-01-10',
    NULL,
    1
),

-- Customer 5 - Sneha
(
    5,
    1,
    N'ABC Technologies',
    N'Software Engineer',
    N'Information Technology',
    7,
    850000.00,
    '2023-07-01',
    NULL,
    1
);

GO