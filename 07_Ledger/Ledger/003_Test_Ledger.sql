USE CoreBankingDB;
GO

SELECT
    l.Ledger_ID,
    l.Ledger_Number,

    a.Account_Number,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    cu.Currency_Code,

    l.Opening_Balance,
    l.Current_Balance,
    l.Ledger_Date,
    l.Is_Active,
    l.Created_Date

FROM banking.Ledger l

INNER JOIN account.Account a
    ON l.Account_ID = a.Account_ID

INNER JOIN customer.Customer c
    ON a.Customer_ID = c.Customer_ID

INNER JOIN reference.Currency cu
    ON l.Currency_ID = cu.Currency_ID

ORDER BY
    l.Ledger_ID;
GO