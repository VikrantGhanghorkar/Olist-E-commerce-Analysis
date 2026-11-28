-- DQ-01 How complete is each of the eight tables?
--Management needs to know which fields have incomplete information before relying on them.
-- Customers Table
SELECT
    'customer_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(customer_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(customer_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(customer_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM customers
UNION ALL
SELECT
    'customer_unique_id',
    COUNT(*),
    COUNT(customer_unique_id),
    CAST(COUNT(*) - COUNT(customer_unique_id) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(customer_unique_id)) / COUNT(*) AS DECIMAL(5,2))
FROM customers
UNION ALL
SELECT
    'customer_zip_code_prefix',
    COUNT(*),
    COUNT(customer_zip_code_prefix),
    CAST(COUNT(*) - COUNT(customer_zip_code_prefix) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(customer_zip_code_prefix)) / COUNT(*) AS DECIMAL(5,2))
FROM customers
UNION ALL
SELECT
    'customer_city',
    COUNT(*),
    COUNT(customer_city),
    CAST(COUNT(*) - COUNT(customer_city) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(customer_city)) / COUNT(*) AS DECIMAL(5,2))
FROM customers
UNION ALL
SELECT
    'customer_state',
    COUNT(*),
    COUNT(customer_state),
    CAST(COUNT(*) - COUNT(customer_state) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(customer_state)) / COUNT(*) AS DECIMAL(5,2))
FROM customers;

--Orders Table
SELECT
    'order_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(order_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(order_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(order_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM orders
UNION ALL
SELECT
    'customer_id',
    COUNT(*),
    COUNT(customer_id),
    CAST(COUNT(*) - COUNT(customer_id) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(customer_id)) / COUNT(*) AS DECIMAL(5,2))
FROM orders
UNION ALL
SELECT
    'order_status',
    COUNT(*),
    COUNT(order_status),
    CAST(COUNT(*) - COUNT(order_status) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_status)) / COUNT(*) AS DECIMAL(5,2))
FROM orders
UNION ALL
SELECT
    'order_purchase_timestamp',
    COUNT(*),
    COUNT(order_purchase_timestamp),
    CAST(COUNT(*) - COUNT(order_purchase_timestamp) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_purchase_timestamp)) / COUNT(*) AS DECIMAL(5,2))
FROM orders
UNION ALL
SELECT
    'order_approved_at',
    COUNT(*),
    COUNT(order_approved_at),
    CAST(COUNT(*) - COUNT(order_approved_at) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_approved_at)) / COUNT(*) AS DECIMAL(5,2))
FROM orders
UNION ALL
SELECT
    'order_delivered_carrier_date',
    COUNT(*),
    COUNT(order_delivered_carrier_date),
    CAST(COUNT(*) - COUNT(order_delivered_carrier_date) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_delivered_carrier_date)) / COUNT(*) AS DECIMAL(5,2))
FROM orders
UNION ALL
SELECT
    'order_delivered_customer_date',
    COUNT(*),
    COUNT(order_delivered_customer_date),
    CAST(COUNT(*) - COUNT(order_delivered_customer_date) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_delivered_customer_date)) / COUNT(*) AS DECIMAL(5,2))
FROM orders
UNION ALL
SELECT
    'order_estimated_delivery_date',
    COUNT(*),
    COUNT(order_estimated_delivery_date),
    CAST(COUNT(*) - COUNT(order_estimated_delivery_date) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_estimated_delivery_date)) / COUNT(*) AS DECIMAL(5,2))
FROM orders;

--Order Items Table
SELECT
    'order_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(order_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(order_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(order_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM order_items
UNION ALL
SELECT
    'order_item_id',
    COUNT(*),
    COUNT(order_item_id),
    CAST(COUNT(*) - COUNT(order_item_id) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_item_id)) / COUNT(*) AS DECIMAL(5,2))
