-- ============================================================
-- Query 01: Basic Aggregations
-- Question: What are the total sales, average order value,
--           and number of orders per product category?
-- Concepts: COUNT, SUM, AVG, GROUP BY, ORDER BY
-- ============================================================

SELECT
    category,
    COUNT(*)                        AS total_orders,
    SUM(revenue)                    AS total_revenue,
    ROUND(AVG(revenue), 2)          AS avg_order_value,
    MAX(revenue)                    AS largest_order,
    MIN(revenue)                    AS smallest_order
FROM sales
GROUP BY category
ORDER BY total_revenue DESC;

-- What I learned:
-- ROUND() is essential for clean output — raw AVG gives ugly floats.
-- ORDER BY DESC on an aggregate lets you instantly see your top performers.
-- GROUP BY collapses all rows with the same category into one summary row.
