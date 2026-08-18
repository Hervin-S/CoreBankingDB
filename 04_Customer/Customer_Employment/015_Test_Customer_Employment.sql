USE CoreBankingDB;
GO

SELECT
    ce.Customer_Employment_ID,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    et.Employment_Type_Name,

    ce.Employer_Name,
    ce.Job_Title,
    ce.Industry,

    ci.City_Name,

    ce.Annual_Income,
    ce.Employment_Start_Date,
    ce.Employment_End_Date,
    ce.Is_Current,
    ce.Is_Active,
    ce.Created_Date

FROM customer.Customer_Employment ce

INNER JOIN customer.Customer c
    ON ce.Customer_ID = c.Customer_ID

INNER JOIN reference.Employment_Type et
    ON ce.Employment_Type_ID = et.Employment_Type_ID

LEFT JOIN reference.City ci
    ON ce.Work_City_ID = ci.City_ID

ORDER BY
    ce.Customer_ID,
    ce.Customer_Employment_ID;
GO