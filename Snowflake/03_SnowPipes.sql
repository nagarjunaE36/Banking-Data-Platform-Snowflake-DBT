USE DATABASE BANKING_WH;
USE SCHEMA RAW;

-- 1. Customers Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_customers AUTO_INGEST = TRUE AS
COPY INTO raw_customers
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/customers/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 2. Accounts Pipe (9 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_accounts AUTO_INGEST = TRUE AS
COPY INTO raw_accounts
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/accounts/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 3. Transactions Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_transactions AUTO_INGEST = TRUE AS
COPY INTO raw_transactions
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/transactions/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 4. ATM Transactions Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_atm_transactions AUTO_INGEST = TRUE AS
COPY INTO raw_atm_transactions
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/atm_transactions/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 5. Branches Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_branches AUTO_INGEST = TRUE AS
COPY INTO raw_branches
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/branches/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 6. Credit Cards Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_credit_cards AUTO_INGEST = TRUE AS
COPY INTO raw_credit_cards
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/credit_cards/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 7. Employees Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_employees AUTO_INGEST = TRUE AS
COPY INTO raw_employees
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/employees/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 8. Fraud Alerts Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_fraud_alerts AUTO_INGEST = TRUE AS
COPY INTO raw_fraud_alerts
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/fraud_alerts/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 9. KYC Documents Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_kyc_documents AUTO_INGEST = TRUE AS
COPY INTO raw_kyc_documents
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/kyc_documents/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

-- 10. Loans Pipe (10 source columns + 2 audit columns)
CREATE OR REPLACE PIPE pipe_raw_loans AUTO_INGEST = TRUE AS
COPY INTO raw_loans
FROM (
  SELECT $1, $2, $3, $4, $5, $6, $7, $8, $9, $10, METADATA$FILENAME, CURRENT_TIMESTAMP()
  FROM @banking_s3_stage/loans/
)
FILE_FORMAT = (FORMAT_NAME = banking_csv_format);

SHOW PIPES IN SCHEMA BANKING_WH.RAW;
