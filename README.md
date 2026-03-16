# SQL Analytics Portfolio

A growing collection of real-world SQL queries — from basics to advanced — applied to interesting datasets.

> **Why I built this:** SQL is the language of data. Before you can build AI systems, you need to be fluent in asking questions of data. This repo documents my journey from simple selects to complex analytical queries.

---

## 📁 Query Index

| # | File | Concept | Dataset |
|---|---|---|---|
| 01 | [basic_aggregations.sql](queries/01_basic_aggregations.sql) | COUNT, SUM, AVG, GROUP BY | Sales data |
| 02 | [filtering_sorting.sql](queries/02_filtering_sorting.sql) | WHERE, HAVING, ORDER BY | Sales data |
| 03 | [joins.sql](queries/03_joins.sql) | INNER, LEFT, RIGHT JOIN | Customers + Orders |
| 04 | [subqueries.sql](queries/04_subqueries.sql) | Nested SELECT, EXISTS | Sales data |
| 05 | [ctes.sql](queries/05_ctes.sql) | WITH clause, readable logic | Sales data |
| 06 | [window_functions.sql](queries/06_window_functions.sql) | ROW_NUMBER, RANK, LAG, LEAD | Sales data |
| 07 | [date_functions.sql](queries/07_date_functions.sql) | STRFTIME, date math | Orders |
| 08 | [case_statements.sql](queries/08_case_statements.sql) | Conditional logic in SQL | Customers |

*More queries added weekly as I learn new concepts.*

---

## 🗂️ Datasets Used

All datasets are included in `/datasets/` as `.csv` files, loaded into SQLite for querying.

- `sales.csv` — mock sales transactions
- `customers.csv` — customer records
- `orders.csv` — order history

---

## 🏃 How to Run

```bash
# Clone the repo
git clone https://github.com/ruqsmohammed03-rgb/sql-analytics.git
cd sql-analytics

# Open SQLite with a dataset
sqlite3 datasets/sales.db

# Or run a query file directly
sqlite3 datasets/sales.db < queries/01_basic_aggregations.sql
```

---

## 📖 What I Learned

Each query file includes comments explaining:
- What question it answers
- Why that SQL concept matters
- What I found surprising or tricky

---

## 🔗 Next Step

This SQL foundation feeds directly into my [data pipeline project](https://github.com/ruqsmohammed03-rgb/data-pipeline), where I use Python + SQL together.
