/*
  05_revenue_forecasting.sql

  PURPOSE
    Aggregate revenue by date and region, train a Snowflake ML Forecast model,
    and request a 30-day forecast.

  REQUIREMENTS
    - Your Snowflake account/edition and role must have access to Snowflake ML
      Forecast and its required privileges/packages.
    - RETAIL_TABLE must contain ORDER_DATE, REGION and SALES.
    - Validate the FORECAST syntax against the Snowflake ML version enabled in
      your account before running in production.
*/

USE DATABASE RETAIL_DB;
USE SCHEMA RETAIL;

CREATE OR REPLACE TABLE DAILY_REGION_REVENUE AS
SELECT
    ORDER_DATE,
    REGION,
    SUM(SALES) AS REVENUE
FROM RETAIL_TABLE
WHERE ORDER_DATE IS NOT NULL
  AND REGION IS NOT NULL
GROUP BY ORDER_DATE, REGION
ORDER BY ORDER_DATE, REGION;

SELECT *
FROM DAILY_REGION_REVENUE
ORDER BY ORDER_DATE DESC
LIMIT 20;

-- Train a daily time-series forecast for each REGION.
CREATE OR REPLACE SNOWFLAKE.ML.FORECAST RETAIL_REVENUE_FORECAST (
    INPUT_DATA => SYSTEM$REFERENCE('TABLE', 'DAILY_REGION_REVENUE'),
    SERIES_COLNAME => 'REGION',
    TIMESTAMP_COLNAME => 'ORDER_DATE',
    TARGET_COLNAME => 'REVENUE',
    CONFIG_OBJECT => OBJECT_CONSTRUCT('frequency', '1 day')
);

-- Generate and display a 30-day forecast for every REGION series.
SELECT *
FROM TABLE(RETAIL_REVENUE_FORECAST!FORECAST(
    FORECASTING_PERIODS => 30
));

-- Optional model diagnostics.
CALL RETAIL_REVENUE_FORECAST!SHOW_EVALUATION_METRICS();
CALL RETAIL_REVENUE_FORECAST!SHOW_TRAINING_LOGS();
