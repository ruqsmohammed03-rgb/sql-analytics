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

-- Interpretation: Compare category-level revenue and average order value.
-- Validate the source table's grain before treating each row as an order.
