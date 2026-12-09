-- Widget: "Monthly revenue trend" chart.
--
-- For each calendar month, compute total revenue (sum of order_items.price
-- for orders purchased that month), and the change from the previous month.
--
-- Expected columns: month, monthly_revenue, change_from_prev_month
-- Expected order: month ASC
--
-- Hint: date_trunc('month', order_purchase_timestamp) buckets a timestamp
-- into its month. LAG() OVER (ORDER BY month) gets the previous row's value
-- to subtract from the current one -- the first month should show NULL,
-- there's nothing before it to compare against.


SELECT 
    date_trunc('month', o.order_purchase_timestamp) as month,
    SUM(i.price) as monthly_revenue,
    LAG(i.price) OVER(
        ORDER BY date_trunc('month', o.order_purchase_timestamp) ASC
    ) as change_from_prev_month
FROM orders o
JOIN order_items i ON i.order_id = o.order_id 
GROUP BY month, i.price;


-- still need to subtract the values 
