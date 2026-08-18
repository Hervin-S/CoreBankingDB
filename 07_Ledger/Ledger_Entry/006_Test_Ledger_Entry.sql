USE CoreBankingDB;
GO

SELECT
    le.Ledger_Entry_ID,

    l.Ledger_Number,

    a.Account_Number,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    t.Transaction_Number,

    CASE
        WHEN le.Entry_Type = 'D'
            THEN 'DEBIT'
        WHEN le.Entry_Type = 'C'
            THEN 'CREDIT'
    END AS Entry_Type,

    le.Amount,
    le.Balance_After_Entry,
    le.Entry_Date,
    le.Description

FROM banking.Ledger_Entry le

INNER JOIN banking.Ledger l
    ON le.Ledger_ID = l.Ledger_ID

INNER JOIN account.Account a
    ON l.Account_ID = a.Account_ID

INNER JOIN customer.Customer c
    ON a.Customer_ID = c.Customer_ID

INNER JOIN banking.Account_Transaction t
    ON le.Transaction_ID = t.Transaction_ID

ORDER BY
    le.Ledger_ID,
    le.Entry_Date,
    le.Ledger_Entry_ID;
GO