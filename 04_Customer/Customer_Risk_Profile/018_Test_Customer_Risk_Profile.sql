USE CoreBankingDB;
GO

SELECT
    cr.Customer_Risk_Profile_ID,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    rl.Risk_Level_Name,

    cr.Risk_Score,
    cr.Assessment_Date,
    cr.Next_Review_Date,
    cr.Risk_Reason,
    cr.Reviewed_By,
    cr.Is_Active,
    cr.Created_Date

FROM customer.Customer_Risk_Profile cr

INNER JOIN customer.Customer c
    ON cr.Customer_ID = c.Customer_ID

INNER JOIN reference.Risk_Level rl
    ON cr.Risk_Level_ID = rl.Risk_Level_ID

ORDER BY
    cr.Customer_ID,
    cr.Customer_Risk_Profile_ID;
GO