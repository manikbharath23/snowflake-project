# SQL scripts – Retail Sales Data Engineering & Analytics Pipeline

These files are a **starter SQL package reconstructed from the public project README and project walkthrough**. The published pages show the five-layer workflow and selected SQL snippets, but they do not publish the complete original SQL source or the full source CSV schema. Therefore, the scripts below are not represented as a verbatim export of the original training project.

## Files

1. `sql/00_environment_setup.sql` – database, schema and session context.
2. `sql/01_ingestion.sql` – CSV file format, internal stage, staging table and `COPY INTO`.
3. `sql/02_transformation.sql` – SQL UDFs, `RETAIL_TABLE` and initial transformation load.
4. `sql/03_incremental_processing.sql` – stream, task and `MERGE` for incremental changes.
5. `sql/04_analytics_queries.sql` – dashboard queries for KPIs, category/city sales, shipping, trends and repeat customers.
6. `sql/05_revenue_forecasting.sql` – daily region revenue aggregation and Snowflake ML Forecast example.

## Before running

- Confirm the actual database and warehouse names. The scripts use `RETAIL_DB`, `RETAIL`, and `BISON03_WH` as example names; the public project walkthrough names the `RETAIL` schema and uses `BISON03_WH` in its task example, but does not reveal the database name.
- Confirm that the CSV fields and their order match the `STG_ORDERS` definition in `01_ingestion.sql`. In particular, these examples assume `PRICE` and `QUANTITY` are present and derive `SALES = PRICE * QUANTITY`.
- If your source CSV already has a `SALES` column instead of `PRICE`, revise the staging table, transformation function and load accordingly.
- The incremental `MERGE` uses `ORDER_ID + PRODUCT_ID` as the match key, which is appropriate when an order can contain multiple products. Use the actual unique business key from your dataset.
- The analytics file includes an example static filter query; replace the sample filter values with the selections made in your Streamlit app.
- Snowflake ML Forecast availability and privileges vary by account. Check the model syntax and required privileges in your Snowflake environment.
- Only publish SQL and data that your training provider permits you to share. Remove credentials, account identifiers, private paths and restricted data.

## Suggested repository layout

```text
snowflake-project/
├── README.md
├── PROJECT.pdf
├── README_SQL_NOTES.md
└── sql/
    ├── 00_environment_setup.sql
    ├── 01_ingestion.sql
    ├── 02_transformation.sql
    ├── 03_incremental_processing.sql
    ├── 04_analytics_queries.sql
    └── 05_revenue_forecasting.sql
```
