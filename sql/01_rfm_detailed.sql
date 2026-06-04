WITH 
-- Последняя дата в данных (принимаем за "сегодня")
max_date AS (
  SELECT MAX(order_purchase_timestamp) AS last_date
  FROM `groovy-analyst-498418-a6.olist_raw.orders`
),

-- Собираем метрики по каждому клиенту
customer_metrics AS (
  SELECT 
    c.customer_unique_id,
    -- Recency: дней с последней покупки
    DATE_DIFF(DATE((SELECT last_date FROM max_date)), 
              DATE(MAX(o.order_purchase_timestamp)), DAY) AS recency,
    -- Frequency: количество заказов
    COUNT(DISTINCT o.order_id) AS frequency,
    -- Monetary: сумма всех платежей
    SUM(p.payment_value) AS monetary
  FROM `groovy-analyst-498418-a6.olist_raw.orders` o
  JOIN `groovy-analyst-498418-a6.olist_raw.customers` c 
    ON o.customer_id = c.customer_id
  JOIN `groovy-analyst-498418-a6.olist_raw.order_payments` p 
    ON o.order_id = p.order_id
  GROUP BY c.customer_unique_id
),

-- Добавляем RFM ранги (1 лучший, 4 худший)
rfm_scores AS (
  SELECT 
    customer_unique_id,
    recency,
    frequency,
    monetary,
    NTILE(4) OVER (ORDER BY recency DESC) AS r_score,
    NTILE(4) OVER (ORDER BY frequency ASC) AS f_score,
    NTILE(4) OVER (ORDER BY monetary ASC) AS m_score
  FROM customer_metrics
)

-- Итоговая таблица с сегментами
SELECT 
  customer_unique_id,
  recency,
  frequency,
  ROUND(monetary, 2) AS monetary,
  r_score,
  f_score,
  m_score,
  CONCAT(CAST(r_score AS STRING), CAST(f_score AS STRING), CAST(m_score AS STRING)) AS rfm_score,
  CASE 
    WHEN r_score <= 2 AND f_score >= 3 AND m_score >= 3 THEN 'Champions'
    WHEN r_score <= 2 AND f_score >= 2 AND m_score >= 2 THEN 'Loyal'
    WHEN r_score <= 2 AND f_score <= 2 AND m_score <= 2 THEN 'New'
    WHEN r_score >= 3 AND f_score >= 3 THEN 'Hibernating'
    WHEN r_score >= 3 AND f_score <= 2 THEN 'Lost'
    ELSE 'Regular'
  END AS segment
FROM rfm_scores
ORDER BY monetary DESC
LIMIT 100