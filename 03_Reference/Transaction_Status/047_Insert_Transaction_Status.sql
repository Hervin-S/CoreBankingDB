/*
============================================================
File Name  : 047_Insert_Transaction_Status.sql
Module     : Reference
Table      : reference.Transaction_Status
============================================================
*/

USE CoreBankingDB;
GO

INSERT INTO reference.Transaction_Status
(
    Transaction_Status_Code,
    Transaction_Status_Name,
    Description,
    Is_Final
)
VALUES
(
    'PENDING',
    N'Pending',
    N'Transaction received but processing has not started',
    0
),
(
    'PROCESSING',
    N'Processing',
    N'Transaction is currently being processed',
    0
),
(
    'COMPLETED',
    N'Completed',
    N'Transaction processed successfully',
    1
),
(
    'FAILED',
    N'Failed',
    N'Transaction processing failed',
    1
),
(
    'REVERSED',
    N'Reversed',
    N'Transaction was reversed after processing',
    1
),
(
    'CANCELLED',
    N'Cancelled',
    N'Transaction was cancelled before completion',
    1
);
GO