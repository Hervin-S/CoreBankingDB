/*
============================================================
File Name  : 012_Test_Customer_Nominee.sql
Module     : Customer
Table      : customer.Customer_Nominee
============================================================
*/

USE CoreBankingDB;
GO

SELECT
    cn.Customer_Nominee_ID,

    c.Customer_Number,
    c.First_Name AS Customer_First_Name,
    c.Last_Name AS Customer_Last_Name,

    nr.Relationship_Name,

    cn.Nominee_First_Name,
    cn.Nominee_Middle_Name,
    cn.Nominee_Last_Name,

    cn.Date_Of_Birth,
    cn.Mobile_Number,
    cn.Email,

    ci.City_Name,
    s.State_Name,
    co.Country_Name,

    cn.Postal_Code,
    cn.Nomination_Percentage,
    cn.Is_Active,
    cn.Created_Date

FROM customer.Customer_Nominee cn

INNER JOIN customer.Customer c
    ON cn.Customer_ID = c.Customer_ID

INNER JOIN reference.Nominee_Relationship nr
    ON cn.Nominee_Relationship_ID =
       nr.Nominee_Relationship_ID

LEFT JOIN reference.City ci
    ON cn.City_ID = ci.City_ID

LEFT JOIN reference.State s
    ON cn.State_ID = s.State_ID

LEFT JOIN reference.Country co
    ON cn.Country_ID = co.Country_ID

ORDER BY
    cn.Customer_ID,
    cn.Customer_Nominee_ID;
GO