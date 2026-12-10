# SQL Analytics Portfolio

Reusable SQLite query examples for sales analysis, with a focus on aggregation, customer ranking, and time-based comparisons.

**Author:** Ruqia Rasheed

## Query index

| File | Analysis |
|---|---|
| [01_basic_aggregations.sql](queries/01_basic_aggregations.sql) | Revenue and order metrics by category |
| [05_ctes.sql](queries/05_ctes.sql) | Top customers by region compared with the regional average |
| [06_window_functions.sql](queries/06_window_functions.sql) | Category ranking, running revenue, and change from the previous sale |

## Data requirements

The repository contains query examples but does not include a database or sample data. Each query expects a SQLite table named `sales` with these columns:

```sql
CREATE TABLE sales (
    sale_date TEXT,
    category TEXT,
    customer_id TEXT,
    region TEXT,
    revenue REAL
);
```

Load data with this schema into `sales.db`, then run a query from the repository root:

```bash
sqlite3 sales.db < queries/01_basic_aggregations.sql
sqlite3 sales.db < queries/05_ctes.sql
sqlite3 sales.db < queries/06_window_functions.sql
```

The queries include business questions and notes about their analytical logic.
