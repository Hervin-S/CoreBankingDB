USE CoreBankingDB;
GO

SELECT
    Nominee_Relationship_ID,
    Relationship_Code,
    Relationship_Name,
    Is_Active,
    Created_Date
FROM reference.Nominee_Relationship
ORDER BY Nominee_Relationship_ID;
GO