-- 1. Create Database and Raw Schema
CREATE DATABASE IF NOT EXISTS BANKING_WH;
CREATE SCHEMA IF NOT EXISTS BANKING_WH.RAW;

USE DATABASE BANKING_WH;
USE SCHEMA RAW;

-- 2. Raw Customers (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_customers (
    customer_id       VARCHAR(50),
    name              VARCHAR(255),
    gender            VARCHAR(20),
    dob               VARCHAR(50),
    phone             VARCHAR(50),
    email             VARCHAR(255),
    city              VARCHAR(100),
    state             VARCHAR(100),
    kyc_status        VARCHAR(20),
    created_date      VARCHAR(50),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 3. Raw Accounts (9 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_accounts (
    account_id        VARCHAR(50),
    customer_id       VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 4. Raw Transactions (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_transactions (
    transaction_id    VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 5. Raw ATM Transactions (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_atm_transactions (
    atm_txn_id        VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 6. Raw Branches (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_branches (
    branch_id         VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),   -- Kept as VARCHAR due to DD-MM-YYYY format
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 7. Raw Credit Cards (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_credit_cards (
    card_id           VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 8. Raw Employees (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_employees (
    employee_id       VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 9. Raw Fraud Alerts (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_fraud_alerts (
    alert_id          VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 10. Raw KYC Documents (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_kyc_documents (
    document_id       VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

-- 11. Raw Loans (10 source columns + 2 audit columns)
CREATE OR REPLACE TABLE raw_loans (
    loan_id           VARCHAR(50),
    customer_id       VARCHAR(50),
    account_id        VARCHAR(50),
    amount            NUMBER(18, 2),
    status            VARCHAR(50),
    type              VARCHAR(50),
    date              VARCHAR(50),
    branch            VARCHAR(50),
    remarks           VARCHAR(255),
    flag              VARCHAR(10),
    _source_file_name VARCHAR(500),
    _ingested_at      TIMESTAMP_NTZ DEFAULT CURRENT_TIMESTAMP()
);

show tables;
