-- 01. Data Quality Checks
USE sales_analysis;

-- 01.01 Run Validation check
-- 01.01.01 Row Count checks

SELECT table_name, table_rows
FROM information_schema.tables
WHERE table_schema = database();

-- 01.01.02 Data types checks

Select
	table_name,
    column_name,
    ordinal_position,
    data_type
FROM information_schema.columns
WHERE table_schema = database()
Order by table_name, ordinal_position;


-- 01.01.03 Duplicate_id checks

SELECT customer_id
FROM customers
GROUP BY customer_id
HAVING count(*) > 1;

SELECT order_item_id
FROM order_items
GROUP BY order_item_id
HAVING count(*) > 1;

SELECT order_id
FROM orders
GROUP BY order_id
HAVING count(*) > 1;

SELECT product_id
FROM products
GROUP BY product_id
HAVING count(*) > 1;

-- 01.01.01 Missing or NUll values checks

SELECT
	SUM(customer_id is null or trim(customer_id) = '') AS missing_id,
    SUM(customer_name is null or trim(customer_name) = '') AS missing_name,
    SUM(segment is null or trim(segment) = '') AS missing_segment,
    SUM(city is null or trim(city) = '') AS missing_city,
    SUM(region is null or trim(region) = '') AS missing_region,
    SUM(signup_date is null or trim(signup_date) = '') AS missing_signupDate
FROM Customers;

Select * From order_items Limit 10;

Select
	SUM(order_item_id IS NULL OR trim(order_item_id) = '') AS missing_order_item_id,
    SUM(order_id IS NULL OR TRIM(order_id) = '') AS missing_order_id,
    SUM(product_id IS NULL OR TRIM(product_id) = '') AS missing_product_id,
    SUM(quantity IS NULL OR TRIM(quantity) = '') AS missing_qty
FROM order_items;

SELECT
	SUM(order_id IS NULL OR trim(order_id) = '') AS missing_id,
    SUM(order_date IS NULL OR trim(order_date) = '') AS missing_orderDate,
    SUM(payment_method IS NULL OR trim(payment_method) = '') AS missing_payMthd
FROM orders;

SELECT
	SUM(product_id IS NULL or Trim(Product_id) = '') AS missing_prd_id,
    SUM(unit_price IS NULL OR trim(unit_price) = '') AS missing_price,
    SUM(unit_cost IS NULL OR trim(unit_cost) = '') AS missing_cost
FROM products;


--  01.01.05 Orphan Records (Each query should return no rows)

-- Order with no matching customer

SELECT o.order_id, o.customer_id
FROM orders o
LEFT JOIN customers c
ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Order Items with no matching order

SELECT oi.order_item_id, oi.order_id
FROM order_items oi
LEFT JOIN orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Order Items with no matching products

SELECT oi.order_item_id, oi.product_id
FROM order_items oi
LEFT JOIN products p
ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 02.01 Text Columns : look for spelling or spacing variants

SELECT segment, count(*) AS cnt FROM customers GROUP BY segment;
SELECT city, count(*) AS cnt FROM customers GROUP BY city;
SELECT region, count(*) as cnt FROM customers GROUP BY region;
SELECT ship_mode, count(*) as cnt FROM orders GROUP BY ship_mode;
SELECT order_status, count(*) as cnt FROM orders GROUP BY order_status;
SELECT category, count(*) as cnt FROM products GROUP BY category;

--  02.02 Numerical Columns : Impossible Values

SELECT MIN(quantity), MAX(quantity), MIN(discount_pct), MAX(discount_pct) FROM order_items;
SELECT MIN(unit_price), MAX(unit_price), MIN(unit_cost), MAX(unit_cost) FROM products;
