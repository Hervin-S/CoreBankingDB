/*
============================================================
File Name  : 017_Insert_Customer_Risk_Profile.sql
Module     : Customer
Table      : customer.Customer_Risk_Profile
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO customer.Customer_Risk_Profile
(
    Customer_ID,
    Risk_Level_ID,
    Risk_Score,
    Assessment_Date,
    Next_Review_Date,
    Risk_Reason,
    Reviewed_By
)
VALUES
(
    1,
    1,
    20.00,
    '2026-01-15',
    '2027-01-15',
    N'Standard individual customer profile',
    N'KYC_TEAM'
),
(
    2,
    2,
    50.00,
    '2026-01-20',
    '2027-01-20',
    N'Moderate transaction and income profile',
    N'KYC_TEAM'
),
(
    3,
    1,
    15.00,
    '2026-02-01',
    '2027-02-01',
    N'Low risk individual profile',
    N'KYC_TEAM'
),
(
    4,
    3,
    80.00,
    '2026-02-10',
    '2026-08-10',
    N'Business customer requiring enhanced monitoring',
    N'RISK_TEAM'
),
(
    5,
    2,
    55.00,
    '2026-02-15',
    '2027-02-15',
    N'Moderate risk classification',
    N'KYC_TEAM'
);
GO