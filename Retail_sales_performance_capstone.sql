SELECT *
FROM retail_sales
LIMIT 10;
SELECT COUNT (*) AS total_records
FROM retail_sales;

TOTAL REVENUE BY REGION
SELECT
    region,
    SUM(revenue) AS total_revenue
FROM retail_sales
GROUP BY region;

AVERAGE REVENUE
SELECT
    AVG(revenue) AS average_revenue
FROM retail_sales;

TOTAL REVENUE
SELECT
    SUM(revenue) AS total_revenue
FROM retail_sales;

TOTAL ORDERS
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM retail_sales;

TOP PRODUCT BY REVENUE
SELECT
    product_name,
    SUM(revenue) AS total_revenue
FROM retail_sales
GROUP BY product_name
ORDER BY total_revenue DESC
LIMIT 5;

TOP SALESPERSON BY REVENUE
SELECT
    salesperson,
    SUM(revenue) AS total_revenue
FROM retail_sales
GROUP BY salesperson
ORDER BY total_revenue DESC
LIMIT 5;

REVENUE BY CATEGORY
SELECT
    category,
    SUM(revenue) AS total_revenue
FROM retail_sales
GROUP BY category;

LOWEST REVENUE
SELECT
    region,
    SUM(revenue) AS total_revenue
FROM retail_sales
GROUP BY region
ORDER BY total_revenue ASC
LIMIT 1;

PAYMENT FREQUENTLY USED
SELECT
    payment_type,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY payment_type
ORDER BY total_transactions DESC
LIMIT 1;

COUNTRY WITH HIGHEST REVENUE
SELECT
    country,
    COUNT(*) AS total_transactions
FROM retail_sales
GROUP BY country
ORDER BY total_transactions DESC
LIMIT 1;