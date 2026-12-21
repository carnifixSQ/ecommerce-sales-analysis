-- Cleaning starts from the raw table after a single Excel load.
-- Step 1: drop exact duplicate rows. The source file contains 4,030 extra copies.

TRUNCATE public.online_retail_clean;

INSERT INTO public.online_retail_clean (
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country
)
SELECT DISTINCT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country
FROM public.online_retail;

-- Step 2: product sales for revenue advice.
-- Keep only real product sales:
--   quantity > 0, unit_price > 0
--   exclude postage, carriage, fees, samples, discounts, manual entries, gift vouchers
-- Missing customer_id stays here: the sale is real, but the buyer is unknown.
DROP VIEW IF EXISTS public.customer_sales;
DROP VIEW IF EXISTS public.product_sales;
DROP VIEW IF EXISTS public.cancellations;

CREATE VIEW public.product_sales AS
SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    quantity * unit_price AS line_revenue
FROM public.online_retail_clean
WHERE quantity > 0
  AND unit_price > 0
  AND stock_code NOT IN (
      'C2', 'POST', 'DOT', 'M', 'm',
      'BANK CHARGES', 'AMAZONFEE', 'B', 'S',
      'D', 'CRUK'
  )
  AND stock_code NOT LIKE 'gift_%';

-- Step 3: customer sales.
-- Same product sales, but only rows with a known customer.
CREATE VIEW public.customer_sales AS
SELECT *
FROM public.product_sales
WHERE customer_id IS NOT NULL;

-- Step 4: cancellations.
-- Invoice numbers starting with C are cancelled orders.
-- Use this view only for the cancellation question, not for sales advice.
CREATE VIEW public.cancellations AS
SELECT
    invoice_no,
    stock_code,
    description,
    quantity,
    invoice_date,
    unit_price,
    customer_id,
    country,
    quantity * unit_price AS line_revenue
FROM public.online_retail_clean
WHERE invoice_no LIKE 'C%';
