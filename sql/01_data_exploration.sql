
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT invoice_no) AS total_invoices,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT stock_code) AS total_products,
    COUNT(DISTINCT country) AS total_countries,
    MIN(invoice_date) AS first_order,
    MAX(invoice_date) AS last_order
FROM public.online_retail_clean;



SELECT
    'Raw' AS table_name,
    COUNT(*) AS rows_count
FROM public.online_retail

UNION ALL

SELECT
    'Cleaned',
    COUNT(*)
FROM public.online_retail_clean;



SELECT
    COUNT(*) FILTER (WHERE invoice_date IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE description IS NULL) AS missing_descriptions,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customers,
    COUNT(*) FILTER (WHERE unit_price <= 0) AS invalid_prices,
    COUNT(*) FILTER (WHERE quantity <= 0) AS invalid_quantities
FROM public.online_retail_clean;



SELECT
    COUNT(*) AS negative_quantity_rows
FROM public.online_retail_clean
WHERE quantity < 0;



SELECT
    COUNT(*) AS cancelled_invoices
FROM public.online_retail_clean
WHERE invoice_no LIKE 'C%';



SELECT
    country,
    COUNT(DISTINCT invoice_no) AS total_invoices
FROM public.online_retail_clean
GROUP BY country
ORDER BY total_invoices DESC
LIMIT 10;



SELECT
    stock_code,
    description,
    SUM(quantity) AS total_quantity
FROM public.online_retail_clean
WHERE quantity > 0
GROUP BY stock_code, description
ORDER BY total_quantity DESC
LIMIT 10;
