-- 1. Top 10 Products by Total Revenue
SELECT *
FROM mart.mv_product_revenue
ORDER BY total_revenue DESC
LIMIT 10;


-- 2. Top 10 Sellers by Total Revenue
SELECT *
FROM mart.mv_seller_revenue
ORDER BY total_revenue DESC
LIMIT 10;


-- 3. Monthly Revenue Trend
SELECT *
FROM mart.mv_monthly_revenue
ORDER BY month;


-- 4. Top 10 Customers by Lifetime Value
SELECT *
FROM mart.mv_customer_ltv
ORDER BY lifetime_spent DESC
LIMIT 10;


-- 5. Monthly Average Delivery Delay
SELECT
    month,
    avg_delivery_delay_days
FROM mart.mv_delivery_performance
ORDER BY month;


-- 6. Monthly Delivery Performance Summary
SELECT
    month,
    avg_delivery_delay_days,
    total_delivered_orders
FROM mart.mv_delivery_performance;


-- 7. Revenue by Product Category
SELECT
    p.product_category_name,
    SUM(m.total_revenue) AS revenue
FROM mart.mv_product_revenue m
JOIN analytics.vw_products p
ON m.product_id = p.product_id
GROUP BY p.product_category_name
ORDER BY revenue DESC;


-- 8. Revenue by Seller State
SELECT
    s.seller_state,
    SUM(m.total_revenue) AS revenue
FROM mart.mv_seller_revenue m
JOIN analytics.vw_sellers s
ON m.seller_id = s.seller_id
GROUP BY s.seller_state
ORDER BY revenue DESC;


-- 9. Monthly Order Growth (Using Window Function)
SELECT
    month,
    total_orders,
    LAG(total_orders) OVER (ORDER BY month) AS prev_month_orders
FROM mart.mv_monthly_revenue;


-- 10. Low Revenue Products (Under 1000)
SELECT
    product_id,
    total_revenue
FROM mart.mv_product_revenue
WHERE total_revenue < 1000;