USE ecommerce_sales;

INSERT INTO revenue_stats (product_id, revenue, profit, sale_date, year, month, week, day_of_week)
SELECT
    id,
    sale_price,
    sale_price - import_price,
    DATE(sale_date),
    YEAR(sale_date),
    MONTH(sale_date),
    WEEK(sale_date),
    DAYOFWEEK(sale_date)
FROM products
WHERE status = 'sold' AND sale_date IS NOT NULL;
