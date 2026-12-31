/*
SELECT c.customer_unique_id, COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_unique_id;


SELECT
    c.customer_unique_id,
    COUNT(c.customer_id) AS total_orders,
    DENSE_RANK() OVER (ORDER BY COUNT(c.customer_id) DESC, customer_unique_id ASC) AS customer_rank
FROM customers c
GROUP BY c.customer_unique_id
FETCH FIRST 10 ROWS ONLY
*/

/*
SELECT 
    c.customer_unique_id,
    o.order_id,
    o.order_purchase_timestamp,
    ROW_NUMBER() OVER(
        PARTITION BY customer_unique_id
        ORDER BY o.order_purchase_timestamp ASC
    ) as row_number
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id
*/

/*
SELECT 
    c.customer_unique_id,
    o.order_id,
    o.order_purchase_timestamp,
    LEAD(o.order_purchase_timestamp) OVER (
        PARTITION BY c.customer_unique_id
        ORDER BY o.order_purchase_timestamp
    )
FROM customers c
JOIN orders o ON o.customer_id = c.customer_id


SELECT m.first_name, m.last_name 
FROM member m 
WHERE m.id IN (
    SELECT member_id FROM rental
    WHERE game_id IN (
        SELECT id FROM game
        WHERE category = 'Strategy'
)
)



SELECT m.first_name, m.last_name, m.email
FROM member m
WHERE NOT EXISTS (
    SELECT * FROM rental r
    WHERE r.member_id = m.id
)


SELECT g.title, g.category 
FROM game g
WHERE g.id NOT IN (
    SELECT r.game_id FROM rental r
)


DO $$
DECLARE 
    age INTEGER;
BEGIN 
    age := 25;
    RAISE NOTICE 'Age: %' age;
    RAISE NOTICE 'lool'
END
$$ LANGUAGE plpgsql;


*/