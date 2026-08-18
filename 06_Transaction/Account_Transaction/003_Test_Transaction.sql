USE CoreBankingDB;
GO

SELECT
    t.Transaction_ID,
    t.Transaction_Number,

    a.Account_Number,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    tt.Transaction_Type_Name,
    ts.Transaction_Status_Name,
    tc.Transaction_Channel_Name,

    cu.Currency_Code,

    t.Transaction_Date,
    t.Amount,
    t.Description,
    t.Reference_Number,
    t.External_Reference_Number,
    t.Created_Date

FROM banking.Account_Transaction t

INNER JOIN account.Account a
    ON t.Account_ID = a.Account_ID

INNER JOIN customer.Customer c
    ON a.Customer_ID = c.Customer_ID

INNER JOIN reference.Transaction_Type tt
    ON t.Transaction_Type_ID = tt.Transaction_Type_ID

INNER JOIN reference.Transaction_Status ts
    ON t.Transaction_Status_ID = ts.Transaction_Status_ID

INNER JOIN reference.Transaction_Channel tc
    ON t.Transaction_Channel_ID = tc.Transaction_Channel_ID

INNER JOIN reference.Currency cu
    ON t.Currency_ID = cu.Currency_ID

ORDER BY
    t.Transaction_Date,
    t.Transaction_ID;
GO