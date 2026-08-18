# Enterprise Core Banking Database

> **Final Project Documentation --- Enterprise Core Banking Database**
>
> A SQL Server--based relational database project designed to model core
> banking operations, customer management, accounts, transactions,
> double-entry ledger processing, stored procedures, functions,
> triggers, auditing, and performance-oriented indexing.

------------------------------------------------------------------------

## 1. Project Overview

### 1.1 Purpose

The **Enterprise Core Banking Database** is a portfolio-grade Microsoft
SQL Server database project created to practice and demonstrate the
design principles used in a transactional banking system.

The project focuses on:

-   Customer master-data management
-   Customer addresses, documents, nominees, employment, and risk
    information
-   Account management
-   Reference/master data
-   Financial transaction processing
-   Deposit, withdrawal, transfer, and reversal workflows
-   Transaction entries and ledger entries
-   Double-entry accounting concepts
-   Stored procedures for business operations
-   Scalar and table-valued SQL functions
-   DML triggers
-   Audit logging
-   Indexing and query-performance considerations
-   Referential integrity, unique constraints, check constraints, and
    defaults
-   Enterprise-style SQL project organization

### 1.2 Scope

The database is intended as a **learning and portfolio implementation of
a core banking data model**. It demonstrates database-engineering
concepts rather than representing a production-certified banking
platform.

The design deliberately emphasizes:

1.  Data integrity
2.  Transaction consistency
3.  Traceability
4.  Referential relationships
5.  Reusable SQL objects
6.  Maintainable source-code organization
7.  Performance awareness

------------------------------------------------------------------------

# 2. Project Status

## Finalized Areas

The following areas have been built and practiced during the project:

  -----------------------------------------------------------------------
  Area                                Status
  ----------------------------------- -----------------------------------
  Database creation                   Completed

  Schema organization                 Completed

  Reference/master data               Completed

  Customer module                     Completed

  Customer address                    Completed

  Customer documents                  Completed

  Customer nominee                    Completed

  Customer employment                 Completed

  Customer risk profile               Completed

  Account module                      Completed

  Transaction reference data          Completed

  Transaction processing              Completed

  Ledger module                       Completed

  Deposit stored procedure            Completed

  Withdrawal stored procedure         Completed

  Transfer stored procedure           Completed

  Transaction reversal                Completed as the final
  concept/procedure                   stored-procedure exercise

  Scalar functions                    Completed

  Table-valued function               Completed

  Customer audit table                Completed

  Customer audit trigger              Completed

  Indexing module                     Completed as a
                                      design/implementation exercise

  Testing and validation              Practiced throughout

  SQL project organization            Completed
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# 3. Major Features and Components

## 3.1 Database

Primary database:

``` sql
CoreBankingDB
```

All project objects are created within this database.

------------------------------------------------------------------------

## 3.2 Schemas

The project uses logical schemas to separate responsibilities.

Core schemas used throughout the project include:

``` text
reference
customer
account
banking
audit
```

### `reference`

Stores controlled master/reference values such as:

-   Gender
-   Customer type
-   KYC status
-   Country
-   State
-   City
-   Nominee relationship
-   Account type
-   Account status
-   Currency
-   Transaction type
-   Transaction status
-   Transaction channel

### `customer`

Stores customer-centric information.

### `account`

Stores customer account information.

### `banking`

Stores financial transaction and ledger information.

### `audit`

Stores historical records of selected data changes.

------------------------------------------------------------------------

# 4. Customer Module

The customer module was designed to separate the customer's core
identity from supporting information.

## 4.1 `customer.Customer`

The main customer table stores core customer information including:

-   `Customer_ID`
-   `Customer_Number`
-   `First_Name`
-   `Middle_Name`
-   `Last_Name`
-   `Date_Of_Birth`
-   `Gender_ID`
-   `Customer_Type_ID`
-   `KYC_Status_ID`
-   `PAN_Number`
-   `Aadhaar_Number`
-   `Email`
-   `Primary_Mobile`
-   `Is_Active`
-   `Created_Date`
-   `Updated_Date`

Important integrity rules include:

-   Clustered primary key on `Customer_ID`
-   Unique customer number
-   Unique PAN
-   Unique Aadhaar
-   Unique email
-   Unique primary mobile
-   Foreign keys to reference data
-   DOB check preventing a future date
-   Default active status
-   Default creation timestamp

