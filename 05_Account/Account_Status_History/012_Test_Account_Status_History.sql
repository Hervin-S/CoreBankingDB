USE CoreBankingDB;
GO

SELECT
    ash.Account_Status_History_ID,

    a.Account_Number,

    ast.Status_Code,
    ast.Status_Name,

    ash.Status_Start_Date,
    ash.Status_End_Date,

    ash.Status_Reason,
    ash.Changed_By,
    ash.Created_Date

FROM account.Account_Status_History ash

INNER JOIN account.Account a
    ON ash.Account_ID = a.Account_ID

INNER JOIN reference.Account_Status ast
    ON ash.Account_Status_ID = ast.Account_Status_ID

ORDER BY
    ash.Account_ID,
    ash.Status_Start_Date;
GO