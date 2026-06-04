WITH first_purchase AS (
  SELECT 
    c.customer_unique_id,
    DATE_TRUNC(DATE(MIN(o.order_purchase_timestamp)), MONTH) AS cohort_month
  FROM `groovy-analyst-498418-a6.olist_raw.orders` o
  JOIN `groovy-analyst-498418-a6.olist_raw.customers` c 
    ON o.customer_id = c.customer_id
  GROUP BY c.customer_unique_id
)

SELECT 
  cohort_month,
  COUNT(DISTINCT customer_unique_id) AS new_customers
FROM first_purchase
GROUP BY cohort_month
ORDER BY cohort_month