/*
  01_ingestion.sql

  PURPOSE
    Define the CSV format, internal stage and raw staging table, then load the
    retail CSV file into STG_ORDERS.

  ASSUMPTIONS TO VERIFY
    - The CSV header is skipped and dates are formatted as DD-MON-YY.
    - The source file has the columns listed below in the same order.
    - Numeric measures are PRICE, QUANTITY, DISCOUNT and PROFIT.
    - Upload the source CSV to @RETAIL_STAGE using Snowsight or SnowSQL before
      running COPY INTO.
*/

USE DATABASE RETAIL_DB;
USE SCHEMA RETAIL;

CREATE OR REPLACE FILE FORMAT RETAIL_CSV_FORMAT
    TYPE = CSV
    SKIP_HEADER = 1
    FIELD_DELIMITER = ','
    FIELD_OPTIONALLY_ENCLOSED_BY = '"'
    NULL_IF = ('NULL', 'null', '')
    EMPTY_FIELD_AS_NULL = TRUE
    DATE_FORMAT = 'DD-MON-YY';

CREATE OR REPLACE STAGE RETAIL_STAGE
    FILE_FORMAT = RETAIL_CSV_FORMAT;

CREATE OR REPLACE TABLE STG_ORDERS (
    ORDER_ID       VARCHAR(100),
    ORDER_DATE     DATE,
    SHIP_DATE      DATE,
    SHIP_MODE      VARCHAR(50),
    CUSTOMER_ID    VARCHAR(100),
    CUSTOMER_NAME  VARCHAR(200),
    SEGMENT        VARCHAR(100),
    COUNTRY        VARCHAR(100),
    CITY           VARCHAR(150),
    STATE          VARCHAR(150),
    POSTAL_CODE    VARCHAR(30),
    REGION         VARCHAR(100),
    PRODUCT_ID     VARCHAR(100),
    CATEGORY       VARCHAR(100),
    SUB_CATEGORY   VARCHAR(100),
    PRODUCT_NAME   VARCHAR(300),
    PRICE          NUMBER(18,2),
    QUANTITY       NUMBER(18,2),
    DISCOUNT       NUMBER(10,4),
    PROFIT         NUMBER(18,2)
);

-- Upload your CSV file to @RETAIL_STAGE before executing the COPY command.
-- Example SnowSQL command (run in SnowSQL, not in a normal SQL worksheet):
-- PUT file:///absolute/path/to/your_retail_file.csv @RETAIL_STAGE AUTO_COMPRESS=TRUE;

LIST @RETAIL_STAGE;

COPY INTO STG_ORDERS
FROM @RETAIL_STAGE
FILE_FORMAT = (FORMAT_NAME = RETAIL_CSV_FORMAT)
ON_ERROR = 'ABORT_STATEMENT';

-- Validate the load.
SELECT COUNT(*) AS LOADED_ROWS
FROM STG_ORDERS;

SELECT *
FROM STG_ORDERS
LIMIT 10;

-- Optional: inspect recent COPY load history for this table.
SELECT FILE_NAME, STATUS, ROW_COUNT, ROW_PARSED, ERROR_COUNT, LAST_LOAD_TIME
FROM TABLE(INFORMATION_SCHEMA.COPY_HISTORY(
    TABLE_NAME => 'STG_ORDERS',
    START_TIME => DATEADD('DAY', -7, CURRENT_TIMESTAMP())
))
ORDER BY LAST_LOAD_TIME DESC;
