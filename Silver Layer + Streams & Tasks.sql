USE SCHEMA FINTECH_DWH.SILVER;

CREATE OR REPLACE TABLE CLEAN_CUSTOMERS (
    customer_id STRING PRIMARY KEY,
    full_name STRING,
    email STRING,
    phone STRING,
    city STRING,
    signup_date DATE,
    tier STRING,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP()
);

CREATE OR REPLACE TABLE CLEAN_TRANSACTIONS (
    txn_id STRING PRIMARY KEY,
    customer_id STRING,
    product_id STRING,
    quantity INT,
    txn_date TIMESTAMP,
    payment_method STRING,
    status STRING
);


CREATE OR REPLACE STREAM FINTECH_DWH.BRONZE.STR_RAW_TXNS 
ON TABLE FINTECH_DWH.BRONZE.RAW_TRANSACTIONS;


INSERT OVERWRITE INTO FINTECH_DWH.SILVER.CLEAN_CUSTOMERS
SELECT DISTINCT
    customer_id,
    INITCAP(TRIM(full_name)) AS full_name,
    COALESCE(LOWER(TRIM(email)), 'no_email@provided.com') AS email,
    phone,
    INITCAP(TRIM(city)) AS city,
    TRY_TO_DATE(signup_date) AS signup_date,
    UPPER(TRIM(tier)) AS tier,
    CURRENT_TIMESTAMP()
FROM FINTECH_DWH.BRONZE.RAW_CUSTOMERS
WHERE customer_id IS NOT NULL;


INSERT OVERWRITE INTO FINTECH_DWH.SILVER.CLEAN_TRANSACTIONS
SELECT DISTINCT
    txn_id, customer_id, product_id, quantity, txn_date, payment_method, status
FROM FINTECH_DWH.BRONZE.RAW_TRANSACTIONS
WHERE quantity > 0 AND status = 'Completed';
