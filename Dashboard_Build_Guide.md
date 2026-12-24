# Power BI Dashboard Build Guide

## Model relationships
Use Model view and create:
- Customers[customer_id] 1 -> * Orders[customer_id]
- Orders[order_id] 1 -> * Order_Items[order_id]
- Products[product_id] 1 -> * Order_Items[product_id]
- Calendar[Date] 1 -> * Orders[order_date]

Use single-direction filtering from dimensions to facts. Set date columns to Date type and discount_pct to Decimal Number.

## Suggested report pages
### Page 1 — Executive Overview
- KPI cards: Net Revenue, Total Orders, Total Customers, Average Order Value, Repeat Purchase Rate
- Line chart: Net Revenue by Calendar[Year-Month]
- Bar chart: Revenue by Products[category]
- Donut: Orders by Orders[order_status]
- Slicers: Calendar[Year], Customers[city], Orders[payment_method]

### Page 2 — Customer Insights
- KPI cards: Total Customers, Repeat Customers, Repeat Purchase Rate
- Bar chart: customer count by city
- Table: customer name, city, order count, lifetime value (create measures or use SQL customer summary)
- Column chart: active customers by month

### Page 3 — Product & Order Performance
- Bar chart: top products by Net Revenue
- Matrix: category > product with revenue and units sold
- Donut: revenue by payment method
- Column chart: order value bands

## Design recommendations
- Canvas: 16:9
- Theme: clean white or dark navy with one accent colour
- Use consistent currency formatting (₹, 2 decimals) and percentage formatting.
- Add a page title, last refresh date, and slicers with clear labels.
- Verify every visual responds to date, city, and payment filters.

## Important
This repository includes the datasets, SQL schema, SQL analysis queries, DAX measures, and build instructions. A `.pbix` report file is not included because Power BI Desktop is a proprietary application and must be saved from Power BI itself. Build the report using the steps above, then add your `.pbix` to this folder once created.
