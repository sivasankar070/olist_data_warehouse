CREATE VIEW analytics.vw_orders AS
SELECT
	o.order_id,
	o.customer_id,
	o.order_status,
	o.order_purchase_timestamp,
	o.order_delivered_customer_date,
	o.order_estimated_delivery_date,
	CASE
		WHEN o.order_delivered_customer_date IS NOT NULL
		THEN ROUND (EXTRACT (EPOCH FROM (o.order_delivered_customer_date - o.order_purchase_timestamp))/86400, 2)
	END AS delivery_days,
	CASE
		WHEN o.order_estimated_delivery_date IS NOT NULL
		THEN ROUND (EXTRACT (EPOCH FROM (o.order_estimated_delivery_date - o.order_purchase_timestamp))/86400, 2)
	END AS estimated_delivery_days,
	CASE
    	WHEN o.order_delivered_customer_date IS NOT NULL
    	AND o.order_estimated_delivery_date IS NOT NULL
    	THEN ROUND (EXTRACT (EPOCH FROM (o.order_delivered_customer_date - o.order_estimated_delivery_date))/86400, 2)
	END AS delivery_delay_days
FROM raw.olist_orders o
WHERE o.order_purchase_timestamp IS NOT NULL;

CREATE VIEW analytics.vw_payments AS
SELECT
	p.order_id,
  	SUM(p.payment_value) AS total_payment,
  	COUNT(*) AS payment_attempts
FROM raw.olist_order_payments p
GROUP BY p.order_id;

CREATE VIEW analytics.vw_customers AS
SELECT
  	c.customer_id,
  	c.customer_city,
  	c.customer_state
FROM raw.olist_customers c;

CREATE VIEW analytics.vw_order_items AS
SELECT
  	oi.order_id,
	oi.order_item_id,
  	oi.product_id,
  	oi.seller_id,
  	oi.price,
	oi.freight_value
FROM raw.olist_order_items oi
WHERE oi.price > 0 AND oi.freight_value >= 0;

CREATE VIEW analytics.vw_products AS
SELECT
  	p.product_id,
  	p.product_category_name,
  	p.product_weight_g
FROM raw.olist_products p;

CREATE VIEW analytics.vw_sellers AS
SELECT
  	s.seller_id,
  	s.seller_city,
  	s.seller_state
FROM raw.olist_sellers s;

CREATE VIEW analytics.vw_order_analytics AS
SELECT
	o.order_id,
    o.customer_id,
    o.order_purchase_timestamp,
    o.order_status,
    o.delivery_days,
    o.delivery_delay_days,
    COALESCE(p.total_payment, 0) AS total_payment,
    COALESCE(p.payment_attempts, 0) AS payment_attempts
FROM analytics.vw_orders o
LEFT JOIN analytics.vw_payments p
ON o.order_id = p.order_id;