/*
  Retail Sales Data Engineering & Analytics Pipeline
  00_environment_setup.sql

  PURPOSE
    Create the project database/schema and set the Snowflake session context.

  NOTE
    The published project page identifies a RETAIL schema and a warehouse named
    BISON03_WH in its task example. RETAIL_DB is a suggested database name because
    the actual database name is not shown publicly. Change it if your account uses
    a different database. This script does not create a warehouse to avoid
    accidentally creating a billable compute resource.
*/

CREATE DATABASE IF NOT EXISTS RETAIL_DB;
CREATE SCHEMA IF NOT EXISTS RETAIL_DB.RETAIL;

USE DATABASE RETAIL_DB;
USE SCHEMA RETAIL;

-- Replace BISON03_WH if your actual project warehouse has a different name.
USE WAREHOUSE BISON03_WH;

-- Confirm the active project context.
SELECT CURRENT_WAREHOUSE() AS ACTIVE_WAREHOUSE,
       CURRENT_DATABASE()  AS ACTIVE_DATABASE,
       CURRENT_SCHEMA()    AS ACTIVE_SCHEMA;
