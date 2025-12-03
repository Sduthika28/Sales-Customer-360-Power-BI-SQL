# Sales-Customer-360 — Power BI + SQL + DAX

A complete analytics project on the Brazilian Olist e-commerce dataset, delivering customer and sales insights with interactive Power BI dashboards and reproducible SQL. The repository includes a `.pbix` dashboard, an overview README, and a `Customer_query.sql` script with data prep and KPI logic.

---

## Key Features
- **Customer and Sales 360 with KPIs:** AOV, ARC, RPR, loyalty, recency, revenue, orders, and seller performance.
- **Segmentation:** By state and city, top categories, payment mix, and review-based satisfaction.
- **Clean SQL:** Joins, translations, monetization fields, and quick exploration.
  
---

## Repository Contents
- `customer_behaviour.pbix` — Power BI dashboards for Customer Insights and Sales Insights.  
- `Customer_query.sql` — SQL for counts, joins, order info build, category translation, payments, reviews, and monetory_value.  
- `README.md` — Project overview and usage notes.

---

## Dashboards
### Sales Insights
- Orders, sales, and sellers
- Average Sales per Seller
- AOV (Average Order Value)
- Monthly trends
- Category revenue
- Installments trends
- Seller order counts

### Customer Insights
- Customers, AOC (Average Orders per Customer)
- ARC (Average Revenue per Customer)
- RPR (Repeat Purchase Rate)
- Monthly unique customers
- Loyalty distribution
- Recency buckets
- City distribution
- State engagement table

### Combined Overview
- 2017 focus with total revenue by month
- Order status analysis
- State revenue
- Payment types mix
- Review-based satisfaction

---

## Data Preparation Highlights
- Built `olist_order_info_dataset` by joining orders and order_items.
- Translated product categories via column renaming and left join (`category_name_eng`).
- Added `monetory_value` as `price + freight_value` to estimate total spending.
- Cleaned reviews by dropping unused text columns and aggregating `review_score` counts.

---

## How to Run
1. Open `customer_behaviour.pbix` to explore dashboards and slicers.
2. Execute `Customer_query.sql` in SQL Server or a compatible T-SQL environment to recreate tables, updates, and analyses.
3. Connect PBIX to the prepared tables or import CSVs exported from the SQL results if using stand-alone mode.

---

## KPIs and Metrics
### Sales
- Orders
- Total revenue proxy
- AOV
- Average sales per seller
- Installment trends

### Customers
- AOC, ARC, RPR
- Loyalty distribution
- Recency buckets
- Top cities and states

### Products and Payments
- Top categories
- Category translations
- Payment types mix

---

## Project Goals
- Build a reusable BI stack from raw tables to business-ready visuals.
- Demonstrate SQL data modeling, cleansing, and feature engineering for analytics.
- Provide executive-style dashboards for quick decisions on customers and sales.






