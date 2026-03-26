CREATE MATERIALIZED VIEW mart.mv_monthly_revenue AS
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COALESCE(SUM(total_payment) FILTER (WHERE total_payment > 0 AND order_status = 'delivered'),0) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM analytics.vw_order_analytics
GROUP BY 1
ORDER BY 1;

CREATE MATERIALIZED VIEW mart.mv_customer_ltv AS
SELECT
	customer_id,
	COUNT(DISTINCT order_id) AS lifetime_orders,
	SUM(total_payment) AS lifetime_spent,
	ROUND(AVG(total_payment),2) AS avg_order_value
FROM analytics.vw_order_analytics
WHERE total_payment > 0 AND order_status = 'delivered'
GROUP BY customer_id;

CREATE MATERIALIZED VIEW mart.mv_delivery_performance AS
SELECT
	DATE_TRUNC('month', order_purchase_timestamp) AS month,
	COUNT(DISTINCT order_id) AS total_delivered_orders,
	ROUND(AVG(delivery_days),2) AS avg_delivery_days,
	ROUND(AVG(delivery_delay_days),2) AS avg_delivery_delay_days	
FROM analytics.vw_order_analytics
WHERE order_status = 'delivered'
GROUP BY 1;

CREATE MATERIALIZED VIEW mart.mv_product_revenue AS
SELECT
	i.product_id,
	COUNT(DISTINCT i.order_id) AS total_orders,
	COUNT(*) AS units_sold,
	SUM(i.price) AS product_revenue,
	SUM(i.price + i.freight_value) AS total_revenue,
	ROUND(AVG(i.price),2) AS avg_price
FROM analytics.vw_order_analytics a
JOIN analytics.vw_order_items i
ON a.order_id = i.order_id
WHERE a.total_payment > 0 AND a.order_status = 'delivered'
GROUP BY i.product_id
ORDER BY total_revenue DESC;

CREATE MATERIALIZED VIEW mart.mv_seller_revenue AS
SELECT
	i.seller_id,
	COUNT(DISTINCT i.order_id) AS total_orders,
	COUNT(*) AS units_sold,
	SUM(i.price) AS seller_revenue,
	SUM(i.price + i.freight_value) AS total_revenue
FROM analytics.vw_order_analytics a
JOIN analytics.vw_order_items i
ON a.order_id = i.order_id
WHERE a.total_payment > 0 AND a.order_status = 'delivered'
GROUP BY i.seller_id
ORDER BY total_revenue DESC;