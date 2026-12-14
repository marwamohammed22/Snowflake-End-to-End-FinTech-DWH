USE SCHEMA FINTECH_DWH.BRONZE;

CREATE OR REPLACE TABLE RAW_CUSTOMERS (
    customer_id STRING, full_name STRING, email STRING, 
    phone STRING, city STRING, signup_date STRING, tier STRING
);

CREATE OR REPLACE TABLE RAW_PRODUCTS (
    product_id STRING, product_name STRING, category STRING, 
    unit_cost NUMBER(10,2), unit_price NUMBER(10,2)
);

CREATE OR REPLACE TABLE RAW_TRANSACTIONS (
    txn_id STRING, customer_id STRING, product_id STRING, 
    quantity INT, txn_date TIMESTAMP, payment_method STRING, status STRING
);
