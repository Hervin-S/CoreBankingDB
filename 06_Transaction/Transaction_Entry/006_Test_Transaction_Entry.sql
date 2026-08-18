USE CoreBankingDB;
GO

SELECT
    te.Transaction_Entry_ID,

    t.Transaction_Number,

    a.Account_Number,

    c.First_Name,
    c.Last_Name,

    CASE
        WHEN te.Entry_Type = 'D'
            THEN 'DEBIT'
        WHEN te.Entry_Type = 'C'
            THEN 'CREDIT'
    END AS Entry_Type,

    te.Amount,
    te.Entry_Date,
    te.Description

FROM banking.Transaction_Entry te

INNER JOIN banking.Account_Transaction t
    ON te.Transaction_ID = t.Transaction_ID

INNER JOIN account.Account a
    ON te.Account_ID = a.Account_ID

INNER JOIN customer.Customer c
    ON a.Customer_ID = c.Customer_ID

ORDER BY
    te.Transaction_ID,
    te.Transaction_Entry_ID;
GO