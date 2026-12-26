# Power BI Data Model

Load the four CSV files from `data/` and create these one-to-many relationships (single-direction filtering):

| One side | Many side | Key |
|---|---|---|
| Customers | Orders | customer_id |
| Orders | Order_Items | order_id |
| Products | Order_Items | product_id |
| Calendar | Orders | Date -> order_date |

Set `Orders[order_date]`, `Customers[signup_date]`, and `Calendar[Date]` to Date. Set `Order_Items[discount_pct]` to Decimal Number; values such as `0.10` mean a 10% discount. Mark Calendar as the date table.

Do not create a direct Customers-to-Order_Items or Products-to-Orders relationship; use the bridge through Orders and Order_Items shown above.
