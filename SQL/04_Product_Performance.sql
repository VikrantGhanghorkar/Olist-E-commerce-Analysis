--PART C | Product performance
--Q10  What is the rank of the product categories to contribute for gross product sales?
CREATE OR ALTER VIEW product_categories_contribute_gross_sales AS
SELECT
    COALESCE(pct.product_category_name_english, 'Not recorded') AS product_category_english,
    COALESCE(p.product_category_name, 'Not recorded') AS product_category_portuguese,
    COUNT(*) AS order_item_count,
    COUNT(DISTINCT o.order_id) AS distinct_orders,
    CAST(SUM(oi.price) AS DECIMAL(12,2)) AS gross_product_sales,
    CAST(SUM(oi.freight_value) AS DECIMAL(12,2)) AS freight_value
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY
    COALESCE(pct.product_category_name_english, 'Not recorded'),
    COALESCE(p.product_category_name, 'Not recorded');

GO

SELECT
    *,
    RANK() OVER(ORDER BY gross_product_sales DESC) AS product_category_rank
FROM product_categories_contribute_gross_sales;

/*
Finding:
health_beauty generated the highest gross product sales,
followed by watches_gifts and bed_bath_table.

Interpretation:
This identifies the merchandise categories contributing
the most product sales among delivered orders.
Freight value is reported separately, and the analysis
does not measure profitability.
*/


--------------------------------------------------------------------------------------------------------------------------------------

--Q11  Which products are the top contributors to gross product sales?
CREATE OR ALTER VIEW top_products_by_gross_sales AS
SELECT
    oi.product_id,
    COALESCE(pct.product_category_name_english, 'Not recorded') AS product_category_english,
    COUNT(*) AS order_item_rows,
    COUNT(DISTINCT o.order_id) AS distinct_orders,
    CAST(SUM(oi.price) AS DECIMAL(12,2)) AS gross_product_sales
FROM orders o
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_translation pct
    ON p.product_category_name = pct.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY
    oi.product_id,
    COALESCE( pct.product_category_name_english, 'Not recorded');

GO

SELECT TOP 10 *
FROM top_products_by_gross_sales
ORDER BY gross_product_sales DESC;


/*
Finding:
Product ID: bb50f2e236e5eea0100680137654686c was the leading product by gross product
sales, generating R$63560.00 across 194 order-item records
and 186 distinct orders.

Interpretation:
The result identifies individual products that contributed
the most to observed product sales.
*/

