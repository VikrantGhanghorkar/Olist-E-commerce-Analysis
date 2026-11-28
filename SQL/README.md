# SQL scripts — Olist E-commerce Analysis

Run the scripts in the `OlistEcommerceDB` database after importing the eight source CSVs into tables named `customers`, `orders`, `order_items`, `order_payments`, `order_reviews`, `products`, `sellers` and `product_category_translation` (dbo schema used in the project).

| File | Contents |
|---|---|
| `01_Data_Integrity_Checks.sql` | DQ-01 NULL/completeness profiles; DQ-02 primary and composite key checks; DQ-03 orphan/reference checks; DQ-04 order status and timestamp coverage; DQ-05 product-category translation coverage. |
| `02_Data_Quality_Profiling.sql` | Q01 marketplace activity; Q02 order status; Q03 month-by-month order/sales pattern; Q04 average delivered order value; Q05 customer-state contribution. |
| `03_Customer_Analysis.sql` | Q06 customer records vs underlying customers; Q07 one-time/repeat purchasers; Q08 monthly new/returning active customers; Q09 customer-level RFM profile. |
| `04_Product_Performance.sql` | Q10 category contribution to delivered gross product sales; Q11 top products by delivered gross product sales. |
| `05_Customer_Experience.sql` | Q12 delivery reliability; Q13 payment method; Q14 review distribution; Q15 late-delivery/review-score association. |

## Relational schema designed in SQL Server

The relationship diagram in [`Screenshots/SQL_Server_Source_Relationship_Diagram.png`](Screenshots/SQL_Server_Source_Relationship_Diagram.png) records the SQL Server schema designed during this project from the eight imported CSV tables. It is not a schema supplied by the dataset publisher and should not be confused with the later Power BI analytical model.

**Single-column primary keys**
- `customers.customer_id`
- `orders.order_id`
- `products.product_id`
- `sellers.seller_id`
- `product_category_translation.product_category_name`

**Composite primary keys**
- `order_items (order_id, order_item_id)` — an order can contain multiple item lines, so `order_id` alone is not unique.
- `order_payments (order_id, payment_sequential)` — an order can contain multiple payment entries, so `order_id` alone is not unique.
- `order_reviews (review_id, order_id)` — the implemented schema uses the review/order pair.

**Foreign-key relationships**
- `orders.customer_id` → `customers.customer_id`
- `order_items.order_id` → `orders.order_id`
- `order_items.product_id` → `products.product_id`
- `order_items.seller_id` → `sellers.seller_id`
- `order_payments.order_id` → `orders.order_id`
- `order_reviews.order_id` → `orders.order_id`
- `products.product_category_name` → `product_category_translation.product_category_name`

`01_Data_Integrity_Checks.sql` includes NULL/duplicate checks for the selected keys and orphan-reference checks for these relationships. The SQL Server schema is the database layer; the separate Power BI analytical model is built later from these tables in Power Query.

## Execution notes

- Select `OlistEcommerceDB` in SSMS before running the scripts.
- The scripts use SQL Server syntax, `GO` batch separators and `CREATE OR ALTER VIEW` statements.
- The two missing category mappings described in `../Documentation/Source_Information.md` are expected to have been added to the SQL Server translation lookup before the final translation-coverage validation.
- The category-mapping correction was performed in the SQL Server lookup table and is documented in the project report; it is not an INSERT query in these five final analysis scripts.
- Stakeholder actions and recommendations are in a separate PDF/DOCX under `Documentation/`, not a SQL question.
- Q09 RFM provides Recency, Frequency and Monetary Value descriptors; it does not calculate RFM scores or predict future purchases.
- Q15 computes an average review score per order first, then averages across eligible orders in each delivery group.