FROM order_items
UNION ALL
SELECT
    'product_id',
    COUNT(*),
    COUNT(product_id),
    CAST(COUNT(*) - COUNT(product_id) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_id)) / COUNT(*) AS DECIMAL(5,2))
FROM order_items
UNION ALL
SELECT
    'seller_id',
    COUNT(*),
    COUNT(seller_id),
    CAST(COUNT(*) - COUNT(seller_id) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(seller_id)) / COUNT(*) AS DECIMAL(5,2))
FROM order_items
UNION ALL
SELECT
    'shipping_limit_date',
    COUNT(*),
    COUNT(shipping_limit_date),
    CAST(COUNT(*) - COUNT(shipping_limit_date) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(shipping_limit_date)) / COUNT(*) AS DECIMAL(5,2))
FROM order_items
UNION ALL
SELECT
    'price',
    COUNT(*),
    COUNT(price),
    CAST(COUNT(*) - COUNT(price) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(price)) / COUNT(*) AS DECIMAL(5,2))
FROM order_items
UNION ALL
SELECT
    'freight_value',
    COUNT(*),
    COUNT(freight_value),
    CAST(COUNT(*) - COUNT(freight_value) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(freight_value)) / COUNT(*) AS DECIMAL(5,2))
FROM order_items;

--Order Payments Table
SELECT
    'order_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(order_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(order_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(order_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM order_payments
UNION ALL
SELECT
    'payment_sequential',
    COUNT(*),
    COUNT(payment_sequential),
    CAST(COUNT(*) - COUNT(payment_sequential) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(payment_sequential)) / COUNT(*) AS DECIMAL(5,2))
FROM order_payments
UNION ALL
SELECT
    'payment_type',
    COUNT(*),
    COUNT(payment_type),
    CAST(COUNT(*) - COUNT(payment_type) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(payment_type)) / COUNT(*) AS DECIMAL(5,2))
FROM order_payments
UNION ALL
SELECT
    'payment_installments',
    COUNT(*),
    COUNT(payment_installments),
    CAST(COUNT(*) - COUNT(payment_installments) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(payment_installments)) / COUNT(*) AS DECIMAL(5,2))
FROM order_payments
UNION ALL
SELECT
    'payment_value',
    COUNT(*),
    COUNT(payment_value),
    CAST(COUNT(*) - COUNT(payment_value) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(payment_value)) / COUNT(*) AS DECIMAL(5,2))
FROM order_payments;

--Order Reviews Table
SELECT
    'review_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(review_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(review_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(review_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM order_reviews
UNION ALL
SELECT
    'order_id',
    COUNT(*),
    COUNT(order_id),
    CAST(COUNT(*) - COUNT(order_id) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(order_id)) / COUNT(*) AS DECIMAL(5,2))
FROM order_reviews
UNION ALL
SELECT
    'review_score',
    COUNT(*),
    COUNT(review_score),
    CAST(COUNT(*) - COUNT(review_score) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(review_score)) / COUNT(*) AS DECIMAL(5,2))
FROM order_reviews
UNION ALL
SELECT
    'review_comment_title',
    COUNT(*),
    COUNT(review_comment_title),
    CAST(COUNT(*) - COUNT(review_comment_title) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(review_comment_title)) / COUNT(*) AS DECIMAL(5,2))
FROM order_reviews
UNION ALL
SELECT
    'review_comment_message',
    COUNT(*),
    COUNT(review_comment_message),
    CAST(COUNT(*) - COUNT(review_comment_message) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(review_comment_message)) / COUNT(*) AS DECIMAL(5,2))
FROM order_reviews
UNION ALL
SELECT
    'review_creation_date',
    COUNT(*),
    COUNT(review_creation_date),
    CAST(COUNT(*) - COUNT(review_creation_date) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(review_creation_date)) / COUNT(*) AS DECIMAL(5,2))
