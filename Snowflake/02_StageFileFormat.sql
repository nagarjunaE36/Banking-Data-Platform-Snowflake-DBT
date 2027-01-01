USE DATABASE BANKING_WH;
USE SCHEMA RAW;

-- 1. Reusable CSV File Format
CREATE OR REPLACE FILE FORMAT banking_csv_format
  TYPE = 'CSV'
  FIELD_DELIMITER = ','
  SKIP_HEADER = 1
  EMPTY_FIELD_AS_NULL = TRUE
  NULL_IF = ('', 'NULL', 'null', 'nan', 'NaN')
  FIELD_OPTIONALLY_ENCLOSED_BY = '"'
  TRIM_SPACE = TRUE;

-- 2. External Stage using AWS Credentials directly
CREATE OR REPLACE STAGE banking_s3_stage
  URL = 's3://banking-wh-s3/raw/'
  CREDENTIALS = (
    AWS_KEY_ID = '******************************'
    AWS_SECRET_KEY = '**************************'
  )
  FILE_FORMAT = banking_csv_format;

-- 3. Verify Snowflake can read your S3 bucket
LIST @banking_s3_stage;
