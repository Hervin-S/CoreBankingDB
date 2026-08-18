/*
============================================================
File Name  : 005_usp_Reverse_Transaction.sql
Module     : Stored Procedures / Transaction
Object     : banking.usp_Reverse_Transaction
Author     : Hervin
Project    : Enterprise Core Banking Database

Description:
Reverses a completed financial transaction.

Original Entry:
    D -> C
    C -> D

Examples:

Deposit:
    Original  : CREDIT
    Reversal  : DEBIT

Withdrawal:
    Original  : DEBIT
    Reversal  : CREDIT

Transfer:
    Source      : DEBIT
    Destination : CREDIT

Reversal:
    Source      : CREDIT
    Destination : DEBIT

The original transaction is retained and marked REVERSED.
A new REVERSAL transaction is created.

All operations occur inside one database transaction.
============================================================
*/

USE CoreBankingDB;
GO

CREATE OR ALTER PROCEDURE banking.usp_Reverse_Transaction
(
    @Original_Transaction_ID BIGINT,

    @Description NVARCHAR(500) = NULL,

    @Channel_Code VARCHAR(30) = 'SYSTEM'
)
AS
BEGIN

    SET NOCOUNT ON;
    SET XACT_ABORT ON;

    ---------------------------------------------------------
    -- Variables
    ---------------------------------------------------------

    DECLARE
        @Original_Transaction_Number VARCHAR(30),

        @Original_Account_ID BIGINT,
        @Currency_ID INT,
        @Original_Amount DECIMAL(19,4),

        @Original_Transaction_Type_ID INT,
        @Original_Status_ID INT,
        @Original_Channel_ID INT,

        @Reversal_Transaction_Type_ID INT,

        @Pending_Status_ID INT,
        @Processing_Status_ID INT,
        @Completed_Status_ID INT,
        @Reversed_Status_ID INT,

        @Reversal_Channel_ID INT,

        @Reversal_Transaction_ID BIGINT,
        @Reversal_Transaction_Number VARCHAR(30),

        @Transaction_Date DATETIME2 = SYSDATETIME();

    BEGIN TRY

        -----------------------------------------------------
        -- 1. Validate Transaction ID
        -----------------------------------------------------

        IF @Original_Transaction_ID <= 0
        BEGIN
            THROW 50301,
                'Invalid original transaction ID.',
                1;
        END;


        -----------------------------------------------------
        -- 2. Get Transaction Status IDs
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


        SELECT
            @Reversed_Status_ID = Transaction_Status_ID
        FROM reference.Transaction_Status
        WHERE Transaction_Status_Code = 'REVERSED'
          AND Is_Active = 1;


        IF @Pending_Status_ID IS NULL
           OR @Processing_Status_ID IS NULL
           OR @Completed_Status_ID IS NULL
           OR @Reversed_Status_ID IS NULL
        BEGIN
            THROW 50302,
                'Required transaction statuses are not configured.',
                1;
        END;


        -----------------------------------------------------
        -- 3. Get REVERSAL Transaction Type
        -----------------------------------------------------

        SELECT
            @Reversal_Transaction_Type_ID = Transaction_Type_ID
        FROM reference.Transaction_Type
        WHERE Transaction_Type_Code = 'REVERSAL'
          AND Is_Active = 1;


        IF @Reversal_Transaction_Type_ID IS NULL
        BEGIN
            THROW 50303,
                'REVERSAL transaction type is not configured.',
                1;
        END;


        -----------------------------------------------------
        -- 4. Get Reversal Channel
        -----------------------------------------------------

        SELECT
            @Reversal_Channel_ID = Transaction_Channel_ID
        FROM reference.Transaction_Channel
        WHERE Transaction_Channel_Code = @Channel_Code
          AND Is_Active = 1;


        IF @Reversal_Channel_ID IS NULL
        BEGIN
            THROW 50304,
                'Invalid or inactive reversal channel.',
                1;
        END;


        -----------------------------------------------------
        -- 5. Start Atomic Transaction
        -----------------------------------------------------

        BEGIN TRANSACTION;


        -----------------------------------------------------
        -- 6. Get Original Transaction
        --
        -- UPDLOCK prevents another reversal from processing
        -- the same transaction simultaneously.
        -----------------------------------------------------

        SELECT
            @Original_Transaction_Number = Transaction_Number,
            @Original_Account_ID = Account_ID,
            @Original_Transaction_Type_ID = Transaction_Type_ID,
            @Original_Status_ID = Transaction_Status_ID,
            @Original_Channel_ID = Transaction_Channel_ID,
            @Currency_ID = Currency_ID,
            @Original_Amount = Amount
        FROM banking.Account_Transaction WITH (UPDLOCK, HOLDLOCK)
        WHERE Transaction_ID = @Original_Transaction_ID;


        -----------------------------------------------------
        -- 7. Check Original Transaction Exists
        -----------------------------------------------------

        IF @Original_Transaction_Number IS NULL
        BEGIN
            THROW 50305,
                'Original transaction was not found.',
                1;
        END;


        -----------------------------------------------------
        -- 8. Original Transaction Must Be COMPLETED
        -----------------------------------------------------

        IF @Original_Status_ID <> @Completed_Status_ID
        BEGIN
            THROW 50306,
                'Only COMPLETED transactions can be reversed.',
                1;
        END;


        -----------------------------------------------------
        -- 9. Validate Original Transaction Amount
        -----------------------------------------------------

        IF @Original_Amount <= 0
        BEGIN
            THROW 50307,
                'Original transaction amount is invalid.',
                1;
        END;


        -----------------------------------------------------
        -- 10. Generate Reversal Transaction Number
        -----------------------------------------------------

        SET @Reversal_Transaction_Number =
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
        -- 11. Create Reversal Transaction
        -- Initially PENDING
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
            @Reversal_Transaction_Number,
            @Original_Account_ID,
            @Reversal_Transaction_Type_ID,
            @Pending_Status_ID,
            @Reversal_Channel_ID,
            @Currency_ID,
            @Transaction_Date,
            @Original_Amount,
            COALESCE
            (
                @Description,
                N'Reversal of transaction '
                + @Original_Transaction_Number
            ),
            @Original_Transaction_Number,
            NULL
        );


        SET @Reversal_Transaction_ID = SCOPE_IDENTITY();


        -----------------------------------------------------
        -- 12. Change Reversal → PROCESSING
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Processing_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Reversal_Transaction_ID;


        -----------------------------------------------------
        -- 13. Store Original Entries
        -----------------------------------------------------

        DECLARE
            @Original_Entry_ID BIGINT,
            @Entry_Account_ID BIGINT,
            @Original_Entry_Type CHAR(1),
            @Reversal_Entry_Type CHAR(1),
            @Entry_Amount DECIMAL(19,4),
            @Entry_Description NVARCHAR(600),

            @Ledger_ID BIGINT,
            @Current_Balance DECIMAL(19,4),
            @New_Balance DECIMAL(19,4),

            @Reversal_Entry_ID BIGINT;


        -----------------------------------------------------
        -- 14. Cursor through Original Transaction Entries
        -----------------------------------------------------

        DECLARE TransactionEntryCursor CURSOR LOCAL FAST_FORWARD
        FOR
        SELECT
            Transaction_Entry_ID,
            Account_ID,
            Entry_Type,
            Amount,
            Description
        FROM banking.Transaction_Entry
        WHERE Transaction_ID = @Original_Transaction_ID
        ORDER BY Transaction_Entry_ID;


        OPEN TransactionEntryCursor;


        FETCH NEXT FROM TransactionEntryCursor
        INTO
            @Original_Entry_ID,
            @Entry_Account_ID,
            @Original_Entry_Type,
            @Entry_Amount,
            @Entry_Description;


        -----------------------------------------------------
        -- 15. Process Each Original Entry
        -----------------------------------------------------

        WHILE @@FETCH_STATUS = 0
        BEGIN

            -------------------------------------------------
            -- Reverse Entry Type
            -------------------------------------------------

            IF @Original_Entry_Type = 'D'
            BEGIN
                SET @Reversal_Entry_Type = 'C';
            END
            ELSE
            BEGIN
                SET @Reversal_Entry_Type = 'D';
            END;


            -------------------------------------------------
            -- Get and Lock Ledger
            -------------------------------------------------

            SELECT
                @Ledger_ID = Ledger_ID,
                @Current_Balance = Current_Balance
            FROM banking.Ledger WITH (UPDLOCK, HOLDLOCK)
            WHERE Account_ID = @Entry_Account_ID
              AND Currency_ID = @Currency_ID
              AND Is_Active = 1;


            IF @Ledger_ID IS NULL
            BEGIN
                CLOSE TransactionEntryCursor;
                DEALLOCATE TransactionEntryCursor;

                THROW 50308,
                    'Active ledger was not found for transaction entry account.',
                    1;
            END;


            -------------------------------------------------
            -- Calculate New Balance
            -------------------------------------------------

            IF @Reversal_Entry_Type = 'C'
            BEGIN

                SET @New_Balance =
                    @Current_Balance + @Entry_Amount;

            END
            ELSE
            BEGIN

                SET @New_Balance =
                    @Current_Balance - @Entry_Amount;

            END;


            -------------------------------------------------
            -- Prevent Negative Balance
            -------------------------------------------------

            IF @New_Balance < 0
            BEGIN
                CLOSE TransactionEntryCursor;
                DEALLOCATE TransactionEntryCursor;

                THROW 50309,
                    'Reversal would result in a negative balance.',
                    1;
            END;


            -------------------------------------------------
            -- Create Reversal Transaction Entry
            -------------------------------------------------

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
                @Reversal_Transaction_ID,
                @Entry_Account_ID,
                @Reversal_Entry_Type,
                @Entry_Amount,
                @Transaction_Date,
                COALESCE
                (
                    @Description,
                    N'Reversal of transaction entry '
                    + CAST(@Original_Entry_ID AS NVARCHAR(30))
                )
            );


            SET @Reversal_Entry_ID = SCOPE_IDENTITY();


            -------------------------------------------------
            -- Update Ledger Balance
            -------------------------------------------------

            UPDATE banking.Ledger
            SET
                Current_Balance = @New_Balance
            WHERE Ledger_ID = @Ledger_ID;


            -------------------------------------------------
            -- Create Reversal Ledger Entry
            -------------------------------------------------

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
                @Ledger_ID,
                @Reversal_Transaction_ID,
                @Reversal_Entry_ID,
                @Reversal_Entry_Type,
                @Entry_Amount,
                @New_Balance,
                @Transaction_Date
            );


            -------------------------------------------------
            -- Next Original Entry
            -------------------------------------------------

            FETCH NEXT FROM TransactionEntryCursor
            INTO
                @Original_Entry_ID,
                @Entry_Account_ID,
                @Original_Entry_Type,
                @Entry_Amount,
                @Entry_Description;

        END;


        -----------------------------------------------------
        -- 16. Close Cursor
        -----------------------------------------------------

        CLOSE TransactionEntryCursor;
        DEALLOCATE TransactionEntryCursor;


        -----------------------------------------------------
        -- 17. Mark Original Transaction as REVERSED
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Reversed_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Original_Transaction_ID;


        -----------------------------------------------------
        -- 18. Mark Reversal Transaction as COMPLETED
        -----------------------------------------------------

        UPDATE banking.Account_Transaction
        SET
            Transaction_Status_ID = @Completed_Status_ID,
            Updated_Date = SYSDATETIME()
        WHERE Transaction_ID = @Reversal_Transaction_ID;


        -----------------------------------------------------
        -- 19. Commit
        -----------------------------------------------------

        COMMIT TRANSACTION;


        -----------------------------------------------------
        -- 20. Return Result
        -----------------------------------------------------

        SELECT
            @Original_Transaction_ID AS Original_Transaction_ID,
            @Original_Transaction_Number AS Original_Transaction_Number,

            @Reversal_Transaction_ID AS Reversal_Transaction_ID,
            @Reversal_Transaction_Number AS Reversal_Transaction_Number,

            @Original_Amount AS Reversed_Amount,

            'REVERSED' AS Original_Transaction_Status,
            'COMPLETED' AS Reversal_Transaction_Status;


    END TRY


    BEGIN CATCH

        -----------------------------------------------------
        -- Rollback
        -----------------------------------------------------

        IF XACT_STATE() <> 0
        BEGIN
            ROLLBACK TRANSACTION;
        END;


        -----------------------------------------------------
        -- Cleanup Cursor if necessary
        -----------------------------------------------------

        IF CURSOR_STATUS
        (
            'local',
            'TransactionEntryCursor'
        ) >= 0
        BEGIN
            CLOSE TransactionEntryCursor;
            DEALLOCATE TransactionEntryCursor;
        END;


        THROW;

    END CATCH;

END;
GO