FROM order_reviews
UNION ALL
SELECT
    'review_answer_timestamp',
    COUNT(*),
    COUNT(review_answer_timestamp),
    CAST(COUNT(*) - COUNT(review_answer_timestamp) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(review_answer_timestamp)) / COUNT(*) AS DECIMAL(5,2))
FROM order_reviews;

--Products Table
SELECT
    'product_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(product_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(product_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(product_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM products
UNION ALL
SELECT
    'product_category_name',
    COUNT(*),
    COUNT(product_category_name),
    CAST(COUNT(*) - COUNT(product_category_name) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_category_name)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_name_lenght',
    COUNT(*),
    COUNT(product_name_lenght),
    CAST(COUNT(*) - COUNT(product_name_lenght) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_name_lenght)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_description_lenght',
    COUNT(*),
    COUNT(product_description_lenght),
    CAST(COUNT(*) - COUNT(product_description_lenght) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_description_lenght)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_photos_qty',
    COUNT(*),
    COUNT(product_photos_qty),
    CAST(COUNT(*) - COUNT(product_photos_qty) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_photos_qty)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_weight_g',
    COUNT(*),
    COUNT(product_weight_g),
    CAST(COUNT(*) - COUNT(product_weight_g) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_weight_g)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_length_cm',
    COUNT(*),
    COUNT(product_length_cm),
    CAST(COUNT(*) - COUNT(product_length_cm) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_length_cm)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_height_cm',
    COUNT(*),
    COUNT(product_height_cm),
    CAST(COUNT(*) - COUNT(product_height_cm) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_height_cm)) / COUNT(*) AS DECIMAL(5,2))
FROM products
UNION ALL
SELECT
    'product_width_cm',
    COUNT(*),
    COUNT(product_width_cm),
    CAST(COUNT(*) - COUNT(product_width_cm) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_width_cm)) / COUNT(*) AS DECIMAL(5,2))
FROM products;

--Sellers Table
SELECT
    'seller_id' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(seller_id) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(seller_id) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(seller_id)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM sellers
UNION ALL
SELECT
    'seller_zip_code_prefix',
    COUNT(*),
    COUNT(seller_zip_code_prefix),
    CAST(COUNT(*) - COUNT(seller_zip_code_prefix) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(seller_zip_code_prefix)) / COUNT(*) AS DECIMAL(5,2))
FROM sellers
UNION ALL
SELECT
    'seller_city',
    COUNT(*),
    COUNT(seller_city),
    CAST(COUNT(*) - COUNT(seller_city) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(seller_city)) / COUNT(*) AS DECIMAL(5,2))
FROM sellers
UNION ALL
SELECT
    'seller_state',
    COUNT(*),
    COUNT(seller_state),
    CAST(COUNT(*) - COUNT(seller_state) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(seller_state)) / COUNT(*) AS DECIMAL(5,2))
FROM sellers;

--Product Category Translation Table
SELECT
    'product_category_name' AS column_name,
    COUNT(*) AS total_rows,
    COUNT(product_category_name) AS non_NULL_count,
    CAST(COUNT(*) - COUNT(product_category_name) AS INT) AS NULL_count,
    CAST(100.0 * (COUNT(*) - COUNT(product_category_name)) / COUNT(*) AS DECIMAL(5,2)) AS missing_percentage
FROM product_category_translation
UNION ALL
SELECT
    'product_category_name_english',
    COUNT(*),
    COUNT(product_category_name_english),
    CAST(COUNT(*) - COUNT(product_category_name_english) AS INT),
    CAST(100.0 * (COUNT(*) - COUNT(product_category_name_english)) / COUNT(*) AS DECIMAL(5,2))
FROM product_category_translation;

--DQ-02 Are the expected keys unique and populated?
--Confirm that each table’s row identifier can be used safely for joins and aggregation.
--Single Primary Key Tables (NULL and duplicate checks)
SELECT
    'customers.customer_id' AS key_column,
    (SELECT COUNT(*) FROM customers WHERE customer_id IS NULL) AS NULL_count,
    (SELECT COUNT(*) FROM (
        SELECT customer_id
        FROM customers
        WHERE customer_id IS NOT NULL
        GROUP BY customer_id
        HAVING COUNT(*) > 1
    ) d) AS duplicate_count
