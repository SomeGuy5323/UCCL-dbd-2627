-- Widget: "Category summary" -- backed by a VIEW, same pattern as
-- seller_summary_view.sql. Different table, same idea: get comfortable
-- writing views, not just one.
--
-- 1. CREATE OR REPLACE VIEW category_summary AS ... (category, items_sold,
--    total_revenue, joining order_items -> products -> category translation)
-- 2. Then SELECT * FROM category_summary ORDER BY total_revenue DESC;

-- TODO: CREATE OR REPLACE VIEW category_summary AS ...


DROP VIEW IF EXISTS category_summary;
CREATE OR REPLACE VIEW category_summary as 
SELECT 
    l.product_category_name_english,
    COUNT(*) as items_sold,
    SUM(o.price) as total_revenue
FROM order_items o
JOIN products p ON p.product_id = o.product_id
JOIN product_category_name_translation l ON p.product_category_name = l.product_category_name
GROUP BY l.product_category_name_english;

SELECT * FROM category_summary
ORDER BY total_revenue DESC;


