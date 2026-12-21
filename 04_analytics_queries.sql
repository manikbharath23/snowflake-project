/*
  04_analytics_queries.sql

  PURPOSE
    Example SQL datasets for the Streamlit / Plotly retail analytics dashboard.
    These queries are aligned with the visualisations described in the public
    project walkthrough. Run after RETAIL_TABLE has been populated.
*/

USE DATABASE RETAIL_DB;
USE SCHEMA RETAIL;

-- 1. KPI cards: total revenue, average discount, and order count.
SELECT
    SUM(SALES) AS TOTAL_REVENUE,
    AVG(DISCOUNT) AS AVERAGE_DISCOUNT,
    COUNT(DISTINCT ORDER_ID) AS TOTAL_ORDERS
FROM RETAIL_TABLE;

-- 2. Revenue by product category.
SELECT CATEGORY,
       SUM(SALES) AS TOTAL_SALES
FROM RETAIL_TABLE
GROUP BY CATEGORY
ORDER BY TOTAL_SALES DESC;

-- 3. Top 20 cities by sales (bar chart).
SELECT CITY,
       SUM(SALES) AS TOTAL_SALES
FROM RETAIL_TABLE
GROUP BY CITY
ORDER BY TOTAL_SALES DESC
LIMIT 20;

-- 4. Average delivery time by shipping mode.
SELECT SHIP_MODE,
       AVG(DAYS_TO_SHIP) AS AVG_DAYS_TO_SHIP,
       COUNT(*) AS ORDER_LINES
FROM RETAIL_TABLE
GROUP BY SHIP_MODE
ORDER BY AVG_DAYS_TO_SHIP;

-- 5. Yearly sales trend by customer segment.
SELECT ORDER_YEAR,
       SEGMENT,
       SUM(SALES) AS TOTAL_SALES
FROM RETAIL_TABLE
GROUP BY ORDER_YEAR, SEGMENT
ORDER BY ORDER_YEAR, SEGMENT;

-- 6. Average order value by segment.
WITH ORDER_TOTALS AS (
    SELECT ORDER_ID,
           SEGMENT,
           SUM(SALES) AS ORDER_VALUE
    FROM RETAIL_TABLE
    GROUP BY ORDER_ID, SEGMENT
)
SELECT SEGMENT,
       AVG(ORDER_VALUE) AS AVERAGE_ORDER_VALUE,
       COUNT(*) AS ORDER_COUNT
FROM ORDER_TOTALS
GROUP BY SEGMENT
ORDER BY AVERAGE_ORDER_VALUE DESC;

-- 7. Repeat-customer analysis: customers with more than one distinct order.
WITH CUSTOMER_ORDERS AS (
    SELECT CUSTOMER_ID,
           COUNT(DISTINCT ORDER_ID) AS ORDER_COUNT
    FROM RETAIL_TABLE
    GROUP BY CUSTOMER_ID
)
SELECT COUNT_IF(ORDER_COUNT > 1) AS REPEAT_CUSTOMERS,
       COUNT(*) AS TOTAL_CUSTOMERS
FROM CUSTOMER_ORDERS;

-- 8. Product-level order count vs sales (scatter plot input).
SELECT PRODUCT_ID,
       PRODUCT_NAME,
       COUNT(DISTINCT ORDER_ID) AS ORDER_COUNT,
       SUM(SALES) AS TOTAL_SALES
FROM RETAIL_TABLE
GROUP BY PRODUCT_ID, PRODUCT_NAME
ORDER BY TOTAL_SALES DESC;

-- 9. Example detail query for dashboard controls.
-- Replace the sample values with the selected Region, Category and date range
-- from your Streamlit interface.
SELECT *
FROM RETAIL_TABLE
WHERE REGION = 'East'
  AND CATEGORY = 'Technology'
  AND ORDER_DATE BETWEEN '2016-01-01' AND '2016-12-31';
