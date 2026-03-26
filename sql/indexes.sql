CREATE INDEX idx_orders_customer_id
ON raw.olist_orders(customer_id);

CREATE INDEX idx_orders_purchase_date
ON raw.olist_orders(order_purchase_timestamp);

CREATE INDEX idx_orders_customer
ON raw.olist_order_payments(order_id);

CREATE INDEX idx_mv_monthly_revenue_month
ON mart.mv_monthly_revenue(month);

CREATE INDEX idx_mv_customer_ltv_customer
ON mart.mv_customer_ltv(customer_id);

CREATE INDEX idx_mv_product_revenue_product
ON mart.mv_product_revenue(product_id);

CREATE INDEX idx_mv_seller_revenue_seller
ON mart.mv_seller_revenue(seller_id);

CREATE INDEX idx_mv_delivery_performance_month
ON mart.mv_delivery_performance(month);