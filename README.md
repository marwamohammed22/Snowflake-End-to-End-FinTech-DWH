❄️ End-to-End FinTech & E-Commerce Data Warehouse on Snowflake


Project Overview

This project demonstrates the design and implementation of a scalable, secure cloud data warehouse using Snowflake. Following the Medallion Architecture (Bronze, Silver, Gold), the pipeline ingests raw e-commerce and payment data, enforces data quality and cleansing rules, models a Star Schema, tracks incremental changes via Streams, and protects sensitive customer information using Dynamic Data Masking.

Architecture & Data Flow

1. Compute Layer: Configured an auto-suspending Virtual Warehouse (FINTECH_WH) to optimize credit consumption.
2. Bronze Layer (FINTECH_DWH.BRONZE): Stores raw ingested data (RAW_CUSTOMERS, RAW_PRODUCTS, RAW_TRANSACTIONS) directly from source CSV files.
3. Silver Layer (FINTECH_DWH.SILVER): Cleansed and standardized tables (CLEAN_CUSTOMERS, CLEAN_TRANSACTIONS):
	• Removed duplicate customer records.
	• Standardized casing (INITCAP, UPPER, LOWER) and trimmed whitespace.
	• Handled missing email values using COALESCE.
	• Filtered out cancelled/failed orders and negative quantities.
	• Implemented a Snowflake Stream (STR_RAW_TXNS) for Change Data Capture (CDC).
4. Gold Layer (FINTECH_DWH.GOLD): Business-ready dimensional model (Star Schema):
	• DIM_CUSTOMERS & DIM_PRODUCTS (Dimension Views with calculated profit margins).
	• FACT_SALES (Fact Table calculating total revenue and net profit per transaction).
5. Data Governance & Security:
	• Implemented Column-Level Security via a MASKING POLICY (PHONE_MASK) to obfuscate customer phone numbers for non-admin roles.

Tech Stack & Snowflake Features Used

• Platform: Snowflake Cloud Data Platform (Enterprise Edition)
• Language: Snowflake SQL
• Key Features: Medallion Architecture, Star Schema Modeling, Snowflake Streams (CDC), Dynamic Data Masking (DDM), Window Functions (RANK), Virtual Warehouses (Auto-Suspend/Resume).

Repository Structure

• 01_infrastructure_and_bronze.sql – Warehouse, Database, Schemas, and Raw Tables setup.
• 02_silver_cleaning_and_cdc.sql – Data cleansing transformations and CDC Stream creation.
• 03_gold_star_schema.sql – Dimensional modeling (Fact & Dimension tables/views).
• 04_data_governance_masking.sql – Dynamic Data Masking policy implementation.
• 05_analytical_queries.sql – Business intelligence queries using Window Functions and KPIs.
