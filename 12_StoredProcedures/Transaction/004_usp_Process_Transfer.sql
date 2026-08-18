/*
============================================================
File Name  : 004_usp_Process_Transfer.sql
Module     : Stored Procedures / Transaction
Object     : banking.usp_Process_Transfer
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Transfers money from one account to another atomically.

Source Account  -> DEBIT
Destination     -> CREDIT

Both account balances and ledger entries are updated
inside the same database transaction.

If any step fails, the entire operation is rolled back.
============================================================
*/

USE CoreBankingDB;
GO

CREATE OR ALTER PROCEDURE banking.usp_Process_Transfer
(
    @Source_Account_ID BIGINT,
    @Destination_Account_ID BIGINT,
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

        @Source_Transaction_Entry_ID BIGINT,
        @Destination_Transaction_Entry_ID BIGINT,

        @Source_Ledger_ID BIGINT,
        @Destination_Ledger_ID BIGINT,

        @Source_Current_Balance DECIMAL(19,4),
        @Destination_Current_Balance DECIMAL(19,4),

        @Source_New_Balance DECIMAL(19,4),
        @Destination_New_Balance DECIMAL(19,4),

        @Transaction_Number VARCHAR(30),
        @Transaction_Date DATETIME2 = SYSDATETIME(),

        @Transaction_Type_ID INT,
        @Pending_Status_ID INT,
        @Processing_Status_ID INT,
        @Completed_Status_ID INT,

        @Transaction_Channel_ID INT;

    BEGIN TRY

        -----------------------------------------------------
        -- 1. Validate Amount
        -----------------------------------------------------

        IF @Amount <= 0
        BEGIN
            THROW 50201,
                'Transfer amount must be greater than zero.',
                1;
        END;


        -----------------------------------------------------
        -- 2. Source and Destination cannot be same
        -----------------------------------------------------

        IF @Source_Account_ID = @Destination_Account_ID
        BEGIN
            THROW 50202,
                'Source and destination accounts cannot be the same.',
                1;
        END;


        -----------------------------------------------------
        -- 3. Get TRANSFER Transaction Type
        -----------------------------------------------------

        SELECT
            @Transaction_Type_ID = Transaction_Type_ID
        FROM reference.Transaction_Type
        WHERE Transaction_Type_Code = 'TRANSFER'
          AND Is_Active = 1;


        IF @Transaction_Type_ID IS NULL
        BEGIN
            THROW 50203,
                'TRANSFER transaction type is not configured.',
                1;
        END;


        -----------------------------------------------------
        -- 4. Get Transaction Status IDs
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
            THROW 50204,
                'Transaction statuses are not configured correctly.',
                1;
        END;


        -----------------------------------------------------
        -- 5. Get Transaction Channel
        -----------------------------------------------------

        SELECT
            @Transaction_Channel_ID = Transaction_Channel_ID
        FROM reference.Transaction_Channel
        WHERE Transaction_Channel_Code = @Channel_Code
          AND Is_Active = 1;


        IF @Transaction_Channel_ID IS NULL
        BEGIN
            THROW 50205,
                'Invalid or inactive transaction channel.',
                1;
        END;


        -----------------------------------------------------
        -- 6. Validate Currency
        -----------------------------------------------------

        IF NOT EXISTS
        (
            SELECT 1
            FROM reference.Currency
            WHERE Currency_ID = @Currency_ID
              AND Is_Active = 1
        )
        BEGIN
            THROW 50206,
                'Invalid or inactive currency.',
                1;
        END;


        -----------------------------------------------------
        -- 7. Start Atomic Transaction
        -----------------------------------------------------

        BEGIN TRANSACTION;


        -----------------------------------------------------
        -- 8. Validate Source Account
        -----------------------------------------------------

        IF NOT EXISTS
        (
            SELECT 1
            FROM account.Account WITH (UPDLOCK, HOLDLOCK)
            WHERE Account_ID = @Source_Account_ID
              AND Is_Active = 1
        )
        BEGIN
            THROW 50207,
                'Source account does not exist or is inactive.',
                1;
        END;


        -----------------------------------------------------
        -- 9. Validate Destination Account
        -----------------------------------------------------

        IF NOT EXISTS
        (
            SELECT 1
            FROM account.Account WITH (UPDLOCK, HOLDLOCK)
            WHERE Account_ID = @Destination_Account_ID
              AND Is_Active = 1
        )
        BEGIN
            THROW 50208,
                'Destination account does not exist or is inactive.',
                1;
        END;


        -----------------------------------------------------
        -- 10. Get Source Ledger
        -----------------------------------------------------

        SELECT
            @Source_Ledger_ID = Ledger_ID,
            @Source_Current_Balance = Current_Balance
        FROM banking.Ledger WITH (UPDLOCK, HOLDLOCK)
        WHERE Account_ID = @Source_Account_ID
          AND Currency_ID = @Currency_ID
          AND Is_Active = 1;


        IF @Source_Ledger_ID IS NULL
        BEGIN
            THROW 50209,
                'Source account ledger was not found.',
                1;
        END;


        -----------------------------------------------------
        -- 11. Get Destination Ledger
        -----------------------------------------------------

        SELECT
            @Destination_Ledger_ID = Ledger_ID,
            @Destination_Current_Balance = Current_Balance
        FROM banking.Ledger WITH (UPDLOCK, HOLDLOCK)
        WHERE Account_ID = @Destination_Account_ID
          AND Currency_ID = @Currency_ID
          AND Is_Active = 1;


        IF @Destination_Ledger_ID IS NULL
        BEGIN
            THROW 50210,
                'Destination account ledger was not found.',
                1;
        END;


        -----------------------------------------------------
        -- 12. Check Source Balance
        -----------------------------------------------------

        IF @Source_Current_Balance < @Amount
        BEGIN
            THROW 50211,
                'Insufficient balance in source account.',
                1;
        END;


        -----------------------------------------------------
        -- 13. Calculate New Balances
        -----------------------------------------------------

        SET @Source_New_Balance =
            @Source_Current_Balance - @Amount;


        SET @Destination_New_Balance =
            @Destination_Current_Balance + @Amount;


        -----------------------------------------------------
        -- 14. Generate Transaction Number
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
        -- 15. Create Parent Transaction
        --
        -- Account_ID represents the source/initiating account.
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
            @Source_Account_ID,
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
        -- 16. Change Transaction → PROCESSING
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Processing_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Transaction_ID;


        -----------------------------------------------------
        -- 17. Create SOURCE Transaction Entry
        -- Source Account = DEBIT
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
            @Source_Account_ID,
            'D',
            @Amount,
            @Transaction_Date,
            COALESCE
            (
                @Description,
                N'Transfer debit from source account'
            )
        );


        SET @Source_Transaction_Entry_ID = SCOPE_IDENTITY();


        -----------------------------------------------------
        -- 18. Create DESTINATION Transaction Entry
        -- Destination Account = CREDIT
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
            @Destination_Account_ID,
            'C',
            @Amount,
            @Transaction_Date,
            COALESCE
            (
                @Description,
                N'Transfer credit to destination account'
            )
        );


        SET @Destination_Transaction_Entry_ID = SCOPE_IDENTITY();


        -----------------------------------------------------
        -- 19. Update SOURCE Ledger
        -----------------------------------------------------

        UPDATE banking.Ledger
        SET
            Current_Balance = @Source_New_Balance
        WHERE Ledger_ID = @Source_Ledger_ID;


        -----------------------------------------------------
        -- 20. Update DESTINATION Ledger
        -----------------------------------------------------

        UPDATE banking.Ledger
        SET
            Current_Balance = @Destination_New_Balance
        WHERE Ledger_ID = @Destination_Ledger_ID;


        -----------------------------------------------------
        -- 21. Create SOURCE Ledger Entry
        -- DEBIT
        -----------------------------------------------------

        INSERT INTO banking.Ledger_Entry
        (
            Ledger_ID,
            Transaction_ID,
            Transaction_Entry_ID,
            Entry_Type,
            Amount,
            Balance_After_Entry,
            Entry_Date
        )
        VALUES
        (
            @Source_Ledger_ID,
            @Transaction_ID,
            @Source_Transaction_Entry_ID,
            'D',
            @Amount,
            @Source_New_Balance,
            @Transaction_Date
        );


        -----------------------------------------------------
        -- 22. Create DESTINATION Ledger Entry
        -- CREDIT
        -----------------------------------------------------

        INSERT INTO banking.Ledger_Entry
        (
            Ledger_ID,
            Transaction_ID,
            Transaction_Entry_ID,
            Entry_Type,
            Amount,
            Balance_After_Entry,
            Entry_Date
        )
        VALUES
        (
            @Destination_Ledger_ID,
            @Transaction_ID,
            @Destination_Transaction_Entry_ID,
            'C',
            @Amount,
            @Destination_New_Balance,
            @Transaction_Date
        );


        -----------------------------------------------------
        -- 23. Mark Transaction COMPLETED
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Completed_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Transaction_ID;


        -----------------------------------------------------
        -- 24. Commit Everything
        -----------------------------------------------------

        COMMIT TRANSACTION;


        -----------------------------------------------------
        -- 25. Return Result
        -----------------------------------------------------

        SELECT
            @Transaction_ID AS Transaction_ID,
            @Transaction_Number AS Transaction_Number,
            @Source_Account_ID AS Source_Account_ID,
            @Destination_Account_ID AS Destination_Account_ID,
            @Amount AS Transfer_Amount,
            @Source_New_Balance AS Source_New_Balance,
            @Destination_New_Balance AS Destination_New_Balance,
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