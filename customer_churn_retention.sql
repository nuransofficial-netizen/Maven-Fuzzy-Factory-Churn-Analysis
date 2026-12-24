--Finding each customers first purchase date
With first_purchase AS (
	SELECT
		user_id,
		MIN(created_at::date) AS first_order_date
	FROM orders
	GROUP BY user_id
)
SELECT
	o.user_id,
	fp.first_order_date,
	--Grouping each customer first purchase by month
	DATE_TRUNC('month',fp.first_order_date)::date AS cohort_month,
	(o.price_usd-o.cogs_usd) AS gross_profit,
	--Measure time between orders and flag repeat purchases
	(o.created_at::date-fp.first_order_date) as days_since_first_order,
	CASE
		WHEN (o.created_at::date-fp.first_order_date)>0 THEN 1
		ELSE 0
	END AS is_repeat_purchase
FROM orders o
JOIN first_purchase fp ON o.user_id=fp.user_id
ORDER BY o.user_id,o.created_at;