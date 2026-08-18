USE CoreBankingDB;
GO

SELECT
    ah.Account_Holder_ID,

    a.Account_Number,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    ah.Holder_Role,
    ah.Ownership_Percentage,
    ah.Is_Primary_Holder,
    ah.Is_Active,
    ah.Created_Date

FROM account.Account_Holder ah

INNER JOIN account.Account a
    ON ah.Account_ID = a.Account_ID

INNER JOIN customer.Customer c
    ON ah.Customer_ID = c.Customer_ID

ORDER BY
    ah.Account_ID,
    ah.Account_Holder_ID;
GO