-- ============================================================
-- Query 06: Window Functions
-- Question: For each sale, what is the running total, the rank
--           within its category, and how did revenue change
--           compared to the previous month?
-- Concepts: ROW_NUMBER, RANK, SUM OVER, LAG, LEAD
-- ============================================================

SELECT
    sale_date,
    category,
    revenue,

    -- Rank within category (same revenue = same rank, gap after)
    RANK() OVER (
        PARTITION BY category
        ORDER BY revenue DESC
    ) AS rank_in_category,

    -- Running total of revenue over time (per category)
    SUM(revenue) OVER (
        PARTITION BY category
        ORDER BY sale_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total,

    -- Revenue from previous row (previous sale in category)
    LAG(revenue, 1) OVER (
        PARTITION BY category
        ORDER BY sale_date
    ) AS prev_sale_revenue,

    -- Revenue change vs previous sale
    revenue - LAG(revenue, 1) OVER (
        PARTITION BY category
        ORDER BY sale_date
    ) AS revenue_change

FROM sales
ORDER BY category, sale_date;

-- What I learned:
-- Window functions do NOT collapse rows (unlike GROUP BY) — you keep all rows.
-- PARTITION BY is like GROUP BY but within the window — huge concept.
-- LAG/LEAD let you look at previous/next rows — critical for time series, which
--   is foundational for ML feature engineering on temporal data.
