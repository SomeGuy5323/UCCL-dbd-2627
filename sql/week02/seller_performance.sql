-- Widget: "Seller performance" table.
--
-- Write a query that returns each seller's number of order_items sold and
-- their average review score across all reviews for orders containing their
-- items. Only include sellers with at least 2 items sold.
--
-- Expected columns: seller_id, seller_name, items_sold, avg_review_score
-- Expected order: items_sold DESC




SELECT o.seller_id, s.seller_name, COUNT(*) as items_sold, AVG(r.review_score) as avg_review_score
FROM order_items o
JOIN sellers s ON o.seller_id = s.seller_id
JOIN order_reviews r ON o.order_id = r.order_id
GROUP BY o.seller_id, s.seller_name
HAVING COUNT(*) >= 2
ORDER BY items_sold DESC;


-- TO DO items_sold might not mean count the rows but mean count all the items sold since some orders have 2 items sold per order
-- order reviews might not be right aswell since orders can have mutiple reviews

