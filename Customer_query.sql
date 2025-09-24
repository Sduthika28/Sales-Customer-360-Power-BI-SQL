
--THESE QUERIES ARE USED TO UNDERSTAND THE DATASET

--CUSTOMER

select * from dbo.olist_customers_dataset
/*
--total number of customers
select count(DISTINCT customer_unique_id) as total_CUSTOMERS from dbo.olist_customers_dataset

-- total number of customers_order
select count(customer_id) as total_count_CUSTOMERS_ORD from dbo.olist_customers_dataset 

-- total number of cities
select count(DISTINCT customer_city) as total_count_city from dbo.olist_customers_dataset

-- which city has more customers?
select customer_city from dbo.olist_customers_dataset group by customer_city order by count(customer_city) desc 

-- total number of customers per city 
select customer_city, count(customer_city) as total_no_customers_perCity from dbo.olist_customers_dataset group by customer_city order by count(customer_city) desc

--customers are from which states?
select customer_state, count(customer_state) as total_customers from dbo.olist_customers_dataset group by customer_state order by count(customer_state) desc

--total number of cities per state and customers
select DISTINCT customer_state, count(DISTINCT customer_city) as total_no_of_citiesINstate, count(customer_id) as total_customers from dbo.olist_customers_dataset group by customer_state  

--ORDERS

select * from dbo.olist_orders_dataset

-- total orders?
select count(order_id) as total_orders from dbo.olist_orders_dataset

--joining coustomers table with orders table
select c.customer_id, c.customer_city, c.customer_state, o.order_id 
from dbo.olist_customers_dataset c 
join dbo.olist_orders_dataset o
ON c.customer_id = o.customer_id

--joining orders, customer table where CUSTOMER_STATE = 'SP';
select c.customer_id, c.customer_state
from dbo.olist_customers_dataset c
join dbo.olist_orders_dataset o
ON c.customer_id = o.customer_id
WHERE c.customer_state = 'SP'

--finding what are the order_status
select DISTINCT order_status from dbo.olist_orders_dataset 

--finding how many orders are canceled, shipped, delivered, unavailable
select order_status, count(order_status) as total_count from dbo.olist_orders_dataset group by order_status 
HAVING order_status = 'canceled' OR order_status = 'shipped' OR order_status = 'delivered' OR order_status = 'unavailable'

--finding our count of customers
select DISTINCT customer_unique_id, count(customer_id) as frequency from dbo.olist_customers_dataset group by customer_unique_id */

--which is our highest frequency
select TOP 10 count(customer_unique_id) as top_frequency, customer_unique_id from dbo.olist_customers_dataset group by customer_unique_id 
order by count(customer_unique_id) desc 

/*
--ORDER_ITEMS
select * from dbo.olist_order_items_dataset

--finding what are the order_item_id
select DISTINCT order_item_id from dbo.olist_order_items_dataset

--finding who selles the most
select TOP 10 seller_id, count(seller_id) as sold from dbo.olist_order_items_dataset group by seller_id order by count(seller_id) desc



--creating new table by joing two tables
select o.order_id, o.customer_id, o.order_status, i.product_id, i.seller_id, i.price, i.freight_value 
INTO dbo.olist_order_info_dataset from dbo.olist_orders_dataset o join dbo.olist_order_items_dataset i
ON o.order_id = i.order_id 


 select * from dbo.olist_order_info_dataset

select * from dbo.olist_products_dataset

 
select TOP 1 * from dbo.product_category_name_translation

EXEC sp_rename 'dbo.product_category_name_translation.column1', 'product_category_name', 'COLUMN';
EXEC sp_rename 'dbo.product_category_name_translation.column2', 'product_category_name_english', 'COLUMN'; 
DELETE FROM dbo.product_category_name_translation
WHERE product_category_name = 'product_category_name'; 

select * from dbo.product_category_name_translation 

--Alter table dbo.olist_products_dataset ADD category_name_eng NVARCHAR(50)

UPDATE dbo.olist_products_dataset set category_name_eng = c.product_category_name_english 
from dbo.olist_products_dataset p left join dbo.product_category_name_translation c
ON p.product_category_name = c.product_category_name  

select * from dbo.olist_products_dataset

--finding which product is purchased most
select TOP 5 p.product_id, count(p.product_id) AS purchase_count, p.product_category_name, p.category_name_eng
from dbo.olist_products_dataset p
join dbo.olist_order_info_dataset o
ON p.product_id = o.product_id 
group by p.product_id, p.product_category_name, p.category_name_eng order by COUNT(o.product_id) desc

--ORDER_PAYMENTS

select * from dbo.olist_order_payments_dataset

select DISTINCT payment_type from dbo.olist_order_payments_dataset 

select * from dbo.olist_order_payments_dataset where payment_type = 'not_defined'

--ORDER REVIEWS

--delete unwanted columns from order_reviews
ALTER TABLE dbo.olist_order_reviews_dataset DROP COLUMN review_comment_title
ALTER TABLE dbo.olist_order_reviews_dataset DROP COLUMN review_comment_message

select * from dbo.olist_order_reviews_dataset

--finding review_score counts which tells how many customers satified by over service
select review_score, count(review_score) as total_count from dbo.olist_order_reviews_dataset group by review_score order by count(review_score) desc

--SELLERS DATASET
select * from dbo.olist_sellers_dataset


--customer monetory value (spending)
--ALTER table dbo.olist_order_items_dataset ADD monetory_value float 
select * from dbo.olist_order_items_dataset
UPDATE dbo.olist_order_items_dataset
SET monetory_value = price + freight_value;


*/
