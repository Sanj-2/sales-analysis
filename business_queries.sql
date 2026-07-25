-- Business Questions Answered via SQL
-- Run these against the `sales` table in the sales_analytics database

USE sales_analytics;

-- 1. Total sales, profit, and overall profit margin
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM sales;

-- 2. Sales and profit by region, ranked
SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM sales
GROUP BY region
ORDER BY total_sales DESC;

-- 3. Product categories with negative profit margin (loss-making despite sales)
SELECT
    product_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM sales
GROUP BY product_category
HAVING profit_margin_pct < 0
ORDER BY profit_margin_pct;

-- 4. Top 10 customers by total sales
SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 5. Does discount level correlate with profit loss?
SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.1 THEN '1-10%'
        WHEN discount <= 0.2 THEN '11-20%'
        ELSE 'Above 20%'
    END AS discount_band,
    COUNT(*) AS num_orders,
    ROUND(AVG(profit), 2) AS avg_profit,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY discount_band
ORDER BY MIN(discount);

-- 6. Average shipping time by ship mode
SELECT
    ship_mode,
    COUNT(*) AS num_orders,
    ROUND(AVG(days_to_ship), 1) AS avg_days_to_ship
FROM sales
GROUP BY ship_mode
ORDER BY avg_days_to_ship;

-- 7. Customer segment performance
SELECT
    customer_segment,
    COUNT(DISTINCT order_id) AS num_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(sales), 2) AS avg_order_value
FROM sales
GROUP BY customer_segment
ORDER BY total_sales DESC;

-- 8. Monthly sales trend
SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY order_month
ORDER BY order_month;

-- 9. Top 10 product sub-categories by profit
SELECT
    product_sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales
GROUP BY product_sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- 10. High-priority orders that took longer than average to ship (service risk)
SELECT
    order_id, customer_name, order_priority, days_to_ship
FROM sales
WHERE order_priority IN ('High', 'Critical')
  AND days_to_ship > (SELECT AVG(days_to_ship) FROM sales)
ORDER BY days_to_ship DESC
LIMIT 20;