Sensitive identity fields were intentionally not copied into the
customer audit table created later.

------------------------------------------------------------------------

## 4.2 `customer.Customer_Address`

Stores customer address information separately from the customer master
record.

The design uses reference relationships for geographic information such
as:

``` text
Country
State
City
```

This avoids repeating free-text geographic values unnecessarily.

------------------------------------------------------------------------

## 4.3 `customer.Customer_Document`

Stores customer-document information required for customer/KYC-related
records.

The table was created as a separate customer submodule rather than
adding document-specific attributes directly to `customer.Customer`.

------------------------------------------------------------------------

## 4.4 `customer.Customer_Nominee`

Stores nominee information associated with customers.

The project also demonstrated joining nominee records with:

``` text
Customer
Nominee Relationship
City
State
Country
```

A representative reporting query was built using `INNER JOIN` and
`LEFT JOIN`.

An important SQL lesson from this module was:

> In a `LEFT JOIN`, the table written on the left side of the join is
> the left table, and all matching/non-matching rows from that table are
> preserved.

------------------------------------------------------------------------

## 4.5 `customer.Customer_Employment`

Stores customer employment-related information separately from core
identity information.

------------------------------------------------------------------------

## 4.6 `customer.Customer_Risk_Profile`

Stores customer risk-profile information.

The project included a check constraint for the risk-profile score,
demonstrating how domain validation can be enforced directly in the
database.

------------------------------------------------------------------------

# 5. Account Module

## `account.Account`

The account table contains fields including:

``` text
Account_ID
Account_Number
Customer_ID
Account_Type_ID
Account_Status_ID
Currency_ID
Opening_Date
Closing_Date
Current_Balance
Minimum_Balance
Is_Active
Created_Date
Updated_Date
```

The table establishes relationships between:

``` text
Customer
   ↓
Account
   ↓
Transactions
   ↓
Ledger
```

The account module demonstrates the difference between:

-   Customer identity
-   Account identity
-   Account type
-   Account status
-   Currency
-   Account balance

------------------------------------------------------------------------

# 6. Transaction Module

The transaction module is the core financial-processing portion of the
project.

## 6.1 Transaction reference data

The project contains transaction reference concepts including:

### Transaction Types

Examples used throughout the project include:

``` text
DEPOSIT
WITHDRAWAL
TRANSFER
REVERSAL
```

### Transaction Status

The implemented status data includes:

``` text
1 → PENDING
2 → PROCESSING
3 → COMPLETED
4 → FAILED
5 → REVERSED
6 → CANCELLED
```

### Transaction Channels

The project contains channels including:

``` text
BRANCH
ATM
UPI
MOBILE
INTERNET
POS
NEFT
RTGS
IMPS
SYSTEM
```

An important validation lesson was learned when `ONLINE` was initially
supplied as a channel code even though the reference table contained
`INTERNET`. The stored procedure correctly rejected the invalid/inactive
channel.

------------------------------------------------------------------------

# 7. Transaction Processing Tables

## 7.1 `banking.Account_Transaction`

Stores the high-level transaction record.

Important concepts include:

-   Transaction ID
-   Transaction number
-   Account
-   Transaction type
-   Transaction status
-   Transaction channel
-   Currency
-   Transaction date
-   Amount
-   Description/reference information

A transaction-number sequence was also introduced for generating
transaction numbers.

Example transaction number pattern:

``` text
TXN0000000011
```

------------------------------------------------------------------------

## 7.2 `banking.Transaction_Entry`

Stores the accounting entries associated with a transaction.

The project uses:

``` text
D = Debit
C = Credit
```

For example, a transfer of ₹10,000 can produce:

``` text
Account 1 → D ₹10,000
Account 2 → C ₹10,000
```

This demonstrates the foundation of double-entry transaction processing.

------------------------------------------------------------------------

# 8. Ledger Module

The ledger portion provides the accounting/balance layer behind account
transactions.

## 8.1 `banking.Ledger`

Stores account-level ledger/balance information including the current
balance.

## 8.2 `banking.Ledger_Entry`

Stores individual ledger movements associated with transactions.

The project therefore maintains a conceptual chain:

