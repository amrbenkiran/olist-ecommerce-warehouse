-- Q02: What share of orders are delivered, cancelled or other?
-- Answer: 96,478 orders (97.02%) were delivered; only 625 (0.63%) were cancelled and 609 (0.61%) unavailable.
SELECT
    order_status,
    COUNT(*) AS orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct
FROM raw.orders
GROUP BY order_status
ORDER BY orders DESC;