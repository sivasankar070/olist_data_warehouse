-- olist_orders

SELECT COUNT(*)
FROM raw.olist_orders;

SELECT
	MIN(order_purchase_timestamp),
	MAX(order_purchase_timestamp)
FROM raw.olist_orders;

SELECT COUNT(*)
FROM raw.olist_orders
WHERE order_delivered_customer_date IS NULL;

SELECT COUNT(*)
FROM raw.olist_orders
WHERE order_delivered_customer_date IS NULL
	AND order_delivered_carrier_date IS NOT NULL;

SELECT COUNT(*)
FROM raw.olist_orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- olist_order_payments

SELECT COUNT(*)
FROM raw.olist_order_payments;

SELECT COUNT(DISTINCT order_id)
FROM raw.olist_order_payments

SELECT COUNT(*)
FROM raw.olist_order_payments
WHERE order_id IS NULL;

SELECT
	COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order_id,
	COUNT(*) FILTER (WHERE payment_type IS NULL) AS null_payment_type,
	COUNT(*) FILTER (WHERE payment_value IS NULL) AS null_payment_value
FROM raw.olist_order_payments;

SELECT
	COUNT(*) FILTER (WHERE payment_value < 0) AS negative_payment,
	COUNT(*) FILTER (WHERE payment_value = 0) AS zero_payment
FROM raw.olist_order_payments;

SELECT
  MIN(payment_installments),
  MAX(payment_installments)
FROM raw.olist_order_payments;

SELECT
  order_id,
  payment_sequential,
  COUNT(*) AS cnt
FROM raw.olist_order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;

SELECT
  COUNT(*) AS orders,
  COUNT(*) FILTER (WHERE cnt > 1) AS multi_payment_orders
FROM (
  SELECT order_id, COUNT(*) AS cnt
  FROM raw.olist_order_payments
  GROUP BY order_id
) t;


SELECT COUNT(*) AS orphan_payments
FROM raw.olist_order_payments p
LEFT JOIN raw.olist_orders o
  ON p.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT
  payment_type,
  COUNT(*) AS cnt
FROM raw.olist_order_payments
GROUP BY payment_type
ORDER BY cnt DESC;

SELECT
  MIN(payment_value),
  MAX(payment_value),
  AVG(payment_value)
FROM raw.olist_order_payments;

-- olist_order_items

SELECT count(*)
FROM raw.olist_order_items;

SELECT
 COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order,
 COUNT(*) FILTER (WHERE product_id IS NULL) AS null_product,
 COUNT(*) FILTER (WHERE price IS NULL) AS null_price
FROM raw.olist_order_items;

SELECT COUNT(*) 
FROM raw.olist_order_items
WHERE price <= 0;

SELECT COUNT(*)
FROM raw.olist_order_items i
LEFT JOIN raw.olist_orders o
ON i.order_id = o.order_id
WHERE o.order_id IS NULL;

-- oist_order_customers

SELECT COUNT(*) 
FROM raw.olist_customers;

SELECT COUNT(*) 
FROM raw.olist_customers 
WHERE customer_id IS NULL;

SELECT 
	customer_state,
	COUNT(*)
FROM raw.olist_customers
GROUP BY customer_state;

-- olist_products

SELECT COUNT(*) 
FROM raw.olist_products;

SELECT COUNT(*) 
FROM raw.olist_products 
WHERE product_id IS NULL;

SELECT product_category_name, COUNT(*)
FROM raw.olist_products
GROUP BY product_category_name;

SELECT MIN(product_weight_g), MAX(product_weight_g)
FROM raw.olist_products;

-- olist_sellers

SELECT COUNT(*)
FROM raw.olist_sellers;

SELECT COUNT(*)
FROM raw.olist_sellers
WHERE seller_id IS NULL;

-- olist_order_reviews

SELECT COUNT(*)
FROM raw.olist_order_reviews;

SELECT 
	MIN(review_score),
	MAX(review_score)
FROM raw.olist_order_reviews;

-- olist_order_geolocations

SELECT COUNT(*)
FROM raw.olist_geolocation;

SELECT COUNT(*)
FROM raw.olist_geolocation
WHERE geolocation_zip_code_prefix IS NULL;