# 🛒 Retail Sales Data Engineering & Analytics Pipeline

An end-to-end retail sales data engineering and analytics project built using **Snowflake, SQL, Python, Streamlit, Plotly, and Snowflake Cortex AI**.

This project demonstrates how raw retail sales data can be ingested, transformed, incrementally processed, visualized, and analyzed using AI-powered capabilities.

## 🌐 Project Links

- **Live Project Website:** [Explore Project](https://app.netlify.com/projects/project-pdf-images/overview)
- **GitHub Repository:** [View Source Repository](https://github.com/manikbharath23/snowflake-project)

---

## 📌 Project Overview

The objective of this project is to build an end-to-end retail sales data pipeline using Snowflake.

The pipeline transforms raw retail transactions into structured, analytics-ready data and provides meaningful business insights through interactive dashboards and a Retail Sales Insights Copilot.

### 📊 Project Highlights

| Metric | Result |
|---|---:|
| Source records loaded | 9,995 |
| SQL User-Defined Functions | 6 |
| Repeat customers identified | 781 |
| Revenue forecasting horizon | 30 days |
| Architecture layers | 5 |

## 🏗️ Project Architecture

The project consists of five major layers:

### 1️⃣ Data Ingestion Layer

- Configured Snowflake Warehouse, Database, and Schema.
- Created CSV File Format.
- Created Snowflake Internal Stage for raw data storage.
- Uploaded source retail sales CSV files.
- Created `STG_ORDERS` staging table.
- Loaded data using the `COPY INTO` command.
- Verified data loading using Snowflake Load History.

### 2️⃣ Data Transformation Layer

- Created SQL User-Defined Functions (UDFs).
- Extracted Order Year.
- Calculated Days to Ship.
- Standardized Customer ID, Order ID, and Product ID.
- Calculated Sales using Price × Quantity.
- Created `RETAIL_TABLE` as the final target table.
- Transformed raw data into analytics-ready records.

### 3️⃣ Incremental Data Processing Layer

- Created `STG_ORDERS_STREAM` to capture data changes.
- Implemented automated processing using Snowflake Tasks.
- Used `MERGE` to insert new records and update existing records.
- Configured scheduled task execution.
- Tested INSERT, UPDATE, and DELETE scenarios.

### 4️⃣ Data Visualization Layer

Developed interactive retail sales analytics using Streamlit in Snowflake and Plotly.

**Key Visualizations:**

- Revenue and Discount KPIs.
- Top-performing product categories.
- Top 20 cities by total sales.
- Shipping mode and delivery time analysis.
- Yearly sales trends across customer segments.
- Average Order Value comparison.
- Repeat Customer analysis.
- Product performance analysis using Scatter Plot.

**Interactive Filters:**

- Region
- Category
- Order Date Range

### 5️⃣ AI/ML & Generative AI Layer

Developed a Retail Sales Insights Copilot using Snowflake Cortex capabilities.

| Feature | Implementation |
|---|---|
| Semantic View | Business-friendly representation of retail data |
| Cortex LLM | Natural-language sales summaries |
| Cortex Analyst | Natural-language business queries |
| Cortex Search | Discount and shipping policy search |
| Cortex Agents | Combines sales analysis and policy search |
| Snowflake ML Forecast | 30-day revenue forecasting |
| Streamlit | Interactive Copilot interface |

---

## 🛠️ Technologies & Tools Used

| Category | Technologies |
|---|---|
| Cloud Data Warehouse | Snowflake |
| Programming Language | Python |
| Query Language | SQL |
| Visualization | Streamlit, Plotly |
| Data Ingestion | Snowflake Stages, File Formats, COPY INTO |
| Data Transformation | SQL, User-Defined Functions |
| Incremental Processing | Streams, Tasks, MERGE |
| Generative AI | Snowflake Cortex LLM |
| AI Analytics | Cortex Analyst |
| AI Search | Cortex Search |
| AI Agents | Cortex Agents |
| Machine Learning | Snowflake ML Forecast |

## 🎯 Key Outcomes

- Successfully ingested 9,995 source records with zero loading errors.
- Transformed raw retail data into structured, analytics-ready records.
- Implemented incremental data processing using Snowflake Streams and Tasks.
- Developed interactive retail sales dashboards.
- Integrated Snowflake Cortex capabilities for AI-powered business insights.
- Implemented machine learning-based revenue forecasting.

## 📂 Project Documentation

The complete project implementation is documented through screenshots covering all five layers.

📄 **[View Complete Project Documentation (PDF)](./PROJECT.pdf)**

🌐 **[Explore the Live Project Website](https://project-pdf-images.netlify.app/)**

## 👨‍💻 Project Information

| Details | Description |
|---|---|
| Project Name | Retail Sales Data Engineering & Analytics Pipeline |
| Domain | Data Engineering, Data Analytics & Generative AI |
| Platform | Snowflake |
| Project Type | Training Capstone Project |

## 📚 Key Learning Outcomes

- Understanding end-to-end data engineering workflows.
- Practical experience with Snowflake data ingestion and transformation.
- Working with incremental data processing concepts.
- Developing interactive analytics dashboards.
- Exploring Generative AI and Cortex-powered analytics.
- Understanding the integration of data engineering, analytics, and AI.

---

⭐ If you find this project interesting, feel free to explore the documentation and share your feedback.

**Technologies:** Snowflake | SQL | Python | Streamlit | Plotly | Generative AI
