# Data Dictionary

- customers: one row per customer; `customer_id` is the primary key.
- products: one row per product; `product_id` is the primary key.
- orders: one row per order; `order_id` is the primary key; `customer_id` references customers.
- order_items: one row per product line in an order; references orders and products.
- discount_pct: decimal fraction (0.10 means 10%).
- order_status: Delivered, Cancelled, or Returned.
- Revenue definition: only Delivered order lines; quantity × unit_price × (1 - discount_pct).
