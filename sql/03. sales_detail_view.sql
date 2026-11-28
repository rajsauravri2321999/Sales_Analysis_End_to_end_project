-- 03 Sales_detail_view
-- One row per ORDER ITEM. Use COUNT(DISTINCT order_id) to count orders.
-- revenue = quantity * unit_price * (1 - discount%) ; profit = revenue - quantity * unit_cost

CREATE OR REPLACE VIEW sales_detail AS 
SELECT
	oi.order_item_id,
    o.order_id,
    o.order_date,
    YEAR(o.order_date) AS order_year,
    MONTH(o.order_date) AS order_month,
    o.ship_mode,
    o.payment_method,
    o.order_status,
    c.customer_id,
    c.customer_name,
    c.segment,
    c.city,
    c.region,
    p.product_id,
    p.product_name,
    p.category,
    p.unit_price,
    p.unit_cost,
    oi.quantity,
    oi.discount_pct,
    oi.quantity * p.unit_price * (1-oi.discount_pct/100) AS revenue,
    oi.quantity * p.unit_cost AS cost,
    oi.quantity * p.unit_price * (1-oi.discount_pct/100) - oi.quantity * p.unit_cost AS profit
FROM order_items oi
JOIN orders o on oi.order_id = o.order_id
JOIN customers c on o.customer_id = c.customer_id
JOIN products p on oi.product_id = p.product_id;

-- sanity check (should return 5206 rows)
Select count(*) From sales_detail;