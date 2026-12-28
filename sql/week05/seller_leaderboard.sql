-- Widget: "Seller leaderboard by state" table.
--
-- For each seller, compute their total revenue (sum of order_items.price)
-- and their RANK() within their own seller_state, ordered by revenue
-- descending. Only show the top 3 sellers per state.
--
-- Expected columns: seller_id, seller_name, seller_state, total_revenue, state_rank
-- Expected order: seller_state ASC, state_rank ASC

WITH sellers_ranked AS (
    SELECT 
        s.seller_id, 
        s.seller_name,
        s.seller_state,
        SUM(o.price) as total_revenue,
        RANK() OVER(
            PARTITION BY seller_state
            ORDER BY SUM(o.price) DESC
        ) as state_rank
    FROM sellers s
    JOIN order_items o ON o.seller_id = s.seller_id
    GROUP BY s.seller_id
    ORDER BY s.seller_state ASC, state_rank ASC
)

SELECT * FROM sellers_ranked
WHERE state_rank <= 3;

-- task says state_rank, so yeah, quick change