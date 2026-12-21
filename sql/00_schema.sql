-- Schema for the Online Retail project.
-- Raw table keeps the Excel file as loaded: 541,909 rows, including source duplicates.
-- The cleaned table is rebuilt later in 02_cleaning.sql.

CREATE TABLE IF NOT EXISTS public.online_retail (
    invoice_no   VARCHAR(20),
    stock_code   VARCHAR(20),
    description  TEXT,
    quantity     INTEGER,
    invoice_date TIMESTAMP,
    unit_price   NUMERIC(10, 2),
    customer_id  INTEGER,
    country      VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS public.online_retail_clean (
    invoice_no   VARCHAR(20),
    stock_code   VARCHAR(20),
    description  TEXT,
    quantity     INTEGER,
    invoice_date TIMESTAMP,
    unit_price   NUMERIC(10, 2),
    customer_id  INTEGER,
    country      VARCHAR(100)
);
