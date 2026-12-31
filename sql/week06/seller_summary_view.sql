-- Widget: "Seller summary" — backed by a VIEW instead of a raw query, so the
-- dashboard stays fast even as the dataset grows.
--
-- 1. CREATE OR REPLACE VIEW seller_summary AS ... (seller_id, seller_name,
--    items_sold, total_revenue, avg_review_score per seller)
-- 2. Then SELECT * FROM seller_summary ORDER BY total_revenue DESC;
--
-- This is also the week to look at geolocation with EXPLAIN ANALYZE and add
-- whatever index actually helps -- see the README's "performance week" note.

-- TODO: CREATE OR REPLACE VIEW seller_summary AS ...


CREATE OR REPLACE VIEW seller_summary AS

WITH seller_stats as (
    SELECT o.seller_id, COUNT(*) as items_sold, SUM(o.price) as total_revenue FROM order_items o 
    GROUP BY o.seller_id
),

seller_reviews as (
    SELECT o.seller_id, AVG(r.review_score) as avg_review_score
    FROM order_items o
    JOIN order_reviews r ON o.order_id = r.order_id
    GROUP BY o.seller_id
)

SELECT 
    i.seller_id, 
    s.seller_name, 
    i.items_sold,
    i.total_revenue,
    r.avg_review_score
FROM seller_stats i
JOIN sellers s ON i.seller_id = s.seller_id
JOIN seller_reviews r ON i.seller_id = r.seller_id;


SELECT * FROM seller_summary
ORDER BY total_revenue DESC;

