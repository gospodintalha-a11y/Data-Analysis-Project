# Retail Sales Analysis (SQL / SQLite)

A small portfolio project demonstrating relational database design and practical SQL analysis. The database contains illustrative sample data created for practice; it does not represent real customers or business transactions.

## Project overview

The database models customers, products, orders, and order line items across four related tables. Primary keys, foreign keys, and basic CHECK constraints protect the data model. The analysis focuses on completed-order revenue, category and product performance, monthly trends, customer spend, and order status.

## Files

- retail_sales.sql — creates the schema, inserts the sample records, and runs six analysis queries.

## Run it in DB Browser for SQLite

1. Create a new SQLite database, or open a fresh database file.
2. Open Execute SQL.
3. Paste the contents of retail_sales.sql and click Execute all.
4. Click Write Changes after the schema and sample data are created. SELECT queries only read the data and do not require Write Changes.
5. Run the analysis queries in the same SQL editor to see their result sets.

Run the schema and inserts once in an empty database. If rerunning the project, use a new empty database file so the sample IDs do not conflict.

## Sample findings

The 10 sample orders include 8 completed, 1 cancelled, and 1 pending order. Completed orders generated $417.00 in revenue, calculated as quantity multiplied by sale price.

- Accessories generated the most category revenue: $200.00.
- Backpacks generated the most product revenue: $140.00; notebooks had the highest volume at 10 units.
- Noor Malik had the highest completed-order spend at $142.00.
- Monthly revenue moved from $225.00 in April to $192.00 in May, a decrease of $33.00 (14.7%).

These results describe only this small practice dataset. It has no cost, tax, discount, or returns data, so it cannot support profit or full financial reporting.

## Skills demonstrated

SQLite schema design, primary and foreign keys, constraints, multi-table joins, aggregation, filtering, date functions, and business-oriented interpretation of query results.
