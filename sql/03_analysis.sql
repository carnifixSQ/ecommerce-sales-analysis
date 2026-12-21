-- Sales advice uses public.product_sales only.
-- Customer questions use public.customer_sales.
-- Cancellation questions use public.cancellations.
-- December 2011 is incomplete: the file ends on 2011-12-09.

-- 1. Core sales metrics
SELECT
    COUNT(*) AS sales_rows,
    COUNT(DISTINCT invoice_no) AS orders,
    COUNT(DISTINCT stock_code) AS products,
    COUNT(DISTINCT country) AS countries,
    ROUND(SUM(line_revenue), 2) AS total_revenue,
    ROUND(SUM(line_revenue) / COUNT(DISTINCT invoice_no), 2) AS avg_order_value
FROM public.product_sales;

-- 2. Monthly revenue. The peak month is the first row after ordering by revenue.
SELECT
    DATE_TRUNC('month', invoice_date)::date AS month,
    COUNT(DISTINCT invoice_no) AS orders,
    ROUND(SUM(line_revenue), 2) AS revenue
FROM public.product_sales
GROUP BY 1
ORDER BY 1;

SELECT
    DATE_TRUNC('month', invoice_date)::date AS peak_month,
    ROUND(SUM(line_revenue), 2) AS revenue
FROM public.product_sales
GROUP BY 1
ORDER BY revenue DESC
LIMIT 1;

-- 3. Top products by revenue
SELECT
    stock_code,
    MAX(description) AS description,
    SUM(quantity) AS units_sold,
    ROUND(SUM(line_revenue), 2) AS revenue
FROM public.product_sales
GROUP BY stock_code
ORDER BY revenue DESC
LIMIT 10;

-- 4. Top countries by revenue
SELECT
    country,
    COUNT(DISTINCT invoice_no) AS orders,
    ROUND(SUM(line_revenue), 2) AS revenue
FROM public.product_sales
GROUP BY country
ORDER BY revenue DESC
LIMIT 10;

-- 5. Top customers by spend
SELECT
    customer_id,
    COUNT(DISTINCT invoice_no) AS orders,
    ROUND(SUM(line_revenue), 2) AS revenue
FROM public.customer_sales
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 10;

-- 6. Customer coverage
SELECT
    COUNT(*) AS product_sales_rows,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS rows_without_customer,
    COUNT(DISTINCT customer_id) AS known_customers
FROM public.product_sales;

-- 7. Cancellations
SELECT
    COUNT(DISTINCT invoice_no) AS cancelled_invoices,
    ROUND(SUM(ABS(line_revenue)), 2) AS cancelled_value
FROM public.cancellations;

SELECT
    ROUND(
        100.0 * (SELECT COUNT(DISTINCT invoice_no) FROM public.cancellations)
        / (
            (SELECT COUNT(DISTINCT invoice_no) FROM public.product_sales)
            + (SELECT COUNT(DISTINCT invoice_no) FROM public.cancellations)
        ),
        2
    ) AS cancellation_rate_pct;
