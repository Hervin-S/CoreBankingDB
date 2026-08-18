USE CoreBankingDB;
GO

SELECT
    a.Account_ID,
    a.Account_Number,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    at.Account_Type_Name,
    ast.Status_Name,
    cu.Currency_Code,
    cu.Currency_Name,

    a.Opening_Date,
    a.Closing_Date,
    a.Current_Balance,
    a.Minimum_Balance,
    a.Is_Active,
    a.Created_Date

FROM account.Account a

INNER JOIN customer.Customer c
    ON a.Customer_ID = c.Customer_ID

INNER JOIN reference.Account_Type at
    ON a.Account_Type_ID = at.Account_Type_ID

INNER JOIN reference.Account_Status ast
    ON a.Account_Status_ID = ast.Account_Status_ID

INNER JOIN reference.Currency cu
    ON a.Currency_ID = cu.Currency_ID

ORDER BY
    a.Customer_ID,
    a.Account_ID;
GO