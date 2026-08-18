/*
============================================================
File Name  : 002_fn_Calculate_Transaction_Fee.sql
Module     : Functions
Function   : fn_Calculate_Transaction_Fee
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Calculates a transaction fee based on transaction channel
and transaction amount.

Note:
The fee rules below are simplified rules for this project.
============================================================
*/

USE CoreBankingDB;
GO

CREATE OR ALTER FUNCTION dbo.fn_Calculate_Transaction_Fee
(
    @Channel_Code VARCHAR(30),
    @Amount DECIMAL(19,4)
)
RETURNS DECIMAL(19,4)
AS
BEGIN

    DECLARE @Fee DECIMAL(19,4) = 0.0000;

    ---------------------------------------------------------
    -- Validate Amount
    ---------------------------------------------------------

    IF @Amount <= 0
    BEGIN
        RETURN 0.0000;
    END;


    ---------------------------------------------------------
    -- Calculate Fee
    ---------------------------------------------------------

    IF @Channel_Code = 'UPI'
    BEGIN
        SET @Fee = 0.0000;
    END

    ELSE IF @Channel_Code = 'IMPS'
    BEGIN

        IF @Amount <= 1000
        BEGIN
            SET @Fee = 5.0000;
        END
        ELSE
        BEGIN
            SET @Fee = 10.0000;
        END;

    END

    ELSE IF @Channel_Code = 'NEFT'
    BEGIN
        SET @Fee = 5.0000;
    END

    ELSE IF @Channel_Code = 'RTGS'
    BEGIN
        SET @Fee = 20.0000;
    END

    ELSE IF @Channel_Code = 'ATM'
    BEGIN
        SET @Fee = 20.0000;
    END

    ELSE
    BEGIN
        SET @Fee = 0.0000;
    END;


    ---------------------------------------------------------
    -- Return Fee
    ---------------------------------------------------------

    RETURN @Fee;

END;
GO