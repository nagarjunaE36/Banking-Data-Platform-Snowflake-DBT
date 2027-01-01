# Core Banking Data Platform (AWS S3 + Snowflake + dbt Core)

An end-to-end, production-style core banking analytics platform built with **AWS S3**, **Snowflake**, and **dbt Core**. The pipeline follows a **Medallion Architecture** (`RAW` → `SILVER` → `GOLD`) with **SCD Type 2** historical tracking, **Star Schema** dimensional modeling, **BI reporting marts**, and an automated **Data Quality Quarantine** layer.

---

## Architecture Overview

```mermaid
flowchart LR
    S3[(AWS S3<br/>banking-wh-s3)] -->|Ingest| RAW[(Snowflake RAW)]
    RAW -->|Incremental Merge<br/>+ Deduplication| SILVER[(Snowflake SILVER<br/>10 Staging Models)]
    SILVER -->|SCD Type 2<br/>check_cols='all'| SNAP[(Snowflake SNAPSHOTS<br/>3 Snapshots)]
    SILVER --> GOLD[(Snowflake GOLD<br/>7 Dims · 4 Facts · 3 Marts)]
    SNAP --> GOLD
    SILVER -.->|store_failures: true| QUAR[(Snowflake QUARANTINE<br/>91 Data Tests)]
    GOLD -.->|store_failures: true| QUAR
```

---

## Tech Stack

| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Cloud Storage** | AWS S3 (`banking-wh-s3`) | Raw banking dataset landing zone |
| **Data Warehouse** | Snowflake (`BANKING_WH`) | Cloud compute & Medallion schema storage |
| **Transformation** | dbt Core (`dbt-snowflake`) | Modular SQL models, snapshots, testing & lineage |
| **Version Control** | Git & GitHub | Source control & project documentation |

---

## Data Architecture & Modeling

### 1. Silver Layer (`BANKING_WH.SILVER`)
* **10 Incremental Staging Models** configured with `materialized='incremental'` and `incremental_strategy='merge'`.
* Handles source deduplication using `QUALIFY ROW_NUMBER()` and standardizes data types, naming conventions, and ingestion metadata (`_ingested_at`).

### 2. Historical Tracking (`BANKING_WH.SNAPSHOTS`)
* **3 SCD Type 2 Snapshots** (`snap_customers`, `snap_accounts`, `snap_loans`) using dbt's `check` strategy (`check_cols='all'`).
* Automatically maintains `dbt_valid_from` and `dbt_valid_to` timestamps for point-in-time auditing.

### 3. Gold Layer (`BANKING_WH.GOLD`)
Materialized as physical tables organized into a **Star Schema** and **Reporting Marts**:

* **Dimensions (7):** `dim_customers`, `dim_accounts`, `dim_branches`, `dim_employees`, `dim_credit_cards`, `dim_kyc_documents`, `dim_date` (generated calendar dimension `2020–2030`).
* **Facts (4):** `fact_transactions`, `fact_atm_transactions`, `fact_loans`, `fact_fraud_alerts` — linked via surrogate keys (`customer_sk`, `account_sk`) and `date_key` (`YYYYMMDD`).
* **Business Reporting Marts (3):**
  * `mart_customer_360` — Single-row customer profile aggregating accounts, transaction volume, ATM activity, loans, and fraud alerts.
  * `mart_branch_performance` — Branch-level KPIs across active customers, transaction volume, loans, and flagged fraud.
  * `mart_fraud_summary` — Fraud breakdown by branch, alert type, and status.

---

## Data Quality & Quarantine (`BANKING_WH.QUARANTINE`)

Configured globally in `dbt_project.yml` with `+store_failures: true` and `+schema: QUARANTINE`:
* **Generic Schema Tests:** Primary key uniqueness, `not_null`, accepted values, and fact-to-dimension referential integrity (`relationships`).
* **Custom Singular Tests (`tests/`):** Enforces banking business rules such as non-negative financial amounts, no future-dated transactions, and financial volume reconciliation between `fact_transactions` and `mart_customer_360`.
* **Non-Blocking Warnings:** Missing contact fields (`not_null_stg_customers_email`: 18 rows, `not_null_stg_customers_phone`: 14 rows) are configured as warnings—isolating bad records into `BANKING_WH.QUARANTINE` for remediation without blocking downstream Gold builds.

---

## Project Structure

```text
Banking_DBT_Snowflake/
├── .gitignore
├── README.md
└── banking_de/
    ├── dbt_project.yml
    ├── models/
    │   ├── sources/
    │   ├── staging/                # 10 incremental SILVER models + banking_schema.yml
    │   └── marts/
    │       ├── gold_schema.yml     # 39 Gold star-schema tests
    │       ├── dimension/          # 7 dim_* tables
    │       ├── fact/               # 4 fact_* tables
    │       └── reporting/          # 3 mart_* BI tables
    ├── snapshots/                  # 3 SCD Type 2 snapshots
    └── tests/                      # Custom singular business-rule tests
```

---

## Verified Pipeline Execution

Full end-to-end execution via `dbt build`:

```text
Finished running 10 incremental models, 3 snapshots, 14 table models, 91 data tests in 36.67s.
Completed with 2 warnings (isolated to BANKING_WH.QUARANTINE).
Done. PASS=116 WARN=2 ERROR=0 SKIP=0 NO-OP=0 REUSED=0 TOTAL=118
```

---

## How to Run Locally

1. **Clone the repository**
   ```bash
   git clone [https://github.com/nagarjunaE36/Banking-Data-Platform-Snowflake-DBT.git](https://github.com/nagarjunaE36/Banking-Data-Platform-Snowflake-DBT.git)
   cd Banking_DBT_Snowflake/banking_de
   ```

2. **Configure Snowflake credentials**
   Set up your local `~/.dbt/profiles.yml` with the `banking_de` profile pointing to your Snowflake account and `BANKING_WH` database.

3. **Run the full pipeline**
   ```bash
   dbt build
   ```

4. **Generate & view interactive lineage documentation**
   ```bash
   dbt docs generate
   dbt docs serve
   ```
