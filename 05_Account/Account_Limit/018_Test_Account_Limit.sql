USE CoreBankingDB;
GO

SELECT
    al.Account_Limit_ID,

    a.Account_Number,

    at.Account_Type_Name,

    al.Limit_Type,
    al.Limit_Amount,
    al.Daily_Limit,
    al.Monthly_Limit,

    al.Effective_From,
    al.Effective_To,

    al.Is_Active,
    al.Created_Date

FROM account.Account_Limit al

INNER JOIN account.Account a
    ON al.Account_ID = a.Account_ID

INNER JOIN reference.Account_Type at
    ON a.Account_Type_ID = at.Account_Type_ID

ORDER BY
    al.Account_ID,
    al.Limit_Type;
GO