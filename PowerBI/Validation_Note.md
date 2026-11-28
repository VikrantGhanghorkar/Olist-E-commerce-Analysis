# Power BI validation note

The latest saved PBIX is `Olist_Ecommerce_Analysis.pbix`. Its report definition contains three pages: Executive Overview, Sales & Operations and Customer Experience. The saved Executive Overview card references `_Measures[Cancellation Rate]` (the final KPI substitution), and the saved currency visuals use Brazilian Real formatting.

## Core reconciliation targets

| Metric | Expected result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Delivery rate | 97.02% |
| Cancelled orders | 625 |
| Overall order cancellation rate | 0.63% |
| Delivered gross product sales | R$13,221,498.11 |
| Total delivered freight | R$2,198,275.64 |
| Delivered payment value | R$15,422,461.77 |
| Average delivered order product value | R$137.04 |
| Unique customers in customer dimension | 96,096 |
| Customers with delivered orders | 93,358 |
| Late orders among delivered orders with both timestamps | 7,826 / 96,470 (8.11%) |
| On-time/early orders among dated delivered orders | 88,644 / 96,470 (91.89%) |
| Review records / average score | 99,224 / 4.09 |

## Delivery timestamp alignment

Delivery classification must use `order_delivered_customer_timestamp` and `order_estimated_delivery_timestamp` (Date/Time), not the Date-only relationship columns. The Date-only columns are used for the calendar model. Using Date-only values can classify same-calendar-day late deliveries incorrectly and changes the late rate and review comparison.

## Review-score aggregation grain

The documented `Average Review Score` measure averages review rows. When grouped by Delivery Performance, the source extract contains 88,653 on-time/early review rows across 88,163 orders and 7,700 late review rows across 7,661 orders. SQL Q15 first averages review scores within each order, then averages orders. Review-row-weighted averages are 4.293718 (on-time/early) and 2.566494 (late); order-weighted averages are 4.294292 and 2.566506. Both round to 4.29 and 2.57, respectively, but the measures have different weighting. Use the optional `Average Order-Level Review Score` DAX reference measure for exact SQL Q15-style weighting.

## Review-category calculation

Category-level review results are review-record-weighted order-level proxies: `TREATAS` passes the order IDs associated with items in the selected category to `FactReviews`, and `AVERAGE` operates over the resulting review records. Multiple review records for an order each contribute to the category average, and a multi-category order can contribute its review records to more than one category. Do not describe the chart as SKU-specific or equal-weight-per-order ratings.

## Final screenshot reconciliation

The three static dashboard images in `Screenshots/` show the final Power BI report pages. The Executive Overview shows the final 0.63% Order Cancellation Rate KPI. The Sales & Operations page shows exactly ten sellers in the Top 10 Sellers by Gross Product Sales visual, with no internal scrollbar or hover tooltip obscuring the KPI cards. The Customer Experience page reflects the timestamp-based delivery classification and the final category-level review visual.

The PBIX remains the interactive source of truth. Recheck the model after refreshing against a different SQL Server instance or database.

## Model architecture validation

The final semantic model contains four fact tables (`FactOrders`, `FactOrderItems`, `FactPayments`, `FactReviews`) and four dimensions (`DimCustomer`, `DimProduct`, `DimSeller`, `DimDate`). The model is a star-schema-informed multi-fact constellation rather than a single-fact star schema. `FactOrders` is the order-header transaction fact and shared hub; item, payment and review records retain their own grains.

The initial Power BI import inferred a one-to-one `customers.customer_id` to `orders.customer_id` relationship because that identifier is unique in both source tables in this extract. The analytical customer dimension therefore uses distinct `customer_unique_id` values (96,096) to represent underlying people. `FactOrders` receives `customer_unique_id` through a Power Query merge on `customer_id`.

Final dimension-to-fact relationships use single-direction filtering. `DimDate[Date]` has an active purchase-date relationship and inactive relationships for alternate order-date roles. Original Date/Time delivery timestamps are retained for the Delivery Performance classification; Date-only fields are used for calendar relationships. Category-level review measures use `TREATAS` to pass the relevant order IDs from item rows to order reviews.

## Validation boundary

The source-data calculations, documented SQL definitions and supplied static report screenshots were reconciled for this audit. The PBIX was not opened, refreshed and recalculated in Power BI Desktop during this pass. Before publishing after a data-source change, open the PBIX in Desktop, refresh it against the target SQL Server database, and confirm the displayed measures against the reconciliation targets above. The optional order-level review measure should only be described as implemented after it has actually been added and checked in the PBIX.