``` text
Account
   ↓
Account_Transaction
   ↓
Transaction_Entry
   ↓
Ledger
   ↓
Ledger_Entry
```

This separation is important because a transaction record and an
accounting ledger record serve different purposes.

------------------------------------------------------------------------

# 9. Stored Procedures

Stored procedures were used to implement business operations.

## 9.1 Transaction Number Sequence

A SQL Server sequence was used to support transaction-number generation.

Conceptually:

``` text
Sequence
   ↓
Next number
   ↓
TXN0000000011
```

------------------------------------------------------------------------

## 9.2 Deposit

A deposit procedure was created and tested.

Conceptual flow:

``` text
Deposit request
      ↓
Validate inputs
      ↓
Validate account/reference data
      ↓
Create transaction
      ↓
Create transaction entry
      ↓
Update ledger
      ↓
Create ledger entry
      ↓
Complete transaction
```

------------------------------------------------------------------------

## 9.3 Withdrawal

A withdrawal procedure was created and tested.

Conceptual flow:

``` text
Withdrawal request
       ↓
Validate account
       ↓
Validate amount
       ↓
Check available balance
       ↓
Debit account
       ↓
Create transaction records
       ↓
Update ledger
```

------------------------------------------------------------------------

## 9.4 Transfer

A transfer procedure was created and tested.

The procedure validates the source and destination accounts and performs
the financial movement within a database transaction.

Conceptual flow:

``` text
Source Account
      ↓
Debit
      ↓
Transfer
      ↓
Credit
      ↓
Destination Account
```

A successful ₹10,000 transfer was represented as:

``` text
Account 1 → D ₹10,000
Account 2 → C ₹10,000
```

The transfer procedure also demonstrated transaction-channel validation.

------------------------------------------------------------------------

## 9.5 Reversal

A reversal procedure was created as an advanced stored-procedure
exercise.

The key design principle is:

> A completed financial transaction should not simply be deleted to undo
> its effect.

Instead:

``` text
Original Transaction
        ↓
Mark original as REVERSED
        ↓
Create REVERSAL transaction
        ↓
Create opposite accounting entries
        ↓
Restore the corresponding balances
```

For example:

``` text
Original:
Account 1 → D ₹10,000
Account 2 → C ₹10,000

Reversal:
Account 1 → C ₹10,000
Account 2 → D ₹10,000
```

This preserves transaction history and supports traceability.

------------------------------------------------------------------------

# 10. Stored Procedure Concepts Learned

The stored-procedure work covered:

-   Input parameters
-   Local variables
-   Conditional logic
-   `TRY...CATCH`
-   `THROW`
-   `BEGIN TRANSACTION`
-   `COMMIT`
-   `ROLLBACK`
-   `SCOPE_IDENTITY()`
-   SQL Server sequences
-   Foreign-key validation
-   Status validation
-   Channel validation
-   `UPDLOCK`
-   `HOLDLOCK`
-   Atomic financial operations
-   Double-entry accounting
-   Reversal processing

The project also established an important design principle:

> Core financial business logic should remain explicit and controlled
> inside stored procedures rather than being hidden inside triggers.

------------------------------------------------------------------------

# 11. SQL Functions

The function module demonstrates both scalar and table-valued functions.

## 11.1 `dbo.fn_Calculate_Age`

Input:

``` text
Date of Birth
```

Output:

``` text
Age
```

Example:

``` sql
SELECT dbo.fn_Calculate_Age('2001-09-03');
```

The function accounts for whether the birthday has occurred in the
current year rather than relying only on a raw `DATEDIFF(YEAR)` result.

------------------------------------------------------------------------

## 11.2 `dbo.fn_Calculate_Transaction_Fee`

Inputs:

``` text
Channel Code
Amount
```

Output:

``` text
Transaction Fee
```

The project used simplified learning rules for:

``` text
UPI
IMPS
NEFT
RTGS
ATM
```

These are project rules for demonstration and are not intended to
represent actual bank pricing.

------------------------------------------------------------------------

## 11.3 `dbo.fn_Get_Customer_Accounts`

A table-valued function was created to return account information for a
specified customer.

Example:

``` sql
SELECT *
FROM dbo.fn_Get_Customer_Accounts(1);
```

This demonstrates the difference between:

