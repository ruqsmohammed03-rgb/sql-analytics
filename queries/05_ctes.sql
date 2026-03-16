-- ============================================================
-- Query 05: Common Table Expressions (CTEs)
-- Question: Who are the top 3 customers by revenue in each region,
--           and how do they compare to the regional average?
-- Concepts: WITH clause, multiple CTEs, readable layered logic
-- ============================================================

WITH regional_totals AS (
    -- Step 1: Total revenue per customer per region
    SELECT
        customer_id,
        region,
        SUM(revenue) AS customer_revenue
    FROM sales
    GROUP BY customer_id, region
),

regional_averages AS (
    -- Step 2: Average revenue per region
    SELECT
        region,
        ROUND(AVG(customer_revenue), 2) AS avg_revenue
    FROM regional_totals
    GROUP BY region
),

ranked_customers AS (
    -- Step 3: Rank customers within each region
    SELECT
        rt.customer_id,
        rt.region,
        rt.customer_revenue,
        ra.avg_revenue,
        ROUND(rt.customer_revenue - ra.avg_revenue, 2) AS vs_avg,
        ROW_NUMBER() OVER (PARTITION BY rt.region ORDER BY rt.customer_revenue DESC) AS rank
    FROM regional_totals rt
    JOIN regional_averages ra ON rt.region = ra.region
)

-- Final: Show only top 3 per region
SELECT *
FROM ranked_customers
WHERE rank <= 3
ORDER BY region, rank;

-- What I learned:
-- CTEs make complex queries readable by naming each step.
-- Without CTEs, this would be deeply nested subqueries — nearly unreadable.
-- This pattern (build up logic in layers) is fundamental to data engineering.
