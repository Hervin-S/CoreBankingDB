USE CoreBankingDB;
GO

SELECT
    c.Customer_ID,
    c.Customer_Number,
    c.First_Name,
    c.Middle_Name,
    c.Last_Name,
    c.Date_Of_Birth,

    g.Gender_Name,

    ct.Customer_Type_Name,

    ks.KYC_Status_Name,

    c.PAN_Number,
    c.Email,
    c.Primary_Mobile,

    c.Is_Active,
    c.Created_Date

FROM customer.Customer c

INNER JOIN reference.Gender g
    ON c.Gender_ID = g.Gender_ID

INNER JOIN reference.Customer_Type ct
    ON c.Customer_Type_ID = ct.Customer_Type_ID

INNER JOIN reference.KYC_Status ks
    ON c.KYC_Status_ID = ks.KYC_Status_ID

ORDER BY c.Customer_ID;
GO