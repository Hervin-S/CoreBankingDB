/*
============================================================
File Name  : 020_Insert_Customer_KYC_History.sql
Module     : Customer
Table      : customer.Customer_KYC_History
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO customer.Customer_KYC_History
(
    Customer_ID,
    KYC_Status_ID,
    KYC_Review_Date,
    KYC_Expiry_Date,
    KYC_Remarks,
    Verified_By
)
VALUES
(
    1,
    1,
    '2025-01-10',
    NULL,
    N'KYC verification initiated',
    N'KYC_TEAM'
),
(
    1,
    2,
    '2025-01-15',
    '2027-01-15',
    N'KYC documents verified successfully',
    N'KYC_TEAM'
),
(
    2,
    1,
    '2025-02-01',
    NULL,
    N'KYC verification initiated',
    N'KYC_TEAM'
),
(
    2,
    2,
    '2025-02-05',
    '2027-02-05',
    N'KYC verification completed',
    N'KYC_TEAM'
),
(
    3,
    2,
    '2025-03-10',
    '2027-03-10',
    N'KYC verified',
    N'KYC_TEAM'
),
(
    4,
    1,
    '2025-04-01',
    NULL,
    N'KYC verification initiated',
    N'KYC_TEAM'
),
(
    4,
    3,
    '2025-04-15',
    NULL,
    N'KYC verification rejected due to document mismatch',
    N'KYC_TEAM'
),
(
    5,
    2,
    '2025-05-20',
    '2027-05-20',
    N'KYC verified successfully',
    N'KYC_TEAM'
);
GO