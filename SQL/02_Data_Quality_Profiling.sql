--PART A | Understand overall business performance
--Q01  How much marketplace activity is represented in the dataset?
--Management wants a concise snapshot of the activity represented by the supplied data.

CREATE OR ALTER VIEW marketplace_activity_of_dataset AS
SELECT
    'Total orders (all statuses)' AS metric_name,
    COUNT(*) AS metric_value
FROM orders
UNION ALL
SELECT
    'Delivered orders (order_status = delivered)',
    COUNT(*)
FROM orders
WHERE order_status = 'delivered'
UNION ALL
SELECT
    'Distinct people - customer_unique_id (all orders)',
    COUNT(DISTINCT customer_unique_id)
FROM customers
UNION ALL
SELECT
    'Distinct people - customer_unique_id (delivered orders)',
    COUNT(DISTINCT c.customer_unique_id)
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
UNION ALL
SELECT
    'Order-item rows (all orders)',
    COUNT(*)
FROM order_items
UNION ALL
SELECT
    'Order-item rows (delivered orders)',
    COUNT(*)
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
UNION ALL
SELECT
    'Distinct products in transactions (all orders)',
    COUNT(DISTINCT oi.product_id)
FROM order_items oi
UNION ALL
SELECT
    'Distinct products in transactions (delivered orders)',
    COUNT(DISTINCT oi.product_id)
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
UNION ALL
SELECT
    'Distinct sellers in transactions (all orders)',
    COUNT(DISTINCT oi.seller_id)
FROM order_items oi
UNION ALL
SELECT
    'Distinct sellers in transactions (delivered orders)',
    COUNT(DISTINCT oi.seller_id)
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered';

GO

SELECT * FROM marketplace_activity_of_dataset;


/*
Finding:
The dataset contains 99441 orders, including 96478 delivered orders. 
These orders are associated with 96096 distinct customers,
112650 order-item records, 32951 distinct products and 3095 sellers.

Interpretation:
This provides an overall picture of the marketplace activity
represented in the dataset.
*/

---------------------------------------------------------------------------------------------------------------------------------------
--Q02 What does the order-status distribution show?
--Order Status Counts and Share of All Orders
SELECT
    order_status,
    COUNT(*) AS order_count,
    CAST(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders) AS DECIMAL(5,2)) AS percentage_of_all_orders
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

/*
Finding:
The largest order-status group is 'delivered', accounting for
96478 orders (97.02% of all orders). 

Interpretation:
The order-status distribution shows that the overwhelming majority 
of orders in the dataset were delivered. This provides a useful 
overview of order fulfilment outcomes, while the remaining statuses 
represent orders that were cancelled, unavailable, or otherwise not completed.
*/

---------------------------------------------------------------------------------------------------------------------------------------
--Q03  How did delivered order volume and product sales change month by month?
--Management wants to understand the sales pattern over the available history and identify stronger or weaker months.
CREATE OR ALTER VIEW month_by_month_business_pattern AS
WITH order_item_totals AS (
SELECT
    order_id,
    COUNT(*) AS order_item_rows,
    SUM(price) as order_product_sales,
    SUM(freight_value) as order_freight_value
FROM order_items
GROUP BY order_id
),
order_payment_totals AS (
SELECT
    order_id,
    SUM(payment_value) AS order_payment_value
FROM order_payments
GROUP BY order_id
)
SELECT
    DATEFROMPARTS(YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp), 1) AS order_month,
    COUNT(o.order_id) AS all_placed_orders,
    SUM(CASE WHEN o.order_status = 'delivered' THEN oi.order_item_rows ELSE 0 END) AS delivered_order_item_rows,
    SUM(CASE WHEN o.order_status = 'delivered' THEN 1 ELSE 0 END) AS delivered_orders,
    SUM(CASE WHEN o.order_status = 'delivered' THEN oi.order_product_sales ELSE 0 END) AS gross_product_sales,
    SUM(CASE WHEN o.order_status = 'delivered' THEN oi.order_freight_value ELSE 0 END) AS freight_value,
    SUM(CASE WHEN o.order_status = 'delivered' THEN op.order_payment_value ELSE 0 END) AS recorded_payment_value
FROM orders o 
LEFT JOIN order_item_totals oi
    ON o.order_id = oi.order_id
LEFT JOIN order_payment_totals op
    ON o.order_id = op.order_id
GROUP BY 
    DATEFROMPARTS(YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp), 1);

GO

SELECT 
    *,
    RANK() OVER(ORDER BY gross_product_sales DESC) AS month_performance_rank
FROM month_by_month_business_pattern;

/*
Finding:
The strongest month in terms of gross product sales was
November 2017, while September 2018 and October 2018 recorded the lowest sales.

Delivered order volume and product sales varied across
the observed months.

Interpretation:
Comparing monthly performance helps management identify stronger 
and weaker periods and provides a basis for investigating possible 
seasonal patterns. However, monthly variation alone does not 
establish its underlying cause.
*/

---------------------------------------------------------------------------------------------------------------------------------------
--Q04  What is the average value of a delivered order?
--Management wants to understand the typical basket value, not simply the total amount of product sales.
WITH delivered_order_totals AS (
    SELECT
        o.order_id,
        SUM(oi.price) AS order_product_sales
    FROM orders o
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY o.order_id
)
SELECT
    COUNT(order_id) AS eligible_delivered_orders,
    SUM(order_product_sales) AS total_gross_product_sales,
    CAST(AVG(order_product_sales) AS DECIMAL(10,2)) AS average_order_value
FROM delivered_order_totals;


/*
Finding:
The average gross product value per delivered order was
R$137.04, based on 96478 eligible orders.

Interpretation:
average_order_value represents the average value of products purchased
in a delivered order. It is calculated using order-level
totals rather than individual item prices.
*/

---------------------------------------------------------------------------------------------------------------------------------------
--Q05  Which customer states contribute the most delivered orders?
--Management wants a simple geographic view of where delivered customers are located.
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    COUNT(DISTINCT c.customer_unique_id ) AS total_customers,
    CAST(100.0 * COUNT(DISTINCT o.order_id) / 
        (SELECT COUNT(*) FROM orders
        WHERE order_status = 'delivered'
        ) AS DECIMAL(5,2)) AS percentage_of_delivered_orders
FROM orders o 
    INNER JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY customer_state
ORDER BY delivered_orders DESC;


/*
Finding:
SP recorded the highest number of delivered orders,
with 40501 orders and 39156 distinct customers.

Interpretation:
The results show that delivered orders are concentrated 
in certain customer states, with São Paulo contributing 
the highest volume. This helps identify the marketplace's 
strongest geographical markets. However, order volume alone 
does not indicate customer loyalty, average spending, 
or profitability in those states.
*/

