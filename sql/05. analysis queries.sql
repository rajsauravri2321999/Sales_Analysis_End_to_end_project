-- 05 Analysis_queries
-- Business questions answered on the sales_detail view. Delivered orders only unless stated.
USE sales_analysis;

-- Q1. Revenue, profit and margin by category
SELECT
	category,
    ROUND(SUM(revenue),2) AS total_revenue,
    ROUND(SUM(profit),2) AS total_profit,
    ROUND(SUM(profit) *100 / SUM(revenue), 2) AS margin
FROM sales_detail
WHERE order_status = "Delivered"
GROUP BY category ORDER BY total_revenue DESC;

-- Q2. Top 5 products by revenue
SELECT
	product_name As top5_products,
    category,
    SUM(quantity) As units_sold,
    ROUND(SUM(revenue),2) As total_revenue,
    ROUND(SUM(profit) * 100 / SUM(revenue), 2) As profit_margin_pct
FROM sales_detail
WHERE order_status = "Delivered"
GROUP BY product_name, category ORDER BY total_revenue DESC LIMIT 5;

-- Q3. Monthly trend (check orders and average order value, not only revenue)

SELECT
	order_year,
    order_month,
    COUNT(DISTINCT customer_id) As customers,
    COUNT(DISTINCT order_id) As orders,
    ROUND(SUM(revenue),2) As total_revenue,
    ROUND(SUM(revenue) / COUNT(DISTINCT order_id),2) As avg_order_value
FROM sales_detail
WHERE order_status = "Delivered"
GROUP BY Order_year, order_month
ORDER BY order_year, order_month;

-- Q4. Region performance with revenue share

SELECT
	region,
    COUNT(DISTINCT city) As City_in_region,
    COUNT(DISTINCT customer_id) As Customers,
    COUNT(DISTINCT order_id) As orders,
    ROUND(SUM(revenue),2) As Total_revenue,
    ROUND(SUM(revenue) / SUM(SUM(revenue)) OVER(),2) As revenue_share_pct,
    ROUND(SUM(profit),2) As total_profit,
    ROUND(SUM(profit) *100 / SUM(revenue),2) As profit_margin
FROM sales_detail
WHERE order_status = "Delivered"
GROUP BY region ORDER BY total_revenue DESC;

-- Q5. Segment performance with revenue per customer

SELECT
	segment,
    COUNT(DISTINCT customer_id) As customers,
    COUNT(DISTINCT order_id) As orders,
    ROUND(SUM(revenue),2) As total_revenue,
    ROUND(SUM(profit),2) As total_profit,
    ROUND(SUM(revenue) *100 / SUM(SUM(revenue)) OVER(), 2) As revenue_share_pct
FROM sales_detail
WHERE order_status = "Delivered"
GROUP BY segment ORDER BY total_revenue DESC;

-- Q6. Returns and cancellations by category (ALL statuses; compare revenue-weighted vs count-based)

SELECT
	Category,
    ROUND(SUM(Revenue),2) As Gross_revenue,
    ROUND(SUM(CASE WHEN order_status = "Returned" THEN revenue END),2) As Rturned_revenue,
    ROUND(SUM(CASE WHEN order_status = "Cancelled" THEN revenue END),2) As Cancelled_revenue,
    ROUND(SUM(CASE WHEN order_status = "Returned" THEN revenue END) *100 / SUM(Revenue),2) As Return_pct_by_revenue
FROM sales_detail
GROUP BY Category

UNION ALL

SELECT
	'All Category',
	ROUND(SUM(Revenue),2) As Gross_revenue,
    ROUND(SUM(CASE WHEN order_status = "Returned" THEN revenue END),2) As Rturned_revenue,
    ROUND(SUM(CASE WHEN order_status = "Cancelled" THEN revenue END),2) As Cancelled_revenue,
    ROUND(SUM(CASE WHEN order_status = "Returned" THEN revenue END) *100 / SUM(Revenue),2) As Return_pct_by_revenue
FROM sales_detail;

-- Returns and cancellations in terms of units

SELECT
	Category,
    COUNT(DISTINCT order_id) As total_orders,
    COUNT(DISTINCT CASE WHEN order_status = "Returned" THEN order_id END) As "Returned_orders",
    COUNT(DISTINCT CASE WHEN order_status = "Cancelled" THEN order_id END) As "Cancelled_orders",
    ROUND(COUNT(DISTINCT CASE WHEN order_status = "Returned" THEN order_id END) *100 / COUNT(Distinct Order_id),2) As Return_pct_by_orders,
    SUM(quantity) As total_units_sold,
    SUM(CASE WHEN order_status = "Returned" THEN quantity END) As "Returned_qty",
    SUM(CASE WHEN order_status = "Cancelled" THEN quantity END) As "Cancelled_qty",
    ROUND(SUM(CASE WHEN order_status = "Returned" THEN quantity END)*100 / SUM(quantity),2) Return_pct_by_qty
FROM sales_detail
GROUP BY Category
UNION ALL
SELECT
	'All Category',
    COUNT(DISTINCT order_id) As total_orders,
    COUNT(DISTINCT CASE WHEN order_status = "Returned" THEN order_id END) As "Returned_orders",
    COUNT(DISTINCT CASE WHEN order_status = "Cancelled" THEN order_id END) As "Cancelled_orders",
    ROUND(COUNT(DISTINCT CASE WHEN order_status = "Returned" THEN order_id END) *100 / COUNT(Distinct Order_id),2) As Return_pct_by_orders,
    SUM(quantity) As total_units_sold,
    SUM(CASE WHEN order_status = "Returned" THEN quantity END) As "Returned_qty",
    SUM(CASE WHEN order_status = "Cancelled" THEN quantity END) As "Cancelled_qty",
    ROUND(SUM(CASE WHEN order_status = "Returned" THEN quantity END)*100 / SUM(quantity),2) Return_pct_by_qty
FROM sales_detail;

-- Q7. Top 10 customers and revenue concentration

-- Top10 Customers By Revenue
SELECT
	Customer_id,
    Customer_name,
    Segment,
    City,
    ROUND(SUM(Revenue),2) As total_revenue
FROM sales_detail WHERE order_status = "Delivered"
GROUP BY Customer_id, Customer_name, segment, City
ORDER BY total_revenue DESC LIMIT 10;

-- Revenue Concentration

WITH customer_revenue AS (
	SELECT
		customer_id,
        customer_name,
        ROUND(SUM(Revenue),2) As rev
	FROM sales_detail
    WHERE order_status = "Delivered"
    GROUP BY customer_id, customer_name
),
ranked AS (
	SELECT
		rev,
        ROW_NUMBER() OVER(ORDER BY rev DESC) As rev_rank
	FROM customer_revenue
)
SELECT
	ROUND(SUM(CASE WHEN rev_rank <=10 THEN rev END) *100 / SUM(rev),2) As top10_share_pct,
    ROUND((10*100) / COUNT(*),2) AS top10_customer_pct
FROM ranked;

-- Q8. Do discounts help? Compare quantity AND profit per item across discount levels

SELECT
	discount_pct AS disc_levels,
    COUNT(*) AS items_sold,
    ROUND(AVG(quantity),2) As Avg_qty,
    ROUND(SUM(Profit) / COUNT(*),2) As profit_per_item,
    ROUND(SUM(profit) / COUNT(*),2) As profit_per_unit,
    ROUND(SUM(profit) *100 / SUM(Revenue),2) As profit_margin_pct
FROM sales_detail
GROUP BY disc_levels ORDER BY disc_levels;
    