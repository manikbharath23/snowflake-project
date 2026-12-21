🛒 Retail Sales Data Engineering & Analytics Pipeline

</p>📌 Project Overview

This project focuses on building an end-to-end Retail Sales Data Engineering & Analytics Pipeline using Snowflake.

It covers data ingestion, transformation, incremental processing, interactive visualization, and AI-powered sales analysis.

The pipeline transforms raw retail sales transactions into structured, analytics-ready data and provides business insights through interactive dashboards and a Retail Sales Insights Copilot.

🛠️ Technologies & Tools Used

Category| Technologies
☁️ Cloud Data Warehouse| Snowflake
💻 Programming Language| Python
🗄️ Query Language| SQL
📊 Visualization| Streamlit, Plotly, Altair
🔄 Data Ingestion| Snowflake Stages, File Formats, COPY INTO
⚙️ Data Transformation| SQL, User-Defined Functions (UDFs)
♻️ Incremental Processing| Streams, Tasks, MERGE
🤖 Generative AI| Snowflake Cortex LLM
🧠 AI Analytics| Cortex Analyst
🔎 AI Search| Cortex Search
🤝 AI Agents| Cortex Agents
✨ SQL Assistance| Snowflake CoCo (Cortex Code)
📈 Machine Learning| Revenue Forecasting

🏗️ Project Architecture

The project consists of five major layers:

1️⃣ Data Ingestion Layer

- Configured Snowflake Warehouse, Database, and Schema.
- Created CSV File Format.
- Created Snowflake Internal Stage for raw data storage.
- Uploaded source retail sales CSV files.
- Created STG_ORDERS staging table.
- Loaded data using the COPY INTO command.
- Verified successful ingestion using Snowflake Load History.

2️⃣ Data Transformation Layer

- Created SQL User-Defined Functions (UDFs).
- Extracted Order Year.
- Calculated Days to Ship.
- Standardized Customer ID, Order ID, and Product ID.
- Calculated Sales using Price × Quantity.
- Created RETAIL_TABLE as the final target table.
- Applied transformations to generate analytics-ready data.

3️⃣ Incremental Data Processing Layer

- Created STG_ORDERS_STREAM to capture data changes.
- Created automated processing using Snowflake Tasks.
- Used MERGE to insert new records and update existing records.
- Enabled scheduled task execution.
- Tested INSERT, UPDATE, and DELETE scenarios.

4️⃣ Data Visualization Layer

Developed interactive sales analytics using Streamlit in Snowflake.

📊 Key Visualizations:

- 💰 Revenue and Discount KPIs.
- 🏆 Top-performing product categories.
- 🌍 City-wise sales performance using Plotly Heatmap.
- 🚚 Shipping mode and delivery time analysis.
- 📈 Yearly sales trends across customer segments.
- 📊 Average order value comparison.
- 👥 Repeat customer analysis.
- 🔍 Product performance using Scatter Plot.

🎛️ Interactive Filters:

- Region
- Category
- Order Date Range

5️⃣ AI/ML & Generative AI Layer

Developed a Retail Sales Insights Copilot using Snowflake Cortex capabilities.

Feature| Implementation
🧩 Semantic View| Business-friendly representation of retail data
🤖 Cortex LLM| Natural-language sales summaries
💬 Cortex Analyst| Natural-language business queries
📈 ML Forecasting| Future revenue forecasting
🔎 Cortex Search| Discount and shipping policy search
🧠 Cortex Agents| Combines sales analysis and policy search
✨ Snowflake CoCo| SQL generation and validation
🖥️ Streamlit| Interactive Copilot interface

🎯 Key Outcomes

- ✅ Successfully ingested 9,995 source records with zero loading errors.
- ✅ Transformed raw retail data into structured, analytics-ready records.
- ✅ Implemented incremental data processing using Streams and Tasks.
- ✅ Developed interactive sales visualizations.
- ✅ Integrated Snowflake Cortex AI capabilities for business insights.
- ✅ Implemented machine learning-based revenue forecasting.

📂 Project Documentation

The "documentation/PROJECT.pdf" file contains screenshots of the project implementation, including:

- Data ingestion and transformation steps.
- Incremental processing implementation.
- Streamlit visualizations.
- Snowflake Cortex AI/ML implementation.

👨‍💻 Project Information

Project: Retail Sales Data Engineering & Analytics Pipeline

Domain: Data Engineering, Data Analytics & Generative AI

Platform: Snowflake

Project Type: Capstone Project

---

<p align="center">
  ⭐ If you find this project interesting, consider giving it a star!
</p>
