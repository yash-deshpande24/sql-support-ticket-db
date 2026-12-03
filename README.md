# Support Ticket Database using SQL

A small database that stores IT support tickets and the engineers who handle them. It is used to practice the SQL that an L1 / Application Support engineer needs: finding open tickets, counting tickets by priority and status, and finding unassigned tickets.

## What this project covers

- Creating tables with a **primary key** and a **foreign key**
- Loading sample data with `INSERT`
- Filtering with `WHERE`, `IN`, `NOT IN`, `IS NULL`
- Sorting with `ORDER BY`
- Counting with `COUNT` and grouping with `GROUP BY`
- Filtering groups with `HAVING`
- `INNER JOIN` and `LEFT JOIN`
- `UPDATE` with a `WHERE` condition

## Tables

```
engineers                         tickets
---------                         -------
engineer_id  (PK)  <-----------   assigned_to  (FK, can be NULL)
name                              ticket_id    (PK)
support_level (L1/L2/L3)          title
                                  priority (P1-P4)
                                  status (Open / In Progress / Resolved / Closed)
                                  created_at
                                  resolved_at (NULL until resolved)
```

One engineer can have many tickets. A ticket with `assigned_to = NULL` is not assigned yet.

## Files

| File | Purpose |
|------|---------|
| `schema_mysql.sql` | Creates the database, tables and sample data (MySQL) |
| `schema_sqlite.sql` | Same, for SQLite |
| `queries_mysql.sql` | 14 practice queries (MySQL) |
| `queries_sqlite.sql` | The same queries for SQLite |
| `sample_output.md` | Query results, produced by running the SQLite version |

## How to run

### Option A: SQLite (easiest, no server needed)
```bash
sqlite3 support.db < schema_sqlite.sql
sqlite3 -header -column support.db < queries_sqlite.sql
```
You can also use a free online tool such as SQLite Online or DB Browser for SQLite and paste the files in.

### Option B: MySQL
```bash
mysql -u root -p < schema_mysql.sql
mysql -u root -p support_db < queries_mysql.sql
```
Or open the files in MySQL Workbench and run them.

## Things to try yourself

1. Add 5 more tickets and re-run the count queries.
2. Write a query to list all tickets created on a particular date.
3. Find engineers who have no tickets.
4. Add an index on `status` and explain why it can make searching faster.
5. Change query 9 to use `LEFT JOIN` vs `INNER JOIN` and compare the results.

## Interview notes

- **INNER JOIN vs LEFT JOIN:** INNER JOIN shows only tickets that have an engineer. LEFT JOIN also shows tickets with no engineer (NULL).
- **WHERE vs HAVING:** WHERE filters rows before grouping; HAVING filters groups after `GROUP BY`.
- **Why `IS NULL`:** NULL means "no value", so `= NULL` never works.
- **Why `UPDATE` needs `WHERE`:** without it, every row is changed.
- **Primary key vs foreign key:** the primary key identifies a row; the foreign key links a ticket to an engineer.

## Note

The SQLite version was run and checked to produce the output in `sample_output.md`. The MySQL version uses the same data and queries with MySQL syntax; run it once yourself before showing it.
