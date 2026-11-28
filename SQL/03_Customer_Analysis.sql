--PART B | Understand customer behaviour and retention
--Q06 How many customer records and how many distinct people are represented?
SELECT
    'Customer records (customer_id rows)' AS metric_name,
    COUNT(customer_id) AS metric_count
FROM customers
UNION ALL
SELECT
    'Distinct people (customer_unique_id)',
    COUNT(DISTINCT customer_unique_id)
FROM customers
UNION ALL
SELECT
    'Difference (extra customer_id records)',
    COUNT(customer_id) - COUNT(DISTINCT customer_unique_id)
FROM customers;


/*
Finding:
The customers table contains 99441 customer records but
only 96096 distinct customer_unique_id values.

Interpretation:
The difference shows why customer_id should not be
used directly to count actual people. customer_unique_id
is the appropriate identifier for customer-level analysis.

customer_id identifies an order-linked customer record, 
whereas customer_unique_id identifies the underlying 
customer across multiple records. Therefore, customer-level 
analysis and repeat-purchase calculations should use customer_unique_id.
*/

----------------------------------------------------------------------------------------------------------------
--Q07  How many customers purchased once and how many returned to purchase again?
--The business wants to understand how much of its customer base made more than one delivered purchase.
WITH customer_delivered_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(DISTINCT o.order_id) AS delivered_order_count
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY
        c.customer_unique_id
)
SELECT
    COUNT(customer_unique_id) AS total_eligible_customers,
    SUM(CASE WHEN delivered_order_count = 1 THEN 1 ELSE 0 END) AS one_time_customers,
    SUM(CASE WHEN delivered_order_count >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
    CAST(100.0 * SUM(CASE WHEN delivered_order_count >= 2 THEN 1 ELSE 0 END)
        / COUNT(customer_unique_id) AS DECIMAL(5,2)) AS repeat_purchase_rate
FROM customer_delivered_orders;

/*
Finding:
Among 93358 eligible customers, 90557 made only one delivered
purchase and 2801 placed two or more delivered orders.
The repeat purchase rate was 3.00%.

Interpretation:
This shows the proportion of customers who returned to
purchase again during the observed dataset period.
*/

---------------------------------------------------------------------------------------------------------------------------

--Q08  Are monthly active customers mainly new or returning customers?
WITH first_delivered_purchase AS (
    SELECT
        c.customer_unique_id,
        MIN(DATEFROMPARTS(YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp), 1)) AS first_purchase_month
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY
        c.customer_unique_id
),
monthly_customer_activity AS (
    SELECT  DISTINCT
        DATEFROMPARTS(YEAR(o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp), 1) AS activity_month,
        c.customer_unique_id,
        f.first_purchase_month 
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    INNER JOIN first_delivered_purchase f
        ON c.customer_unique_id = f.customer_unique_id
    WHERE o.order_status = 'delivered'
)
SELECT
    activity_month,
    COUNT(*) AS total_active_customers,
    SUM(CASE WHEN activity_month = first_purchase_month THEN 1 ELSE 0 END) AS new_customers,
    SUM(CASE WHEN activity_month > first_purchase_month THEN 1 ELSE 0 END) AS returning_customers,
    CAST(100.0 * SUM(CASE WHEN activity_month > first_purchase_month THEN 1 ELSE 0 END)
        / COUNT(*) AS DECIMAL(5,2)) returning_customer_share_rate
FROM monthly_customer_activity
GROUP BY activity_month
ORDER BY activity_month;

/*
Finding:
Monthly customer activity consisted of both new and
returning customers. Returning-customer share varied
across the observed months.

Interpretation:
The result helps management understand whether monthly
activity relies more on first-observed purchasers or
customers who have purchased in earlier months.

A first observed purchase is not necessarily a customer's
first-ever purchase with the marketplace.
*/

---------------------------------------------------------------------------------------------------------------------------
--Q09 Customer-level RFM profile for delivered orders
WITH delivered_order_sales AS (
    SELECT
        o.order_id,
        c.customer_unique_id,
        o.order_purchase_timestamp,
        SUM(oi.price) AS order_product_sales
    FROM orders o
    INNER JOIN customers c
        ON o.customer_id = c.customer_id
    INNER JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY
        o.order_id,
        c.customer_unique_id,
        o.order_purchase_timestamp
),
dataset_cutoff AS (
    SELECT
        MAX(order_purchase_timestamp) AS cutoff_timestamp
    FROM delivered_order_sales
)
SELECT
    d.customer_unique_id,
    MAX(d.order_purchase_timestamp) AS last_purchase_timestamp,
    DATEDIFF(day, MAX(d.order_purchase_timestamp), x.cutoff_timestamp) AS recency_days,
    COUNT(DISTINCT d.order_id) AS frequency_orders,
    CAST(SUM(d.order_product_sales) AS DECIMAL(12,2)) AS monetary_gross_sales
FROM delivered_order_sales d
CROSS JOIN dataset_cutoff x
GROUP BY
    d.customer_unique_id,
    x.cutoff_timestamp
ORDER BY
    monetary_gross_sales DESC,
    frequency_orders DESC;

/*
Finding:
The analysis produces a customer-level profile of delivered purchases
using three measures: Recency, Frequency and Monetary Value. 
Each customer is assigned the number of days since their latest 
delivered purchase, their total number of delivered orders, 
and their cumulative gross product sales.

Interpretation:
RFM provides a structured way to understand customer purchasing 
behaviour from three perspectives. Recency indicates how recently 
a customer purchased, Frequency shows how often they purchased 
during the observed period, and Monetary Value represents 
the gross value of their purchased products.
*/