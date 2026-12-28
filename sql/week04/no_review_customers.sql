-- Widget: "Ghost customers" table — the 20 customers with the most orders
-- who never left a review.
--
-- Expected columns: customer_id, customer_name, orders_without_review
-- Expected order: orders_without_review DESC
-- Expected row count: 20 -- use FETCH FIRST 20 ROWS ONLY (not LIMIT).
--
-- Hint: an anti-join (NOT EXISTS / LEFT JOIN ... WHERE IS NULL) is usually
-- clearer here than a correlated subquery in the SELECT list.

/*
SELECT c.customer_id, c.customer_name, COUNT(order_id) as orders_without_review
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE NOT EXISTS (
    SELECT * 
    FROM order_reviews r
    WHERE r.order_id = o.order_id
)
GROUP BY c.customer_id
ORDER BY orders_without_review DESC, c.customer_name ASC
FETCH FIRST 20 ROWS ONLY; 

just wanted to try */ 


SELECT c.customer_id, c.customer_name, COUNT(o.order_id) as orders_without_review
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
WHERE NOT EXISTS (
    SELECT *
    FROM order_reviews r
    WHERE r.order_id = o.order_id
)
GROUP BY c.customer_id, c.customer_name
ORDER BY orders_without_review DESC --, c.customer_name ASC (I would've added this, but task specifies only one thing)
FETCH FIRST 20 ROWS ONLY; 



-- confused if I should be using customer_id or unique one 
-- task says customer_id, so I'm gonna do that and not unique_customer_id
