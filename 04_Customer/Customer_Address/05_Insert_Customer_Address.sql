/*
============================================================
File Name  : 005_Insert_Customer_Address.sql
Module     : Customer
Table      : customer.Customer_Address
Author     : Hervin
Description: Inserts sample customer address records.
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO customer.Customer_Address
(
    Customer_ID,
    Address_Type_ID,
    Address_Line1,
    Address_Line2,
    Landmark,
    City_ID,
    State_ID,
    Country_ID,
    Postal_Code,
    Is_Primary
)
VALUES

-- Customer 1 - Permanent - Chennai
(
    1,
    1,
    N'12 Main Street',
    N'Anna Nagar',
    N'Near Central Park',
    1,
    1,
    1,
    '600040',
    1
),

-- Customer 1 - Communication - Coimbatore
(
    1,
    2,
    N'45 Lake View Road',
    N'RS Puram',
    N'Near City Mall',
    2,
    1,
    1,
    '641002',
    0
),

-- Customer 2 - Permanent - Madurai
(
    2,
    1,
    N'25 Gandhi Street',
    N'Tallakulam',
    N'Near Bus Stand',
    3,
    1,
    1,
    '625002',
    1
),

-- Customer 3 - Permanent - Thoothukudi
(
    3,
    1,
    N'78 Beach Road',
    N'Sathya Nagar',
    N'Near Port',
    4,
    1,
    1,
    '628001',
    1
),

-- Customer 4 - Permanent - Kochi
(
    4,
    1,
    N'10 Marine Drive',
    N'Ernakulam',
    N'Near Metro Station',
    5,
    2,
    1,
    '682011',
    1
),

-- Customer 5 - Permanent - Bengaluru
(
    5,
    1,
    N'55 MG Road',
    N'Indiranagar',
    N'Near Metro Station',
    7,
    3,
    1,
    '560038',
    1
);

GO