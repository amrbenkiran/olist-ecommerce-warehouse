-- Q01: How many orders, customers and sellers are there, and over what dates?
-- Answer: 99,441 orders from 96,096 unique customers and 3,095 sellers, placed between 2016-09-04 and 2018-10-17.
SELECT
    COUNT(*)                              AS orders,
    COUNT(DISTINCT c.customer_unique_id)  AS customers,   -- real people, not customer_id
    (SELECT COUNT(*) FROM raw.sellers)    AS sellers,
    MIN(o.order_purchase_timestamp)::date AS first_order,
    MAX(o.order_purchase_timestamp)::date AS last_order
FROM raw.orders o
JOIN raw.customers c ON c.customer_id = o.customer_id;