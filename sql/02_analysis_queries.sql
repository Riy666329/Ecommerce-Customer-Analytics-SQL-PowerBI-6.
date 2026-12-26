-- E-Commerce Customer Analytics | SQL Analysis Pack
USE ecommerce_analytics;

-- Q1. Overall business KPIs (AOV is calculated once per delivered order)
WITH order_totals AS (
    SELECT o.order_id, o.customer_id,
           SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)) AS order_value
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id, o.customer_id
)
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    ROUND(SUM(order_value), 2) AS net_revenue,
    ROUND(AVG(order_value), 2) AS average_order_value
FROM order_totals;

-- Q2. Monthly revenue trend
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
       ROUND(SUM(oi.quantity * oi.unit_price * (1 - oi.discount_pct)),2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.order_status='Delivered'
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY order_month;

-- Q3. Top 10 products by revenue
SELECT p.product_name, p.category,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)),2) AS revenue,
       SUM(oi.quantity) AS units_sold
FROM order_items oi
JOIN products p ON oi.product_id=p.product_id
JOIN orders o ON oi.order_id=o.order_id
WHERE o.order_status='Delivered'
GROUP BY p.product_id,p.product_name,p.category
ORDER BY revenue DESC LIMIT 10;

-- Q4. Revenue by category
SELECT p.category,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)),2) AS revenue
FROM order_items oi JOIN products p ON oi.product_id=p.product_id
JOIN orders o ON oi.order_id=o.order_id
WHERE o.order_status='Delivered'
GROUP BY p.category ORDER BY revenue DESC;

-- Q5. Customer lifetime value (historical net revenue)
SELECT c.customer_id,c.customer_name,c.city,
       COUNT(DISTINCT o.order_id) AS total_orders,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)),2) AS lifetime_value
FROM customers c
JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.order_status='Delivered'
GROUP BY c.customer_id,c.customer_name,c.city
ORDER BY lifetime_value DESC;

-- Q6. Repeat purchase rate
WITH customer_orders AS (
  SELECT customer_id, COUNT(DISTINCT order_id) AS order_count
  FROM orders WHERE order_status='Delivered' GROUP BY customer_id
)
SELECT COUNT(*) AS purchasing_customers,
       SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(100.0*SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)/COUNT(*),2) AS repeat_purchase_rate_pct
FROM customer_orders;

-- Q7. RFM segmentation (Recency, Frequency, Monetary)
WITH customer_metrics AS (
  SELECT o.customer_id,
         DATEDIFF((SELECT MAX(order_date) FROM orders WHERE order_status='Delivered'), MAX(o.order_date)) AS recency_days,
         COUNT(DISTINCT o.order_id) AS frequency,
         SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)) AS monetary
  FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
  WHERE o.order_status='Delivered'
  GROUP BY o.customer_id
)
SELECT customer_id,recency_days,frequency,ROUND(monetary,2) AS monetary_value,
       CASE
         WHEN recency_days <= 90 AND frequency >= 5 THEN 'Champions'
         WHEN recency_days <= 180 AND frequency >= 3 THEN 'Loyal Customers'
         WHEN recency_days > 365 AND frequency = 1 THEN 'At Risk / One-time'
         WHEN frequency = 1 THEN 'New Customers'
         ELSE 'Potential Loyalists'
       END AS customer_segment
FROM customer_metrics
ORDER BY monetary_value DESC;

-- Q8. City-wise performance
SELECT c.city, COUNT(DISTINCT o.order_id) AS orders,
       COUNT(DISTINCT c.customer_id) AS customers,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)),2) AS revenue
FROM customers c JOIN orders o ON c.customer_id=o.customer_id
JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.order_status='Delivered'
GROUP BY c.city ORDER BY revenue DESC;

-- Q9. Payment method mix
SELECT o.payment_method, COUNT(DISTINCT o.order_id) AS orders,
       ROUND(SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)),2) AS revenue
FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
WHERE o.order_status='Delivered'
GROUP BY o.payment_method ORDER BY revenue DESC;

-- Q10. Cancellation and return rates
SELECT order_status, COUNT(*) AS order_count,
       ROUND(100.0*COUNT(*)/(SELECT COUNT(*) FROM orders),2) AS pct_of_all_orders
FROM orders GROUP BY order_status;

-- Q11. Monthly active customers
SELECT DATE_FORMAT(order_date,'%Y-%m') AS order_month,
       COUNT(DISTINCT customer_id) AS active_customers
FROM orders WHERE order_status='Delivered'
GROUP BY DATE_FORMAT(order_date,'%Y-%m') ORDER BY order_month;

-- Q12. Customers with no delivered orders
SELECT c.customer_id,c.customer_name,c.city
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id AND o.order_status='Delivered'
WHERE o.order_id IS NULL;

-- Q13. Average discount by category
SELECT p.category, ROUND(AVG(oi.discount_pct)*100,2) AS avg_discount_pct
FROM order_items oi JOIN products p ON oi.product_id=p.product_id
JOIN orders o ON oi.order_id=o.order_id
WHERE o.order_status='Delivered'
GROUP BY p.category ORDER BY avg_discount_pct DESC;

-- Q14. Order value bands
WITH order_values AS (
 SELECT o.order_id,SUM(oi.quantity*oi.unit_price*(1-oi.discount_pct)) AS order_value
 FROM orders o JOIN order_items oi ON o.order_id=oi.order_id
 WHERE o.order_status='Delivered' GROUP BY o.order_id
)
SELECT CASE WHEN order_value < 1000 THEN 'Under 1K'
            WHEN order_value < 5000 THEN '1K-5K'
            WHEN order_value < 15000 THEN '5K-15K'
            ELSE '15K+' END AS order_band,
       COUNT(*) AS order_count
FROM order_values GROUP BY order_band;

-- Q15. Cohort-style signup year vs first purchase year
WITH first_purchase AS (
 SELECT customer_id, MIN(order_date) AS first_order_date
 FROM orders WHERE order_status='Delivered' GROUP BY customer_id
)
SELECT YEAR(c.signup_date) AS signup_year,
       YEAR(fp.first_order_date) AS first_purchase_year,
       COUNT(*) AS customers
FROM customers c JOIN first_purchase fp ON c.customer_id=fp.customer_id
GROUP BY YEAR(c.signup_date),YEAR(fp.first_order_date)
ORDER BY signup_year,first_purchase_year;