``` text
Scalar Function
    ↓
One value

Table-Valued Function
    ↓
Multiple rows/columns
```

------------------------------------------------------------------------

# 12. Triggers and Auditing

## 12.1 What auditing means

Audit functionality records important database changes so that the
system can answer:

``` text
What changed?
When did it change?
Which login performed the change?
What was the old value?
What is the new value?
```

Audit history is different from financial transaction history.

``` text
Transaction history
    ↓
Financial activity

Audit history
    ↓
Data/system changes
```

------------------------------------------------------------------------

## 12.2 `audit.Customer_Audit`

The customer audit table was created to record selected changes to
customer information.

Tracked fields include:

``` text
Customer_ID
Action_Type
Old_Email
New_Email
Old_Mobile
New_Mobile
Old_Is_Active
New_Is_Active
Changed_By
Changed_Date
```

Sensitive PAN/Aadhaar values were deliberately excluded from this audit
table.

------------------------------------------------------------------------

## 12.3 `customer.trg_Customer_Audit`

A DML trigger was created on:

``` text
customer.Customer
```

for:

``` text
INSERT
UPDATE
DELETE
```

The trigger writes corresponding audit information into:

``` text
audit.Customer_Audit
```

### SQL Server `inserted` and `deleted`

The trigger demonstrates a critical SQL Server concept:

``` text
INSERT
    inserted = new rows

DELETE
    deleted = old rows

UPDATE
    deleted  = old rows
    inserted = new rows
```

The trigger was written in a set-based way so that it can handle
multi-row statements rather than assuming only one row is changed.

------------------------------------------------------------------------

# 13. Indexing

The project introduced indexing based on actual query patterns rather
than blindly indexing every column.

## 13.1 Transaction account/date index

Created for a common access pattern:

``` sql
SELECT *
FROM banking.Account_Transaction
WHERE Account_ID = 1
ORDER BY Transaction_Date DESC;
```

Index:

``` sql
CREATE NONCLUSTERED INDEX IX_Account_Transaction_Account_Date
ON banking.Account_Transaction
(
    Account_ID,
    Transaction_Date DESC
);
```

The design demonstrates:

-   Nonclustered indexes
-   Composite indexes
-   Leading-column importance
-   Descending date ordering
-   Query-oriented index design

------------------------------------------------------------------------

## 13.2 Other index patterns

The project also designed/implemented indexing patterns for common
access paths including:

``` text
Customer → Last_Name
Customer → Last_Name + First_Name
Account → Customer_ID
Account → Account_Status_ID
Transaction → Transaction_Status_ID + Transaction_Date
```

The project emphasizes that these indexes should be evaluated against
actual workloads and execution plans before being treated as production
recommendations.

------------------------------------------------------------------------

# 14. Important SQL Concepts Learned

Throughout the project, the following concepts were practiced:

### Database design

-   Schemas
-   Primary keys
-   Foreign keys
-   Unique constraints
-   Check constraints
-   Default constraints
-   Identity columns
-   Normalized reference tables

### Querying

-   `SELECT`
-   `WHERE`
-   `JOIN`
-   `INNER JOIN`
-   `LEFT JOIN`
-   `FULL OUTER JOIN`
-   `ORDER BY`
-   Aliases

### Programmability

-   Stored procedures
-   Functions
-   Scalar functions
-   Table-valued functions
-   Triggers
-   Sequences

### Transaction processing

-   Database transactions
-   Commit
-   Rollback
-   Error handling
-   Concurrency locks
-   Atomicity

### Financial data modeling

-   Debit/Credit entries
-   Transaction history
-   Ledger
-   Ledger entries
-   Reversal processing

### Performance

-   Clustered indexes
-   Nonclustered indexes
-   Composite indexes
-   Leading columns
-   Query-driven index design
-   Index maintenance considerations

------------------------------------------------------------------------

# 15. Technology Stack

## Database

``` text
Microsoft SQL Server
```

## Database IDE / Administration

``` text
SQL Server Management Studio (SSMS)
```

## Source-code editor

``` text
Visual Studio Code
```

## Version control

``` text
Git
Git Bash
```

## Programming language

``` text
T-SQL
```

No external application framework is required for the database itself.

------------------------------------------------------------------------

# 16. Dependencies

The core project requires:

