-- ============================================================
-- init.sql
-- This script runs AUTOMATICALLY the first time the Postgres
-- container starts (because docker-compose.yml mounts it into
-- /docker-entrypoint-initdb.d/).
--
-- It creates one table called "orders" and inserts a few sample
-- rows, so we have something to query in n8n later.
-- ============================================================

-- CREATE TABLE = define the structure (columns) of a table.
-- Think of a table like a spreadsheet: each column below is
-- like a spreadsheet column header.
CREATE TABLE orders (
    id SERIAL PRIMARY KEY,              -- auto-incrementing unique ID (1, 2, 3, ...)
    customer_name VARCHAR(100),         -- text field, max 100 characters
    amount NUMERIC,                     -- decimal number (for money)
    status VARCHAR(50),                 -- text field, e.g. 'completed', 'pending'
    created_at TIMESTAMP DEFAULT NOW()  -- date+time, auto-filled with current time
);

-- INSERT INTO = add rows of data into the table.
-- Each line inside VALUES (...) becomes one row.
INSERT INTO orders (customer_name, amount, status) VALUES
('Alice', 250.00, 'completed'),
('Bob', 75.50, 'pending'),
('Charlie', 430.00, 'completed'),
('Diana', 120.00, 'pending'),
('Ethan', 999.99, 'completed');

-- That's it. Once this runs, the "orders_db" database will have
-- one table named "orders" with 5 rows of sample data, ready to
-- be queried from n8n in Day 2.