UNION ALL
SELECT
    'orders.order_id',
    (SELECT COUNT(*) FROM orders WHERE order_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_id
        FROM orders
        WHERE order_id IS NOT NULL
        GROUP BY order_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'products.product_id',
    (SELECT COUNT(*) FROM products WHERE product_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT product_id
        FROM products
        WHERE product_id IS NOT NULL
        GROUP BY product_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'sellers.seller_id',
    (SELECT COUNT(*) FROM sellers WHERE seller_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT seller_id
        FROM sellers
        WHERE seller_id IS NOT NULL
        GROUP BY seller_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'product_category_translation.product_category_name',
    (SELECT COUNT(*) FROM product_category_translation WHERE product_category_name IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT product_category_name
        FROM product_category_translation
        WHERE product_category_name IS NOT NULL
        GROUP BY product_category_name
        HAVING COUNT(*) > 1
    ) d);

--Composite Primary Key Tables (Composite key vs. standalone columns)
SELECT
    'order_items.(order_id, order_item_id)' AS key_column,
    (SELECT COUNT(*) FROM order_items WHERE order_id IS NULL OR order_item_id IS NULL) AS NULL_count,
    (SELECT COUNT(*) FROM (
        SELECT order_id, order_item_id
        FROM order_items
        WHERE order_id IS NOT NULL AND order_item_id IS NOT NULL
        GROUP BY order_id, order_item_id
        HAVING COUNT(*) > 1
    ) d) AS duplicate_count
UNION ALL
SELECT
    'order_items.order_id (alone)',
    (SELECT COUNT(*) FROM order_items WHERE order_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_id
        FROM order_items
        WHERE order_id IS NOT NULL
        GROUP BY order_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_items.order_item_id (alone)',
    (SELECT COUNT(*) FROM order_items WHERE order_item_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_item_id
        FROM order_items
        WHERE order_item_id IS NOT NULL
        GROUP BY order_item_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_payments.(order_id, payment_sequential)',
    (SELECT COUNT(*) FROM order_payments WHERE order_id IS NULL OR payment_sequential IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_id, payment_sequential
        FROM order_payments
        WHERE order_id IS NOT NULL AND payment_sequential IS NOT NULL
        GROUP BY order_id, payment_sequential
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_payments.order_id (alone)',
    (SELECT COUNT(*) FROM order_payments WHERE order_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_id
        FROM order_payments
        WHERE order_id IS NOT NULL
        GROUP BY order_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_payments.payment_sequential (alone)',
    (SELECT COUNT(*) FROM order_payments WHERE payment_sequential IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT payment_sequential
        FROM order_payments
        WHERE payment_sequential IS NOT NULL
        GROUP BY payment_sequential
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_reviews.(order_id, review_id)',
    (SELECT COUNT(*) FROM order_reviews WHERE order_id IS NULL OR review_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_id, review_id
        FROM order_reviews
        WHERE order_id IS NOT NULL AND review_id IS NOT NULL
        GROUP BY order_id, review_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_reviews.order_id (alone)',
    (SELECT COUNT(*) FROM order_reviews WHERE order_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT order_id
        FROM order_reviews
        WHERE order_id IS NOT NULL
        GROUP BY order_id
        HAVING COUNT(*) > 1
    ) d)
UNION ALL
SELECT
    'order_reviews.review_id (alone)',
    (SELECT COUNT(*) FROM order_reviews WHERE review_id IS NULL),
    (SELECT COUNT(*) FROM (
        SELECT review_id
        FROM order_reviews
        WHERE review_id IS NOT NULL
        GROUP BY review_id
        HAVING COUNT(*) > 1
    ) d);


--DQ-03 Do child-table references match parent records?
--Make sure transaction, payment, review, product and seller records point to valid parent records.
SELECT
    'orders.customer_id -> customers.customer_id' AS relationship_check,
    COUNT(*) AS orphan_row_count
FROM orders o
WHERE o.customer_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM customers c
        WHERE c.customer_id = o.customer_id
    )
UNION ALL
SELECT
    'order_items.order_id -> orders.order_id',
    COUNT(*)
FROM order_items oi
WHERE oi.order_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM orders o
        WHERE o.order_id = oi.order_id
    )
UNION ALL
SELECT
    'order_items.product_id -> products.product_id',
    COUNT(*)
FROM order_items oi
WHERE oi.product_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM products p
        WHERE p.product_id = oi.product_id
    )
UNION ALL
SELECT
    'order_items.seller_id -> sellers.seller_id',
    COUNT(*)
FROM order_items oi
WHERE oi.seller_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM sellers s
        WHERE s.seller_id = oi.seller_id
    )
UNION ALL
SELECT
    'order_payments.order_id -> orders.order_id',
    COUNT(*)
FROM order_payments op
WHERE op.order_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM orders o
        WHERE o.order_id = op.order_id
    )
UNION ALL
SELECT
    'order_reviews.order_id -> orders.order_id',
    COUNT(*)
FROM order_reviews orv
WHERE orv.order_id IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM orders o
        WHERE o.order_id = orv.order_id
    )
UNION ALL
SELECT
    'products.product_category_name -> product_category_translation.product_category_name',
    COUNT(*)
FROM products p
WHERE p.product_category_name IS NOT NULL
    AND NOT EXISTS (
        SELECT 1
        FROM product_category_translation pct
        WHERE pct.product_category_name = p.product_category_name
    );


--DQ-04 What order statuses and date coverage are present?
--Understand the observed transaction period and the mix of completed and incomplete order states.
--Order Status Distribution and Timestamp Completeness
SELECT
    order_status,
    COUNT(*) AS order_count,
    CAST(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders) AS DECIMAL(5,2)) AS status_percentage,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS missing_approved_at,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS missing_carrier_date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS missing_customer_date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS missing_estimated_date