1.  Microsoft SQL Server
2.  SQL Server Management Studio
3.  Git (recommended)
4.  Visual Studio Code (recommended)

Optional:

-   GitHub for remote repository hosting
-   SQL Server execution-plan tooling for performance analysis

No Python, Node.js, Java, Docker, or cloud service is required to run
the database project itself.

------------------------------------------------------------------------

# 17. Installation and Setup

## Step 1 --- Install SQL Server

Install a supported Microsoft SQL Server edition suitable for
development.

The project is designed around standard SQL Server/T-SQL functionality.

------------------------------------------------------------------------

## Step 2 --- Install SSMS

Install SQL Server Management Studio and connect to the SQL Server
instance.

------------------------------------------------------------------------

## Step 3 --- Clone or copy the project

Example:

``` bash
git clone <your-repository-url>
cd CoreBankingDB
```

If the project is maintained locally only, simply open the project
folder in VS Code.

------------------------------------------------------------------------

## Step 4 --- Open the SQL scripts

Open the project in VS Code.

Review the folder structure before execution.

------------------------------------------------------------------------

## Step 5 --- Execute scripts in dependency order

Recommended execution sequence:

``` text
01_Database
      ↓
02_Schemas
      ↓
03_Reference
      ↓
04_Customer
      ↓
05_Account
      ↓
06_Transaction
      ↓
07_Ledger
      ↓
08_Security
      ↓
09_Audit
      ↓
10_Indexes
      ↓
11_Views
      ↓
12_StoredProcedures
      ↓
13_Functions
      ↓
14_Triggers
      ↓
15_TestData
      ↓
16_Documentation
```

Within each module, execute parent/reference tables before dependent
tables and SQL objects.

------------------------------------------------------------------------

# 18. Environment / Configuration

The project does not require application-level environment variables.

The main configuration dependency is the SQL Server connection:

``` text
Server / Instance
Database: CoreBankingDB
Authentication: SQL Server or Windows Authentication
```

The database name used throughout the scripts is:

``` text
CoreBankingDB
```

If the database name or SQL Server instance changes, update the
connection configuration and `USE CoreBankingDB` statements as
appropriate.

Do not commit passwords, connection strings containing credentials, API
keys, or other secrets to Git.

------------------------------------------------------------------------

# 19. Recommended File Structure

The project follows a modular source-code structure similar to:

``` text
CoreBankingDB/
│
├── 01_Database/
│   └── 001_Create_Database.sql
│
├── 02_Schemas/
│   └── 001_Create_Schemas.sql
│
├── 03_Reference/
│   ├── Gender
│   ├── Customer_Type
│   ├── KYC_Status
│   ├── Country
│   ├── State
│   ├── City
│   ├── Nominee_Relationship
│   ├── Account_Type
│   ├── Account_Status
│   ├── Currency
│   ├── Transaction_Type
│   ├── Transaction_Status
│   └── Transaction_Channel
│
├── 04_Customer/
│   ├── Customer
│   ├── Customer_Address
│   ├── Customer_Document
│   ├── Customer_Nominee
│   ├── Customer_Employment
│   └── Customer_Risk_Profile
│
├── 05_Account/
│   └── Account
│
├── 06_Transaction/
│   ├── Account_Transaction
│   ├── Transaction_Entry
│   └── Transaction_Number_Sequence
│
├── 07_Ledger/
│   ├── Ledger
│   └── Ledger_Entry
│
├── 08_Security/
│
├── 09_Audit/
│   ├── Customer_Audit
│   └── Audit objects
│
├── 10_Indexes/
│   ├── 001_Customer_Indexes.sql
│   ├── 002_Account_Indexes.sql
│   ├── 003_Transaction_Indexes.sql
│   ├── 004_Ledger_Indexes.sql
│   └── 005_Reporting_Indexes.sql
│
├── 11_Views/
│
├── 12_StoredProcedures/
│   └── Transaction/
│       ├── Transaction Number Sequence
│       ├── usp_Process_Deposit
│       ├── usp_Process_Withdrawal
│       ├── usp_Process_Transfer
│       └── usp_Reverse_Transaction
│
├── 13_Functions/
│   ├── 01_Scalar/
│   │   ├── 001_fn_Calculate_Age.sql
│   │   └── 002_fn_Calculate_Transaction_Fee.sql
│   │
│   └── 02_Table_Valued/
│       └── 003_fn_Get_Customer_Accounts.sql
│
├── 14_Triggers/
│   └── Customer/
│       └── 001_trg_Customer_Audit.sql
│
├── 15_TestData/
│
└── 16_Documentation/
    ├── Database_Requirements.md
    ├── Coding_Standards.md
    ├── Naming_Conventions.md
    ├── Data_Dictionary.md
    └── Architecture.md
```

