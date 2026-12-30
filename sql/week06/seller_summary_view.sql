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
)

SELECT 
    i.seller_id, 
    s.seller_name, 
    i.items_sold,
    i.total_revenue,
    AVG(r.review_score)

    
FROM seller_stats i
JOIN sellers s ON i.seller_id = s.seller_id
JOIN order_items o ON i.seller_id = o.seller_id
JOIN order_reviews r ON o.order_id = r.order_id

GROUP BY i.seller_id, s.seller_name, i.items_sold, i.total_revenue;


SELECT * FROM seller_summary
ORDER BY total_revenue DESC;

-- still not right


-- TO-DO issue with avg and sum, potentially orders have mutiple reviews, which could fuck with the count 
-- solution is to seperate and isolate.
