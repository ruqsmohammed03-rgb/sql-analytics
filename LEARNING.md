# What I'm Learning: SQL

This file tracks my honest reflections as I work through SQL concepts.
I write this for my future self — and for anyone who wants to see how I think.

---

## Week 1 — The Basics

**What clicked:**
- `GROUP BY` finally made sense when I thought of it as "collapse all rows with the same value into one summary"
- `HAVING` vs `WHERE`: WHERE filters before grouping, HAVING filters after. Simple but tripped me up.

**What was hard:**
- Remembering the order of operations: FROM → WHERE → GROUP BY → HAVING → SELECT → ORDER BY
- I kept writing `WHERE` when I needed `HAVING` on aggregated columns

**Insight:**
Every data question maps to a SQL pattern. "What's the top X?" → ORDER BY + LIMIT. "What's the average per group?" → AVG + GROUP BY. Learning to map questions to patterns is the real skill.

---

## Week 2 — JOINs

**What clicked:**
- Visualizing JOINs as Venn diagrams helped. LEFT JOIN = keep everything on the left, add matching right data (or NULL).

**What was hard:**
- Accidentally creating cartesian products when I forgot a JOIN condition. 50 rows became 2500.

**Insight:**
NULL handling in JOINs is subtle. A LEFT JOIN that returns NULLs often means "this customer never ordered" — that absence of data IS data. This matters a lot in ML feature engineering.

---

## Week 3 — CTEs & Window Functions

**What clicked:**
- CTEs are just named subqueries. Once I saw them as "give this result a name so I can use it again", everything became clear.
- Window functions keep all rows. That's the key distinction from GROUP BY.

**What was hard:**
- The OVER() clause syntax — especially PARTITION BY + ORDER BY + ROWS BETWEEN

**Insight:**
Window functions and CTEs are how real data teams write production SQL. Learning these early puts me ahead of most beginners.

---

*Updated as I learn. Last updated: 2026-03*