FROM orders
GROUP BY order_status
ORDER BY order_count DESC;

--Purchase Date Range
SELECT
    COUNT(*) AS total_orders,
    MIN(order_purchase_timestamp) AS min_purchase_timestamp,
    MAX(order_purchase_timestamp) AS max_purchase_timestamp
FROM orders;


--DQ-05  How complete is the product-category translation?
--Determine how much of the product catalogue can be presented with English category labels.
--Exact number of products with missing categories in Products Table
SELECT
    COUNT(*) AS total_products,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS missing_category_count,
    CAST(100.0 * SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)
    ) AS missing_category_percentage
FROM dbo.products;

--Check which non-NULL product categories have no matching translation.
SELECT
    p.product_category_name,
    COUNT(*) AS product_count
FROM dbo.products p
WHERE p.product_category_name IS NOT NULL
  AND NOT EXISTS (
      SELECT 1
      FROM dbo.product_category_translation t
      WHERE t.product_category_name = p.product_category_name
  )
GROUP BY p.product_category_name
ORDER BY product_count DESC;


--Verify the translation coverage
SELECT
    COUNT(*) AS total_products,
    SUM(CASE WHEN p.product_category_name IS NULL THEN 1 ELSE 0 END) AS null_category_products,
    SUM(CASE WHEN p.product_category_name IS NOT NULL AND t.product_category_name IS NOT NULL THEN 1 ELSE 0 END) AS translated_products,
    SUM(CASE WHEN p.product_category_name IS NOT NULL AND t.product_category_name IS NULL THEN 1 ELSE 0 END) AS still_unmatched_products
FROM dbo.products p
    LEFT JOIN dbo.product_category_translation t
    ON p.product_category_name = t.product_category_name;





