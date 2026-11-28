-- 04 RFM_view
-- RFM segmentation: Recency (days since last order), Frequency (orders), Monetary (revenue).
-- Scores are quartiles (4 = best). Delivered orders only.

CREATE OR REPLACE VIEW RFM AS (
WITH customer_metrics as (
	SELECT
		customer_id,
        customer_name,
        segment,
        DATEDIFF((Select MAX(Order_date) FROM Orders), MAX(Order_date)) AS recency,
        COUNT(Distinct Order_id) As frequency,
        ROUND(SUM(Revenue),2) as monetary
	FROM sales_detail
    WHERE order_status = 'Delivered'
    GROUP BY customer_id, customer_name, segment
),
scored AS (
	SELECT
		*,
        NTILE(4) OVER(ORDER BY recency DESC) AS r_score,
        NTILE(4) OVER(ORDER BY frequency) AS f_score,
        NTILE(4) OVER(ORDER BY monetary) AS m_score
	FROM customer_metrics
),
rfm_stats AS (
	SELECT
		*,
        CASE
			WHEN r_score >=3 AND f_score >=3 AND m_score >=3 THEN 'Champion'
            WHEN r_score <=2 AND (f_score >=3 OR m_score >=3) THEN 'At Risk'
            WHEN r_score >=3 AND f_score <=2 THEN 'Recent/Low Frequency'
            ELSE 'Need Attention'
		END AS customer_grp
	FROM scored
)
SELECT * FROM rfm_stats
);


-- Group Summary

Select
	customer_grp,
    COUNT(*) As customers,
    ROUND(SUM(monetary),2) As total_revenue,
    ROUND(AVG(monetary),2) As avg_revenue,
    ROUND(SUM(monetary) / COUNT(*),2) As revenue_per_customer,
    ROUND(AVG(recency),2) As avg_days_since_lastorder,
    MAX(recency) As max_days_since_lastorder,
    ROUND(AVG(frequency),1) As avg_orders,
    ROUND(SUM(monetary) *100 / SUM(SUM(monetary)) OVER(),2) As revenue_share_pct
FROM RFM GROUP BY customer_grp ORDER BY total_revenue DESC;

-- Highest Value At Risk Customers (Retention List)

Select
	customer_id, customer_name, segment, recency, frequency, monetary
FROM RFM Where customer_grp = "At Risk" ORDER BY monetary DESC LIMIT 10;