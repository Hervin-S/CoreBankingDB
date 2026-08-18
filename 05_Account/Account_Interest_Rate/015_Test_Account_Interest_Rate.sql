USE CoreBankingDB;
GO

SELECT
    air.Account_Interest_Rate_ID,

    a.Account_Number,

    at.Account_Type_Name,

    air.Interest_Rate,
    air.Effective_From,
    air.Effective_To,

    air.Rate_Reason,
    air.Is_Active,
    air.Created_Date

FROM account.Account_Interest_Rate air

INNER JOIN account.Account a
    ON air.Account_ID = a.Account_ID

INNER JOIN reference.Account_Type at
    ON a.Account_Type_ID = at.Account_Type_ID

ORDER BY
    air.Account_ID,
    air.Effective_From;
GO