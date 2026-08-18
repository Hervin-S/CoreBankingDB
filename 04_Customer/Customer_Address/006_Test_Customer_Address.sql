USE CoreBankingDB;
GO

SELECT
    ca.Customer_Address_ID,
    c.Customer_Number,
    c.First_Name,
    c.Last_Name,
    at.Address_Type_Name,
    ca.Address_Line1,
    ca.Address_Line2,
    ca.Landmark,
    ci.City_Name,
    s.State_Name,
    co.Country_Name,
    ca.Postal_Code,
    ca.Is_Primary,
    ca.Is_Active
FROM customer.Customer_Address ca

INNER JOIN customer.Customer c
    ON ca.Customer_ID = c.Customer_ID

INNER JOIN reference.Address_Type at
    ON ca.Address_Type_ID = at.Address_Type_ID

INNER JOIN reference.City ci
    ON ca.City_ID = ci.City_ID

INNER JOIN reference.State s
    ON ca.State_ID = s.State_ID

INNER JOIN reference.Country co
    ON ca.Country_ID = co.Country_ID

ORDER BY
    ca.Customer_ID,
    ca.Customer_Address_ID;
GO