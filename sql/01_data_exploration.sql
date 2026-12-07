SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT invoice_no) AS total_invoices,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT stock_code) AS total_products,
    COUNT(DISTINCT country) AS total_countries,
    MIN(invoice_date) AS first_order,
    MAX(invoice_date) AS last_order
FROM online_retail;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customers,
    COUNT(*) FILTER (WHERE description IS NULL) AS missing_descriptions,
    COUNT(*) FILTER (WHERE invoice_date IS NULL) AS missing_dates,
    COUNT(*) FILTER (WHERE quantity <= 0) AS non_positive_quantity,
    COUNT(*) FILTER (WHERE unit_price <= 0) AS non_positive_price,
    COUNT(*) FILTER (WHERE invoice_no LIKE 'C%') AS cancelled_orders
FROM online_retail;

SELECT *
FROM online_retail
LIMIT 20;

SELECT
    EXTRACT(YEAR FROM invoice_date) AS year,
    COUNT(*) AS records
FROM online_retail
GROUP BY year
ORDER BY year;
