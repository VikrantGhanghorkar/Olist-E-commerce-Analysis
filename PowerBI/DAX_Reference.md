# Power BI DAX reference

This file records the core measures and calculated-column logic used by the report. It is a project reference, not a full DAX training guide.

## Order and sales measures

```dax
Total Orders =
DISTINCTCOUNT(FactOrders[order_id])

Delivered Orders =
CALCULATE(
    [Total Orders],
    FactOrders[order_status] = "delivered"
)

Cancelled Orders =
CALCULATE(
    [Total Orders],
    FactOrders[order_status] = "canceled"
)

Cancellation Rate =
DIVIDE([Cancelled Orders], [Total Orders], 0)

Gross Product Sales =
CALCULATE(
    SUM(FactOrderItems[price]),
    FactOrders[order_status] = "delivered"
)

Total Freight =
CALCULATE(
    SUM(FactOrderItems[freight_value]),
    FactOrders[order_status] = "delivered"
)

Average Order Value =
DIVIDE([Gross Product Sales], [Delivered Orders])

Total Payment Value =
CALCULATE(
    SUM(FactPayments[payment_value]),
    FactOrders[order_status] = "delivered"
)

Delivery Rate =
DIVIDE([Delivered Orders], [Total Orders], 0)
```

The monetary measures are in BRL. Gross Product Sales is item price only and excludes freight. Average Order Value is the average of delivered order-level item-price totals.

## Delivery measures (timestamp-based)

```dax
Late Delivered Orders =
CALCULATE(
    [Total Orders],
    FILTER(
        FactOrders,
        FactOrders[order_status] = "delivered"
            && NOT ISBLANK(FactOrders[order_delivered_customer_timestamp])
            && NOT ISBLANK(FactOrders[order_estimated_delivery_timestamp])
            && FactOrders[order_delivered_customer_timestamp]
                > FactOrders[order_estimated_delivery_timestamp]
    )
)

On Time or Early Orders =
CALCULATE(
    [Total Orders],
    FILTER(
        FactOrders,
        FactOrders[order_status] = "delivered"
            && NOT ISBLANK(FactOrders[order_delivered_customer_timestamp])
            && NOT ISBLANK(FactOrders[order_estimated_delivery_timestamp])
            && FactOrders[order_delivered_customer_timestamp]
                <= FactOrders[order_estimated_delivery_timestamp]
    )
)

Late Delivery Rate =
DIVIDE(
    [Late Delivered Orders],
    [Late Delivered Orders] + [On Time or Early Orders],
    0
)
```

The denominator excludes delivered orders missing either required delivery timestamp. Date-only columns remain available for calendar relationships; the original timestamp columns are used for within-day comparisons.

## Review measures

```dax
Average Review Score =
AVERAGE(FactReviews[review_score])

Total Reviews =
COUNTROWS(FactReviews)

Average Review Score by Product Category =
CALCULATE(
    AVERAGE(FactReviews[review_score]),
    TREATAS(
        VALUES(FactOrderItems[order_id]),
        FactReviews[order_id]
    )
)

Reviews by Product Category =
CALCULATE(
    [Total Reviews],
    TREATAS(
        VALUES(FactOrderItems[order_id]),
        FactReviews[order_id]
    )
)
```

`Average Review Score` is review-record-weighted because it averages rows in `FactReviews`. SQL Q15 instead calculates a mean review score within each order, then averages those order-level means. On this extract, the review-record-weighted means (4.293718 on-time/early; 2.566494 late) and order-weighted means (4.294292; 2.566506) both round to 4.29 and 2.57. They are not mathematically identical.

For an order-weighted measure aligned with SQL Q15, the following is an optional alternative. It is a documented option, not a claim that this additional measure is already present in the saved PBIX:

```dax
Average Order-Level Review Score =
AVERAGEX(
    VALUES(FactOrders[order_id]),
    CALCULATE(AVERAGE(FactReviews[review_score]))
)
```

The `TREATAS` measures transfer the order IDs associated with the selected product category to the review table. The category average still averages review records, not one pre-averaged score per distinct order. If an order has multiple review records, each record contributes to the category average; a review can also be associated with multiple product categories when one order contains items from more than one category.

## Delivery Performance calculated column

```dax
Delivery Performance =
SWITCH(
    TRUE(),
    FactOrders[order_status] <> "delivered",
        "Not Delivered",
    ISBLANK(FactOrders[order_delivered_customer_timestamp])
        || ISBLANK(FactOrders[order_estimated_delivery_timestamp]),
        "Delivery Date Unavailable",
    FactOrders[order_delivered_customer_timestamp]
        <= FactOrders[order_estimated_delivery_timestamp],
        "On Time / Early",
    "Late"
)
```

## Date roles

`DimDate[Date]` is actively related to `FactOrders[order_purchase_date]`. Approval, carrier handover, customer delivery and estimated delivery dates are inactive date relationships. Measures that use an alternate date role use `USERELATIONSHIP`.

## Model interpretation

The model has multiple fact tables at different grains: one row per order, order item, payment sequence and review record. Avoid aggregating measures across these grains without controlling for row multiplication. Use distinct order counts where the business question asks for orders rather than item or payment rows.