> The exact filenames/subfolders can vary slightly depending on the
> final local organization. The structure above documents the
> architecture established during development.

------------------------------------------------------------------------

# 20. Usage Examples

## 20.1 Select customer data

``` sql
USE CoreBankingDB;
GO

SELECT
    Customer_ID,
    Customer_Number,
    First_Name,
    Last_Name,
    Email,
    Is_Active
FROM customer.Customer;
```

------------------------------------------------------------------------

## 20.2 Get customer age

``` sql
SELECT dbo.fn_Calculate_Age('2001-09-03') AS Age;
```

------------------------------------------------------------------------

## 20.3 Calculate a transaction fee

``` sql
SELECT dbo.fn_Calculate_Transaction_Fee
(
    'IMPS',
    5000.00
) AS Transaction_Fee;
```

------------------------------------------------------------------------

## 20.4 Get customer accounts

``` sql
SELECT *
FROM dbo.fn_Get_Customer_Accounts(1);
```

------------------------------------------------------------------------

## 20.5 View account transactions

``` sql
SELECT
    Transaction_ID,
    Transaction_Number,
    Account_ID,
    Amount,
    Transaction_Date
FROM banking.Account_Transaction
WHERE Account_ID = 1
ORDER BY Transaction_Date DESC;
```

------------------------------------------------------------------------

## 20.6 Process a transfer

The exact account IDs and channel values must exist in the local test
data.

Example pattern:

``` sql
EXEC banking.usp_Process_Transfer
    @Source_Account_ID = 1,
    @Destination_Account_ID = 2,
    @Amount = 10000.00,
    @Currency_ID = 1,
    @Channel_Code = 'INTERNET',
    @Description = N'Test transfer';
```

`INTERNET` is used because it was present as an active configured
channel during project testing; `ONLINE` was not a configured channel.

------------------------------------------------------------------------

## 20.7 Reverse a completed transaction

Example pattern:

``` sql
EXEC banking.usp_Reverse_Transaction
    @Original_Transaction_ID = 11;
```

The reversal concept is:

``` text
Original transaction
        ↓
REVERSED status

New REVERSAL transaction
        ↓
COMPLETED status
```

The original financial effect is counteracted rather than deleted.

------------------------------------------------------------------------

# 21. Testing Strategy

Testing was performed incrementally after creating major database
objects.

## Customer testing

Verify:

-   Customer insert
-   Unique customer number
-   Unique email
-   Unique mobile
-   Foreign-key relationships
-   DOB validation

## Account testing

Verify:

-   Customer-to-account relationship
-   Account type
-   Account status
-   Currency
-   Balance values

## Transaction testing

Verify:

-   Valid transaction types
-   Valid transaction statuses
-   Valid transaction channels
-   Valid amounts
-   Source/destination account validation
-   Debit/credit entries

## Stored procedure testing

Verify:

-   Deposit
-   Withdrawal
-   Transfer
-   Reversal
-   Successful commit
-   Error handling
-   Rollback behavior

## Function testing

Verify:

-   Age calculation
-   Fee calculation
-   Customer account retrieval

## Trigger testing

Verify:

-   INSERT audit
-   UPDATE audit
-   DELETE audit
-   Old/new values
-   Multi-row statement handling

## Index testing

Verify:

-   Index existence
-   Query patterns
-   Execution plans
-   Logical reads
-   Read/write trade-offs

------------------------------------------------------------------------

# 22. Known Issues and Limitations

This project is a **portfolio/learning implementation**, not a
production banking platform.

## 22.1 Simplified fee rules

Transaction-fee logic is simplified for demonstration.

Actual bank pricing can depend on:

-   Regulatory rules
-   Customer segment
-   Transaction amount
-   Channel
-   Time
-   Account/product
-   Tax
-   Bank policy

