-- Data quality checks | Run after importing all four CSV files
USE ecommerce_analytics;

-- Expected row counts: customers 600, products 100, orders 3500, order_items 6182
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;

-- Orphan orders (expected: 0)
SELECT COUNT(*) AS orphan_orders
FROM orders o LEFT JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Orphan order items (expected: 0)
SELECT COUNT(*) AS orphan_order_items
FROM order_items oi LEFT JOIN orders o ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Orphan products (expected: 0)
SELECT COUNT(*) AS orphan_products
FROM order_items oi LEFT JOIN products p ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Invalid discounts (expected: 0; discounts are stored as fractions from 0 to 0.20)
SELECT COUNT(*) AS invalid_discount_rows
FROM order_items
WHERE discount_pct < 0 OR discount_pct > 1;
