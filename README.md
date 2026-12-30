# E-Commerce Customer Analytics & Retention Dashboard

**Tools:** MySQL 8.0 + Microsoft Power BI  
**Project type:** Business Intelligence / Data Analytics portfolio project  
**Dataset:** Synthetic, reproducible sample data (not real customer records)

## Business problem
An online retailer wants to understand revenue performance, customer repeat behaviour, product performance, and order outcomes. This project uses SQL to prepare business insights and Power BI to present them interactively.

## Dataset
| File | Rows | Description |
|---|---:|---|
| customers.csv | 600 | Customer profile, city, signup date |
| products.csv | 100 | Product catalogue, category, unit price |
| orders.csv | 3500 | Order date, customer, status, payment method |
| order_items.csv | 6182 | Products per order, quantity, price, discount |

All names and emails are fictional. Revenue is calculated from delivered orders as quantity × unit price × (1 − discount).

## Repository structure
```text
ecommerce_customer_analytics_sql_powerbi/
├── data/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   └── order_items.csv
├── sql/
│   ├── 01_schema.sql
│   └── 02_analysis_queries.sql
├── powerbi/
│   ├── DAX_measures.md
│   └── Dashboard_Build_Guide.md
└── README.md
```

## Setup — MySQL Workbench
1. Install/start MySQL Server 8.0 and open MySQL Workbench.
2. Run `sql/01_schema.sql`.
3. Import each CSV into its matching table using **Table Data Import Wizard**. Keep the column order and data types aligned with the schema.
4. Run `sql/02_analysis_queries.sql` query by query.
5. Validate row counts and ensure the foreign-key relationships imported correctly.

## Setup — Power BI
1. Open Power BI Desktop (Windows) or an available Power BI environment that supports importing CSV files.
2. Get Data → Text/CSV and load all four CSV files from `data/`.
3. Set up the relationships described in `powerbi/Dashboard_Build_Guide.md`.
4. Add the measures from `powerbi/DAX_measures.md`.
5. Build the three report pages described in the dashboard guide.
6. Save the report as `Ecommerce_Customer_Analytics.pbix` and add it to this repository if you have Power BI Desktop.

## Key analysis questions
- How is net revenue changing month over month?
- Which product categories and products generate the most revenue?
- What proportion of customers make repeat purchases?
- Which cities contribute the most revenue?
- What are the cancellation and return rates?
- Which customers have the highest historical lifetime value?

## SQL concepts demonstrated
Joins, aggregations, GROUP BY, CASE, CTEs, subqueries, date functions, conditional aggregation, customer segmentation, and ranking with ORDER BY/LIMIT.

## Power BI concepts demonstrated
Data modelling, one-to-many relationships, DAX measures, date table, KPI cards, trend charts, slicers, cross-filtering, and multi-page reporting.

## Limitations
- This is synthetic practice data, not a real company's performance.
- Future revenue, churn, and customer behaviour are not forecasted.
- Historical customer lifetime value is descriptive, not a prediction.
- The `.pbix` file is not generated in this package; Power BI report creation and saving must be done in Power BI.

## Resume-ready project description
**E-Commerce Customer Analytics & Retention Dashboard | MySQL, Power BI**
- Designed a relational analytics dataset covering customers, products, orders, and order items.
- Wrote SQL queries using joins, CTEs, aggregations, and CASE statements to analyze revenue, repeat purchases, customer lifetime value, and order outcomes.
- Designed a three-page Power BI dashboard with DAX KPI definitions, monthly revenue trends, category performance, and customer insights to demonstrate data-driven business analysis.
## Data note
The dataset is generated for portfolio demonstration. Do not represent it as confidential, production, or company data.
