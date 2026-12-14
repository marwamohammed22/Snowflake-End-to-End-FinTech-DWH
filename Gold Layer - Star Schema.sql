USE SCHEMA FINTECH_DWH.GOLD;


CREATE OR REPLACE VIEW DIM_CUSTOMERS AS
SELECT customer_id, full_name, email, phone, city, signup_date, tier
FROM FINTECH_DWH.SILVER.CLEAN_CUSTOMERS;


CREATE OR REPLACE VIEW DIM_PRODUCTS AS
SELECT product_id, product_name, category, unit_cost, unit_price,
       (unit_price - unit_cost) AS profit_margin
FROM FINTECH_DWH.BRONZE.RAW_PRODUCTS;

-- (Fact Table)
CREATE OR REPLACE TABLE FACT_SALES AS
SELECT 
    t.txn_id,
    t.txn_date,
    DATE(t.txn_date) AS sales_date,
    t.customer_id,
    t.product_id,
    t.payment_method,
    t.quantity,
    p.unit_price,
    (t.quantity * p.unit_price) AS total_revenue,
    (t.quantity * (p.unit_price - p.unit_cost)) AS net_profit
FROM FINTECH_DWH.SILVER.CLEAN_TRANSACTIONS t
JOIN FINTECH_DWH.BRONZE.RAW_PRODUCTS p ON t.product_id = p.product_id;
