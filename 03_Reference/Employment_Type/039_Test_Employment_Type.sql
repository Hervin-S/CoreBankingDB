USE CoreBankingDB;
GO

SELECT
    Employment_Type_ID,
    Employment_Type_Code,
    Employment_Type_Name,
    Description,
    Is_Active,
    Created_Date
FROM reference.Employment_Type
ORDER BY Employment_Type_ID;
GO