--PART D | Delivery, payments and customer feedback
--Q12  How reliably are delivered orders arriving by the estimated date?
WITH delivery_classified AS (
    SELECT
        order_id,
        DATEDIFF(day, order_estimated_delivery_date, order_delivered_customer_date) AS days_vs_estimated,
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date THEN 'On-time or early'
            ELSE 'Late'
        END AS delivery_performance
    FROM orders
    WHERE order_status = 'delivered'
        AND order_delivered_customer_date IS NOT NULL
        AND order_estimated_delivery_date IS NOT NULL
)
SELECT
    delivery_performance,
    COUNT(*) AS order_count,
    CAST(100.0 * COUNT(*) / (SELECT COUNT(*) FROM delivery_classified) AS DECIMAL(5,2)) AS percentage_of_delivered_orders,
    CAST(AVG(1.0 * days_vs_estimated) AS DECIMAL(6,2)) AS avg_days_vs_estimated
FROM delivery_classified
GROUP BY delivery_performance
ORDER BY order_count DESC;

/*
Finding:
91.89% of delivered orders with usable delivery timestamps
arrived on time or early, while 8.11% arrived late.

The average delivery variance was -13.71 days for On-time or 
early orders and 8.87 for late orders.

Interpretation:
This provides a basic measure of delivery reliability
against the estimated delivery date. Orders missing either
delivery timestamp were excluded.
*/


-------------------------------------------------------------------------------------------------------------------------

--Q13  Which payment methods are most commonly used?
SELECT
    op.payment_type,
    COUNT(*) AS payment_record_count,
    COUNT(DISTINCT op.order_id) AS distinct_delivered_orders,
    CAST(SUM(op.payment_value) AS DECIMAL(12,2)) AS total_recorded_payment_value,
    CAST(AVG(1.0 * op.payment_installments) AS DECIMAL(6,2)) AS avg_installments
FROM orders o
INNER JOIN order_payments op
    ON o.order_id = op.order_id
WHERE o.order_status = 'delivered'
GROUP BY
    op.payment_type
ORDER BY
    distinct_delivered_orders DESC,
    total_recorded_payment_value DESC;

/*
Finding:
credit_card was the most frequently recorded payment
method, appearing in 74586 payment records across 74304 distinct
delivered orders. It accounted for recorded payment value of R$12101094.88.

Interpretation:
The result describes the payment methods used by customers.
Payment records and distinct orders are reported separately
because one order can contain multiple payment records.
*/

-------------------------------------------------------------------------------------------------------------------------
--Q14 How are customer review scores distributed?
SELECT
    review_score,
    COUNT(*) AS review_records,
    CAST(100.0 * COUNT(*) / (SELECT COUNT(review_score) FROM order_reviews) AS DECIMAL(5,2)) AS percentage_of_all_reviews,
    CAST((SELECT AVG(CAST(review_score AS DECIMAL(10,2))) FROM order_reviews) AS DECIMAL(4,2)) AS overall_avg_review_score
FROM order_reviews
WHERE review_score IS NOT NULL
GROUP BY review_score
ORDER BY review_score DESC;

/*
Finding:
The most common review score was 5, representing 57.78%
of all review records. The overall average review score
was 4.09.

Interpretation:
This provides a broad view of the customer feedback
recorded in the dataset. The analysis is based on review
records, not necessarily unique orders.
*/

-------------------------------------------------------------------------------------------------------------------------

--Q15 Do late deliveries coincide with lower review scores?
WITH delivered_orders_with_reviews AS (
    SELECT
        o.order_id,
        CASE
            WHEN o.order_delivered_customer_date <= o.order_estimated_delivery_date THEN 'On-time or early'
            ELSE 'Late'
        END AS delivery_performance,
        AVG(CAST(r.review_score AS DECIMAL(10,2))) AS order_avg_review_score
    FROM orders o
    INNER JOIN order_reviews r
        ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
        AND o.order_delivered_customer_date IS NOT NULL
        AND o.order_estimated_delivery_date IS NOT NULL
        AND r.review_score IS NOT NULL
    GROUP BY
        o.order_id,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date
)
SELECT
    delivery_performance,
    COUNT(*) AS eligible_orders,
    CAST(AVG(order_avg_review_score) AS DECIMAL(4,2)) AS avg_review_score
FROM delivered_orders_with_reviews
GROUP BY delivery_performance
ORDER BY eligible_orders DESC;

/*
Finding:
Late deliveries are associated with substantially lower 
customer review scores. Orders delivered on time or early 
received an average review score of 4.29, whereas late deliveries 
received an average of 2.57. This indicates that delivery delays 
are strongly associated with poorer customer experiences. 

Interpretation:
Management should investigate the causes of delivery delays 
and prioritize improvements in logistics and delivery performance. 
However, this analysis identifies an association and does not 
establish that delivery delays alone caused lower ratings.

*/