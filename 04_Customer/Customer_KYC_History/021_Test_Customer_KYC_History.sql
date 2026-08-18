USE CoreBankingDB;
GO

SELECT
    kh.Customer_KYC_History_ID,

    c.Customer_Number,
    c.First_Name,
    c.Last_Name,

    ks.KYC_Status_Name,

    kh.KYC_Review_Date,
    kh.KYC_Expiry_Date,
    kh.KYC_Remarks,
    kh.Verified_By,
    kh.Created_Date

FROM customer.Customer_KYC_History kh

INNER JOIN customer.Customer c
    ON kh.Customer_ID = c.Customer_ID

INNER JOIN reference.KYC_Status ks
    ON kh.KYC_Status_ID = ks.KYC_Status_ID

ORDER BY
    kh.Customer_ID,
    kh.KYC_Review_Date;
GO