The function should therefore not be treated as a real bank-fee engine.

------------------------------------------------------------------------

## 22.2 Simplified security model

The project establishes the database structure and has a security module
planned/organized, but a production implementation would require
comprehensive:

-   Role-based access control
-   Least-privilege permissions
-   Encryption
-   Key management
-   Secret management
-   Network security
-   Monitoring
-   Authentication integration

------------------------------------------------------------------------

## 22.3 Audit coverage is selective

The initial customer audit implementation records selected customer
attributes.

A production audit architecture would normally need a more comprehensive
and standardized audit framework covering:

-   User identity
-   Application identity
-   Session/request ID
-   IP/device information where appropriate
-   Object/table
-   Primary key
-   Action
-   Old value
-   New value
-   Timestamp
-   Correlation ID

------------------------------------------------------------------------

## 22.4 No application/API layer

This project is database-focused.

There is no application service layer such as:

``` text
REST API
Web application
Mobile application
```

A production system would normally place controlled application/service
logic around the database.

------------------------------------------------------------------------

## 22.5 Concurrency and scale require further production testing

The stored procedures demonstrate transaction handling and locking
concepts, but production deployment at very high transaction volumes
would require:

-   Load testing
-   Deadlock analysis
-   Isolation-level analysis
-   Query tuning
-   Partitioning strategy
-   Archiving
-   High availability
-   Disaster recovery
-   Monitoring
-   Capacity planning

------------------------------------------------------------------------

## 22.6 Backup and disaster recovery are outside the project scope

A real banking database requires tested:

-   Full backups
-   Differential backups
-   Transaction-log backups
-   Point-in-time recovery
-   Disaster recovery
-   High availability
-   Recovery Time Objective (RTO)
-   Recovery Point Objective (RPO)

These were not implemented as part of the core learning project.

------------------------------------------------------------------------

## 22.7 Sensitive-data handling requires production controls

PAN and Aadhaar are stored in the customer model because they are part
of the learning schema, but a real deployment must apply appropriate
controls for:

-   Encryption
-   Masking
-   Access control
-   Retention
-   Auditing
-   Compliance
-   Data minimization

------------------------------------------------------------------------

# 23. Deployment Notes

For a local revival:

``` text
1. Start SQL Server.
2. Open SSMS.
3. Connect to the SQL Server instance.
4. Execute database creation.
5. Execute schemas.
6. Load reference data.
7. Create customer/account/transaction/ledger tables.
8. Load test data.
9. Create stored procedures.
10. Create functions.
11. Create audit objects.
12. Create triggers.
13. Create indexes.
14. Run validation queries.
```

For a production-like deployment, scripts should be versioned and
deployed through a controlled database migration process rather than
manually executing arbitrary scripts.

Recommended future tooling could include:

``` text
Database migration tool
CI/CD pipeline
Automated SQL testing
Execution-plan monitoring
Database monitoring
Backup automation
```

------------------------------------------------------------------------

# 24. Design Principles Demonstrated

The project follows several important database-engineering principles.

### Separation of concerns

``` text
Reference
Customer
Account
Transaction
Ledger
Audit
```

are separated into logical modules.

### Referential integrity

Foreign keys prevent invalid relationships.

### Domain integrity

Check constraints enforce valid values.

### Uniqueness

Unique constraints prevent duplicate business identifiers.

### Transaction integrity

Financial operations use database transactions.

### Traceability

Transactions and audit records preserve history.

### Reusability

Functions encapsulate reusable calculations and queries.

### Controlled automation

Triggers are used for audit-related automatic reactions rather than
hiding the core financial business logic.

### Performance awareness

Indexes are designed around query access patterns.

------------------------------------------------------------------------

# 25. Key Architecture

The overall data flow can be summarized as:

``` text
                         REFERENCE DATA
                              │
                              ▼
                        CUSTOMER
                              │
                              ▼
                           ACCOUNT
                              │
                              ▼
                    ACCOUNT_TRANSACTION
                              │
                              ▼
                     TRANSACTION_ENTRY
                              │
                              ▼
                           LEDGER
                              │
                              ▼
                       LEDGER_ENTRY
```

Supporting layers:

``` text
Customer
   ├── Address
   ├── Document
   ├── Nominee
   ├── Employment
   └── Risk Profile

Database Changes
   ↓
Triggers
   ↓
Audit
```

