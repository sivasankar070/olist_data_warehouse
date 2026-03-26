# Olist E-Commerce Data Warehouse (PostgreSQL)

## 📌 Project Overview

This project implements a **PostgreSQL Data Warehouse** using the Olist E-commerce dataset.
The goal of this project is to simulate a real-world **data engineering workflow**, including:

* Raw data ingestion
* Data cleaning and analytics layer
* Mart layer for business KPIs
* Indexing for performance
* Business queries for analysis

The warehouse follows a layered architecture:

raw → analytics → mart

This project demonstrates important data engineering concepts such as:

* Schema design
* Fact vs Dimension modeling
* Aggregation marts
* Handling different data grains
* Avoiding double counting
* Indexing for performance
* Business analytics queries

---

## 📂 Project Structure

```
olist_data_warehouse/
|
|-- data/                 # Dataset folder (not pushed to GitHub)
|
|-- sql/
|   |-- raw_tables.sql
|   |-- data_profiling.sql
|   |-- analytics_views.sql
|   |-- mart_views.sql
|   |-- indexes.sql
|
|-- queries/
|   |-- business_queries.sql
|
|--.gitignore
|-- README.md
```

---

## 📊 Dataset

Dataset used: **Olist Brazilian E-Commerce Dataset**

Kaggle link:
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset is stored locally in the `data/` folder but not pushed to GitHub because of file size.

Example files:

* olist_orders_dataset.csv
* olist_order_items_dataset.csv
* olist_order_payments_dataset.csv
* olist_customers_dataset.csv
* olist_products_dataset.csv
* olist_sellers_dataset.csv
* olist_geolocation_dataset.csv
* olist_order_reviews_dataset.csv

---

## 🧱 Architecture

```
CSV → raw tables → analytics views → mart views → business queries
```

### Schemas

raw
analytics
mart

---

## 🗄️ raw schema

Contains original tables loaded from CSV files.

* raw.olist_orders
* raw.olist_order_items
* raw.olist_order_payments
* raw.olist_customers
* raw.olist_products
* raw.olist_sellers
* raw.olist_order_reviews
* raw.olist_geolocation

Purpose:

* store source data
* no transformations

---

## 🧹 analytics schema

Contains cleaned and semantic views.

* analytics.vw_orders
* analytics.vw_payments
* analytics.vw_order_items
* analytics.vw_order_analytics
* analytics.vw_customers
* analytics.vw_products
* analytics.vw_sellers

Purpose:

* remove invalid data
* standardize columns
* define correct grain
* prepare for marts

---

## 📊 mart schema

Contains aggregated materialized views for reporting.

* mart.mv_monthly_revenue
* mart.mv_customer_ltv
* mart.mv_delivery_performance
* mart.mv_product_revenue
* mart.mv_seller_revenue

Purpose:

* fast analytics
* dashboard-ready tables
* business KPIs

---

## 📈 Mart Definitions

### Monthly Revenue

* total revenue per month
* total orders
* total customers

### Customer LTV

* lifetime orders
* lifetime spent
* average order value

### Delivery Performance

* average delivery days
* average delay
* total delivered orders

### Product Revenue

* units sold
* total orders
* product revenue
* total revenue including freight

### Seller Revenue

* total orders
* units sold
* seller revenue
* total revenue

---

## ⚡ Indexes

Indexes added for performance:

* idx_orders_customer_id
* idx_order_purchase_date
* idx_order_payments_order_id
* idx_mv_monthly_revenue_month
* idx_mv_customer_ltv_customer
* idx_mv_product_revenue_product
* idx_mv_seller_revenue_seller
* idx_mv_delivery_performance_month

Indexes improve filtering and reporting queries.

---

## 📊 Business Queries

Business queries are stored in:

```
queries/business_queries.sql
```

Examples:

* Top 10 Products by Total Revenue
* Top 10 Sellers by Total Revenue
* Monthly revenue trend
* Top 10 Customers by Lifetime Value
* Monthly Average Delivery Delay
* Monthly Delivery Performance Summary
* Revenue by Product Category
* Revenue by Seller State
* Monthly Order Growth (Using Window Function)
* Low Revenue Products (Under 1000)

---

## 🧠 Concepts Demonstrated

* Data warehouse design
* Layered architecture
* Fact vs dimension modeling
* Aggregation marts
* Correct grain handling
* Avoiding double counting
* SQL analytics
* Indexing
* Performance optimization

---

## 🛠 Tech Stack

* PostgreSQL
* SQL
* Olist dataset (Kaggle)

---

## 🚀 Future Improvements

* Add Airflow pipeline
* Add incremental refresh
* Add BI dashboard
* Add partitioning
* Add more marts

---

## 👨‍💻 Author

Data Engineering Practice Project