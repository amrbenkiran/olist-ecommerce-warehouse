-- Q03: What is revenue per month (delivered orders only)?
-- Answer: Revenue grew from about R$112k in Jan 2017 to about R$900k-980k per month in 2018.
-- The best month was Nov 2017 (7,289 orders, R$987,765), almost certainly Black Friday.
-- 2016 is nearly empty and Nov 2016 is missing, so the data really starts in Jan 2017.
-- The data stops at Aug 2018 because later orders had not been delivered yet when the data was collected.
SELECT
    DATE_TRUNC('month', o.order_purchase_timestamp)::date AS month,
    COUNT(DISTINCT o.order_id) AS orders,
    SUM(oi.price)              AS revenue
FROM raw.orders o
JOIN raw.order_items oi ON oi.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY 1;