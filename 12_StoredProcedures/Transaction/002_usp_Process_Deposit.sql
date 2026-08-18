/*
============================================================
File Name  : 002_usp_Process_Deposit.sql
Module     : Stored Procedures / Transaction
Object     : banking.usp_Process_Deposit
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Processes a customer account deposit atomically.

Flow:
1. Validate input
2. Validate account
3. Validate currency
4. Validate ledger
5. Create transaction
6. Create transaction entry
7. Update ledger balance
8. Create ledger entry
9. Mark transaction completed
10. Commit

If any operation fails, the entire transaction is rolled back.
============================================================
*/

USE CoreBankingDB;
GO

CREATE OR ALTER PROCEDURE banking.usp_Process_Deposit
(
    @Account_ID BIGINT,
    @Amount DECIMAL(19,4),
    @Currency_ID INT,
    @Channel_Code VARCHAR(30),
    @Description NVARCHAR(500) = NULL,
    @Reference_Number VARCHAR(50) = NULL,
    @External_Reference_Number VARCHAR(100) = NULL
)
AS
BEGIN

    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    ---------------------------------------------------------
    -- Variables
    ---------------------------------------------------------

    DECLARE
        @Transaction_ID BIGINT,
        @Transaction_Entry_ID BIGINT,
        @Ledger_ID BIGINT,

        @Transaction_Number VARCHAR(30),
        @Transaction_Date DATETIME2 = SYSDATETIME(),

        @Transaction_Type_ID INT,
        @Pending_Status_ID INT,
        @Processing_Status_ID INT,
        @Completed_Status_ID INT,

        @Transaction_Channel_ID INT,

        @Current_Balance DECIMAL(19,4),
        @New_Balance DECIMAL(19,4);

    BEGIN TRY

        -----------------------------------------------------
        -- 1. Validate Amount
        -----------------------------------------------------

        IF @Amount <= 0
        BEGIN
            THROW 50001, 'Deposit amount must be greater than zero.', 1;
        END;


        -----------------------------------------------------
        -- 2. Get Transaction Type
        -----------------------------------------------------

        SELECT
            @Transaction_Type_ID = Transaction_Type_ID
        FROM reference.Transaction_Type
        WHERE Transaction_Type_Code = 'DEPOSIT'
          AND Is_Active = 1;


        IF @Transaction_Type_ID IS NULL
        BEGIN
            THROW 50002, 'DEPOSIT transaction type is not configured.', 1;
        END;


        -----------------------------------------------------
        -- 3. Get Transaction Status IDs
        -----------------------------------------------------

        SELECT
            @Pending_Status_ID = Transaction_Status_ID
        FROM reference.Transaction_Status
        WHERE Transaction_Status_Code = 'PENDING'
          AND Is_Active = 1;


        SELECT
            @Processing_Status_ID = Transaction_Status_ID
        FROM reference.Transaction_Status
        WHERE Transaction_Status_Code = 'PROCESSING'
          AND Is_Active = 1;


        SELECT
            @Completed_Status_ID = Transaction_Status_ID
        FROM reference.Transaction_Status
        WHERE Transaction_Status_Code = 'COMPLETED'
          AND Is_Active = 1;


        IF @Pending_Status_ID IS NULL
           OR @Processing_Status_ID IS NULL
           OR @Completed_Status_ID IS NULL
        BEGIN
            THROW 50003, 'Transaction statuses are not configured correctly.', 1;
        END;


        -----------------------------------------------------
        -- 4. Get Transaction Channel
        -----------------------------------------------------

        SELECT
            @Transaction_Channel_ID = Transaction_Channel_ID
        FROM reference.Transaction_Channel
        WHERE Transaction_Channel_Code = @Channel_Code
          AND Is_Active = 1;


        IF @Transaction_Channel_ID IS NULL
        BEGIN
            THROW 50004, 'Invalid or inactive transaction channel.', 1;
        END;


        -----------------------------------------------------
        -- 5. Start Atomic Transaction
        -----------------------------------------------------

        BEGIN TRANSACTION;


        -----------------------------------------------------
        -- 6. Validate Account
        --
        -- UPDLOCK prevents another process from changing
        -- the account/ledger state while this operation runs.
        -----------------------------------------------------

        IF NOT EXISTS
        (
            SELECT 1
            FROM account.Account WITH (UPDLOCK, HOLDLOCK)
            WHERE Account_ID = @Account_ID
              AND Is_Active = 1
        )
        BEGIN
            THROW 50005, 'Account does not exist or is inactive.', 1;
        END;


        -----------------------------------------------------
        -- 7. Validate Currency
        -----------------------------------------------------

        IF NOT EXISTS
        (
            SELECT 1
            FROM reference.Currency
            WHERE Currency_ID = @Currency_ID
              AND Is_Active = 1
        )
        BEGIN
            THROW 50006, 'Invalid or inactive currency.', 1;
        END;


        -----------------------------------------------------
        -- 8. Get and Lock Account Ledger
        -----------------------------------------------------

        SELECT
            @Ledger_ID = Ledger_ID,
            @Current_Balance = Current_Balance
        FROM banking.Ledger WITH (UPDLOCK, HOLDLOCK)
        WHERE Account_ID = @Account_ID
          AND Currency_ID = @Currency_ID
          AND Is_Active = 1;


        IF @Ledger_ID IS NULL
        BEGIN
            THROW 50007, 'Active ledger for this account and currency was not found.', 1;
        END;


        -----------------------------------------------------
        -- 9. Calculate New Balance
        -----------------------------------------------------

        SET @New_Balance = @Current_Balance + @Amount;


        -----------------------------------------------------
        -- 10. Generate Transaction Number
        -----------------------------------------------------

        SET @Transaction_Number =
            'TXN'
            + RIGHT
            (
                '000000000000'
                + CAST
                (
                    NEXT VALUE FOR banking.Seq_Transaction_Number
                    AS VARCHAR(20)
                ),
                12
            );


        -----------------------------------------------------
        -- 11. Create Transaction - PENDING
        -----------------------------------------------------

        INSERT INTO banking.Account_Transaction
        (
            Transaction_Number,
            Account_ID,
            Transaction_Type_ID,
            Transaction_Status_ID,
            Transaction_Channel_ID,
            Currency_ID,
            Transaction_Date,
            Amount,
            Description,
            Reference_Number,
            External_Reference_Number
        )
        VALUES
        (
            @Transaction_Number,
            @Account_ID,
            @Transaction_Type_ID,
            @Pending_Status_ID,
            @Transaction_Channel_ID,
            @Currency_ID,
            @Transaction_Date,
            @Amount,
            @Description,
            @Reference_Number,
            @External_Reference_Number
        );


        SET @Transaction_ID = SCOPE_IDENTITY();


        -----------------------------------------------------
        -- 12. Change Transaction → PROCESSING
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Processing_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Transaction_ID;


        -----------------------------------------------------
        -- 13. Create Transaction Entry
        -- Deposit = CREDIT
        -----------------------------------------------------

        INSERT INTO banking.Transaction_Entry
        (
            Transaction_ID,
            Account_ID,
            Entry_Type,
            Amount,
            Entry_Date,
            Description
        )
        VALUES
        (
            @Transaction_ID,
            @Account_ID,
            'C',
            @Amount,
            @Transaction_Date,
            COALESCE
            (
                @Description,
                N'Deposit transaction'
            )
        );


        SET @Transaction_Entry_ID = SCOPE_IDENTITY();


        -----------------------------------------------------
        -- 14. Update Ledger Balance
        -----------------------------------------------------

        UPDATE banking.Ledger
        SET
            Current_Balance = @New_Balance,
            Updated_Date = SYSDATETIME()
        WHERE Ledger_ID = @Ledger_ID;


        -----------------------------------------------------
        -- 15. Create Ledger Entry
        -----------------------------------------------------

        INSERT INTO banking.Ledger_Entry
        (
            Ledger_ID,
            Transaction_ID,
            Transaction_Entry_ID,
            Entry_Type,
            Amount,
            Balance_After_Entry,
            Entry_Date,
            Description
        )
        VALUES
        (
            @Ledger_ID,
            @Transaction_ID,
            @Transaction_Entry_ID,
            'C',
            @Amount,
            @New_Balance,
            @Transaction_Date,
            COALESCE
            (
                @Description,
                N'Ledger credit for deposit'
            )
        );


        -----------------------------------------------------
        -- 16. Mark Transaction COMPLETED
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Completed_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Transaction_ID;


        -----------------------------------------------------
        -- 17. Commit Everything
        -----------------------------------------------------

        COMMIT TRANSACTION;


        -----------------------------------------------------
        -- 18. Return Result
        -----------------------------------------------------

        SELECT
            @Transaction_ID AS Transaction_ID,
            @Transaction_Number AS Transaction_Number,
            @Account_ID AS Account_ID,
            @Amount AS Deposit_Amount,
            @New_Balance AS New_Balance,
            'COMPLETED' AS Transaction_Status;

    END TRY

    BEGIN CATCH

        -----------------------------------------------------
        -- Rollback if anything failed
        -----------------------------------------------------

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END;

        THROW;

    END CATCH;

END;
GO