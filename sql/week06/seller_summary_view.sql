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
SELECT 
    s.seller_id, 
    s.seller_name, 
    COUNT(*) as items_sold,
    SUM(o.price) as total_revenue,
    AVG(r.review_score) as avg_review_score
FROM order_items o
JOIN sellers s ON o.seller_id = s.seller_id
JOIN order_reviews r ON r.order_id = o.order_id
GROUP BY s.seller_id;


SELECT * FROM seller_summary
ORDER BY total_revenue DESC;


-- TO-DO issue with avg and sum, potentially orders have mutiple reviews, which could fuck with the count 
