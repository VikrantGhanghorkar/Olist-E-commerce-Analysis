# Power BI report — Olist E-commerce Analysis

`Olist_Ecommerce_Analysis.pbix` contains the final three-page report:

1. **Executive Overview** — total orders, delivered orders, delivered gross product sales, unique customers and overall cancellation rate; monthly delivered sales; top product categories; order status distribution.
2. **Sales & Operations** — delivered payment value, average order value, freight, delivery rate; monthly order volume; payment-method value distribution; top sellers by gross product sales.
3. **Customer Experience** — average review score, total reviews and late-delivery rate; review distribution; review score by delivery performance; category review proxy; monthly cancellation rate.

## From the imported relational model to the analytical model

The eight SQL Server source tables were initially imported into Power BI with their source relationships. At this stage, the tables were still normalized source entities; fact and dimension roles had not yet been assigned. The initial model view exposed a key modelling issue: Power BI inferred a one-to-one relationship between `customers.customer_id` and `orders.customer_id` because `customer_id` is unique in both source tables in this extract. That relationship links each order to its order-associated customer record, but it does not identify the same person across repeat orders. `customer_unique_id` is the underlying-person identifier.

The source tables were therefore retained as Power Query staging queries (with Enable Load disabled), and separate analytical tables were prepared:

| Table | Role | Grain / key |
|---|---|---|
| `FactOrders` | Fact | One row per order; `order_id` |
| `FactOrderItems` | Fact | One row per order line; source key `(order_id, order_item_id)` |
| `FactPayments` | Fact | One row per payment sequence; source key `(order_id, payment_sequential)` |
| `FactReviews` | Fact | One row per review record; source key `(order_id, review_id)` |
| `DimCustomer` | Dimension | One row per `customer_unique_id` (96,096 distinct people) |
| `DimProduct` | Dimension | One row per `product_id`; English category label merged from the translation lookup |
| `DimSeller` | Dimension | One row per `seller_id` |
| `DimDate` | Dimension | One row per calendar date, with year/quarter/month and chronological sort attributes |

`DimCustomer` intentionally contains only `customer_unique_id`. The project checked for multiple locations associated with the same underlying customer and did not assign an arbitrary city/state/ZIP to a person. `FactOrders` was merged with the customer staging query on `customer_id` to bring `customer_unique_id` onto each order. `DimProduct` was prepared by merging the product-category translation lookup into products. `FactOrderItems`, `FactPayments` and `FactReviews` retain their own process grains; `DimSeller` provides seller attributes.

## Final model structure

The final Power BI model is a **star-schema-informed multi-fact constellation (galaxy) model**, not a single-fact star schema. It has four fact tables and four dimensions. `FactOrders` is the order-header transaction fact and acts as the shared order hub for the finer-grain item, payment and review facts. Fact/dimension classification is based on each table's grain and analytical role, not simply whether it is a parent or child in the relationship diagram.

Final relationships use one-to-many cardinality and single-direction filtering:

- `DimCustomer[customer_unique_id]` → `FactOrders[customer_unique_id]`.
- `DimProduct[product_id]` → `FactOrderItems[product_id]`.
- `DimSeller[seller_id]` → `FactOrderItems[seller_id]`.
- `FactOrders[order_id]` → `FactOrderItems[order_id]`, `FactPayments[order_id]` and `FactReviews[order_id]`.
- `DimDate[Date]` → `FactOrders[order_purchase_date]` is active. Approval, carrier handover, customer delivery and estimated delivery use separate inactive date-role relationships activated in measures with `USERELATIONSHIP`.

`DimDate` contains `Date`, `Year`, `Quarter`, `Month Number`, `Month`, `Year Month`, `Year Month Sort`, `Day`, `Day Name` and `Day Number`. `Year Month` is sorted by `Year Month Sort` (`Year * 100 + Month Number`) to maintain chronological order. Date-only order fields support calendar relationships; original Date/Time timestamps remain in `FactOrders` for accurate delivery classification.

The category-level review measures use `TREATAS` to transfer order IDs associated with the selected product category to `FactReviews`. This is needed because a single-direction product filter does not travel backwards from `FactOrderItems` through the order hub into `FactReviews`. Category review scores remain order-level proxies, not SKU-level ratings; a multi-category order can contribute its review to more than one category.

## Modelling diagrams

- [`Screenshots/PowerBI_Initial_Imported_Model.png`](Screenshots/PowerBI_Initial_Imported_Model.png) — genuine screenshot of the initial imported Power BI relationship view, before analytical reshaping.
- [`Screenshots/PowerBI_Analytical_Model.png`](Screenshots/PowerBI_Analytical_Model.png) — final Power BI analytical model.
- [`../SQL/Screenshots/SQL_Server_Source_Relationship_Diagram.png`](../SQL/Screenshots/SQL_Server_Source_Relationship_Diagram.png) — SQL Server relational schema designed and implemented during the project. It is a separate database-layer diagram.

The modelling sequence and rationale are documented in `../Documentation/Project_Report.pdf`. The PBIX remains the interactive source of truth.

## Refreshing the report

1. Open the PBIX in Power BI Desktop.
2. Update the SQL Server data source to your local SQL Server instance and `OlistEcommerceDB` database.
3. Confirm that the eight source tables and the category lookup correction described in `../Documentation/Source_Information.md` are available.
4. Refresh the model.
5. Validate order, sales, payment, delivery and review measures against the SQL result definitions before republishing.

See `DAX_Reference.md` for representative measure definitions and `Validation_Note.md` for reconciliation and interpretation notes. Dashboard screenshots are supporting captures; the PBIX is the interactive source of truth.
