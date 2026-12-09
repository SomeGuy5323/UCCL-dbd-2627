-- Widget: "Repeat customers" table.
--
-- Write a query that returns the 20 customers who've placed the most
-- orders, with their name and how many orders they've placed.
--
-- Expected columns: customer_unique_id, customer_name, order_count
-- Expected order: order_count DESC, then customer_unique_id ASC to break ties
-- Expected row count: 20 -- use FETCH FIRST 20 ROWS ONLY (not LIMIT). With
-- tens of thousands of real customers, "every repeat customer" would be a
-- very long list -- this widget only needs the top 20.
--

-- customer_id is per-ORDER, not per-person: this mirrors the real Olist
-- dataset, where the same physical customer gets a fresh customer_id on
-- each new order. customer_unique_id is what actually identifies the same
-- person across multiple orders -- use that, not customer_id, if you want
-- to count or group by "the same customer."

SELECT c.customer_unique_id, c.customer_name, COUNT(*) as order_count 
FROM customers c
GROUP BY c.customer_unique_id, c.customer_name
ORDER BY order_count DESC, c.customer_unique_id ASC
FETCH FIRST 20 ROWS ONLY;