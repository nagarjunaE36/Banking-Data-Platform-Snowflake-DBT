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