Programmability:

``` text
Stored Procedures
       ↓
Business Operations

Functions
       ↓
Reusable Calculations / Queries

Triggers
       ↓
Automatic Audit Reactions
```

Performance:

``` text
Application Query
       ↓
Indexes
       ↓
Efficient Data Access
```

------------------------------------------------------------------------

# 26. Core Banking Transaction Model

The most important financial design demonstrated by this project is:

``` text
                    TRANSACTION
                         │
              ┌──────────┴──────────┐
              ▼                     ▼
       Transaction Entry      Transaction Entry
              │                     │
              ▼                     ▼
          Debit Entry          Credit Entry
              │                     │
              └──────────┬──────────┘
                         ▼
                       Ledger
                         │
                         ▼
                   Ledger Entry
```

For a ₹10,000 transfer:

``` text
Source Account
      │
      └── DEBIT ₹10,000
                │
                ▼
          Transfer Transaction
                │
                ▼
Destination Account
      │
      └── CREDIT ₹10,000
```

This demonstrates the basic accounting principle that financial movement
should remain balanced.

------------------------------------------------------------------------

# 27. Final Learning Outcomes

By completing this project, the following SQL
Server/database-engineering skills were practiced:

-   Relational database design
-   Normalized schema design
-   Reference/master-data modeling
-   Primary and foreign keys
-   Unique constraints
-   Check constraints
-   Default constraints
-   Identity columns
-   SQL Server sequences
-   Joins
-   Stored procedures
-   Functions
-   Table-valued functions
-   Triggers
-   Audit design
-   Database transactions
-   Error handling
-   Locking
-   Debit/credit modeling
-   Ledger modeling
-   Reversal processing
-   Index design
-   Composite indexes
-   Query-driven performance optimization
-   Enterprise SQL project organization

------------------------------------------------------------------------

# 28. Final Project Checklist

``` text
[✓] Database created
[✓] Schemas organized
[✓] Reference data designed
[✓] Customer master created
[✓] Customer address created
[✓] Customer document created
[✓] Customer nominee created
[✓] Customer employment created
[✓] Customer risk profile created
[✓] Account module created
[✓] Transaction module created
[✓] Transaction status implemented
[✓] Transaction channel implemented
[✓] Transaction sequence implemented
[✓] Transaction entries implemented
[✓] Ledger implemented
[✓] Ledger entries implemented
[✓] Deposit procedure implemented
[✓] Withdrawal procedure implemented
[✓] Transfer procedure implemented
[✓] Reversal procedure implemented
[✓] Scalar functions implemented
[✓] Table-valued function implemented
[✓] Customer audit table implemented
[✓] Customer audit trigger implemented
[✓] Indexing concepts implemented
[✓] Test transactions executed
[✓] Validation/debugging performed
[✓] Project structure documented
[✓] Final README documented
```

------------------------------------------------------------------------

# 29. Project Closure

## Status: COMPLETED / FINALIZED

This project is considered **finalized as a learning and portfolio
database implementation**.

The database now demonstrates an end-to-end core banking data model
covering:

``` text
Customer
   ↓
Account
   ↓
Transaction
   ↓
Transaction Entry
   ↓
Ledger
   ↓
Ledger Entry
```

with supporting:

``` text
Reference Data
Functions
Stored Procedures
Triggers
Audit
Indexes
Testing
Documentation
```

The project successfully progressed from basic relational database
design to more advanced SQL Server concepts such as transactional stored
procedures, double-entry accounting, reversals, reusable functions,
audit triggers, concurrency-aware processing, and query-oriented
indexing.

### Final principle

> **The objective of this project was not simply to create tables. It
> was to understand how a database can enforce data integrity, process
> financial operations safely, preserve history, support reusable
> business logic, and remain maintainable as the system grows.**

This repository can now serve as a reference project for SQL Server,
database engineering, data engineering, and backend/database interview
preparation.

------------------------------------------------------------------------

## Final Deliverable

**Project:** Enterprise Core Banking Database

**Database:** `CoreBankingDB`

**Primary Technology:** Microsoft SQL Server / T-SQL

**Development Tools:** SSMS, VS Code, Git

**Status:** **COMPLETED / FINALIZED**
