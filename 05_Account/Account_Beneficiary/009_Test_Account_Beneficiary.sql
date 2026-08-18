USE CoreBankingDB;
GO

SELECT
    ab.Account_Beneficiary_ID,

    a.Account_Number,

    ab.Beneficiary_First_Name,
    ab.Beneficiary_Middle_Name,
    ab.Beneficiary_Last_Name,

    ab.Relationship_Name,

    ab.Date_Of_Birth,
    ab.Mobile_Number,
    ab.Email,

    ci.City_Name,
    s.State_Name,
    co.Country_Name,

    ab.Postal_Code,
    ab.Beneficiary_Percentage,
    ab.Is_Active,
    ab.Created_Date

FROM account.Account_Beneficiary ab

INNER JOIN account.Account a
    ON ab.Account_ID = a.Account_ID

LEFT JOIN reference.City ci
    ON ab.City_ID = ci.City_ID

LEFT JOIN reference.State s
    ON ab.State_ID = s.State_ID

LEFT JOIN reference.Country co
    ON ab.Country_ID = co.Country_ID

ORDER BY
    ab.Account_ID,
    ab.Account_Beneficiary_ID;
GO