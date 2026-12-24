# Power BI DAX Measures

Create these measures after loading the four CSV tables and creating relationships.

```DAX
Net Revenue =
SUMX (
    FILTER ( Orders, Orders[order_status] = "Delivered" ),
    CALCULATE (
        SUMX (
            Order_Items,
            Order_Items[quantity] * Order_Items[unit_price] * ( 1 - Order_Items[discount_pct] )
        )
    )
)

Total Orders =
CALCULATE ( DISTINCTCOUNT ( Orders[order_id] ), Orders[order_status] = "Delivered" )

Total Customers =
CALCULATE ( DISTINCTCOUNT ( Orders[customer_id] ), Orders[order_status] = "Delivered" )

Units Sold =
CALCULATE ( SUM ( Order_Items[quantity] ), Orders[order_status] = "Delivered" )

Average Order Value =
DIVIDE ( [Net Revenue], [Total Orders] )

Repeat Customers =
COUNTROWS (
    FILTER (
        VALUES ( Orders[customer_id] ),
        CALCULATE ( DISTINCTCOUNT ( Orders[order_id] ), Orders[order_status] = "Delivered" ) > 1
    )
)

Repeat Purchase Rate =
DIVIDE ( [Repeat Customers], [Total Customers] )

Cancelled Orders =
CALCULATE ( DISTINCTCOUNT ( Orders[order_id] ), Orders[order_status] = "Cancelled" )

Cancellation Rate =
DIVIDE ( [Cancelled Orders], DISTINCTCOUNT ( Orders[order_id] ) )

Returned Orders =
CALCULATE ( DISTINCTCOUNT ( Orders[order_id] ), Orders[order_status] = "Returned" )

Return Rate =
DIVIDE ( [Returned Orders], DISTINCTCOUNT ( Orders[order_id] ) )

Previous Month Revenue =
CALCULATE ( [Net Revenue], DATEADD ( 'Calendar'[Date], -1, MONTH ) )

Revenue MoM % =
DIVIDE ( [Net Revenue] - [Previous Month Revenue], [Previous Month Revenue] )

Customer Count (Selected Period) =
DISTINCTCOUNT ( Orders[customer_id] )
```

## Calendar table (Modeling > New table)
```DAX
Calendar =
ADDCOLUMNS (
    CALENDAR ( MIN ( Orders[order_date] ), MAX ( Orders[order_date] ) ),
    "Year", YEAR ( [Date] ),
    "Month", FORMAT ( [Date], "MMM" ),
    "Month Number", MONTH ( [Date] ),
    "Year-Month", FORMAT ( [Date], "YYYY-MM" )
)
```
Sort Calendar[Month] by Calendar[Month Number]. Mark Calendar as the date table.
