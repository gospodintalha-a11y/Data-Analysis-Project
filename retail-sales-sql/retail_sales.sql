-- Retail Sales Analysis (SQL / SQLite)
-- Practice project with illustrative sample data, not real customer records.
-- Run once in a new, empty SQLite database.

PRAGMA foreign_keys = ON;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT,
    signup_date TEXT
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    unit_price REAL NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TEXT NOT NULL,
    status TEXT NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    sale_price REAL NOT NULL CHECK (sale_price >= 0),
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers VALUES
(1, 'Amina Khan', 'Lahore', '2025-01-12'),
(2, 'Bilal Ahmed', 'Karachi', '2025-02-03'),
(3, 'Sara Ali', 'Islamabad', '2025-02-18'),
(4, 'Omar Hussain', 'Lahore', '2025-03-05'),
(5, 'Noor Malik', 'Karachi', '2025-03-21');

INSERT INTO products VALUES
(1, 'Notebook', 'Stationery', 5.00),
(2, 'Pen Set', 'Stationery', 8.00),
(3, 'Desk Lamp', 'Home Office', 25.00),
(4, 'Water Bottle', 'Accessories', 12.00),
(5, 'Backpack', 'Accessories', 35.00),
(6, 'Wireless Mouse', 'Electronics', 20.00);

INSERT INTO orders VALUES
(101, 1, '2025-04-01', 'completed'),
(102, 2, '2025-04-02', 'completed'),
(103, 1, '2025-04-10', 'completed'),
(104, 3, '2025-04-11', 'cancelled'),
(105, 4, '2025-04-15', 'completed'),
(106, 5, '2025-04-18', 'completed'),
(107, 2, '2025-05-02', 'completed'),
(108, 3, '2025-05-05', 'pending'),
(109, 4, '2025-05-12', 'completed'),
(110, 5, '2025-05-20', 'completed');

INSERT INTO order_items VALUES
(101, 1, 3, 5.00),
(101, 2, 1, 8.00),
(102, 6, 1, 20.00),
(102, 4, 2, 12.00),
(103, 5, 1, 35.00),
(103, 1, 2, 5.00),
(104, 3, 1, 25.00),
(105, 3, 2, 25.00),
(105, 2, 2, 8.00),
(106, 4, 1, 12.00),
(106, 5, 1, 35.00),
(107, 6, 2, 20.00),
(107, 2, 1, 8.00),
(108, 1, 4, 5.00),
(109, 3, 1, 25.00),
(109, 4, 2, 12.00),
(110, 5, 2, 35.00),
(110, 1, 5, 5.00);

-- 1. Completed-order revenue by category
SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.sale_price), 2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
JOIN products AS p ON oi.product_id = p.product_id
WHERE o.status = 'completed'
GROUP BY p.category
ORDER BY revenue DESC;

-- 2. Product volume and revenue
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.sale_price), 2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
JOIN products AS p ON oi.product_id = p.product_id
WHERE o.status = 'completed'
GROUP BY p.product_id, p.product_name
ORDER BY revenue DESC;

-- 3. Completed-order revenue by month
SELECT
    strftime('%Y-%m', o.order_date) AS month,
    ROUND(SUM(oi.quantity * oi.sale_price), 2) AS revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY month
ORDER BY month;

-- 4. Completed orders and spend by customer
SELECT
    c.customer_name,
    COUNT(DISTINCT o.order_id) AS completed_orders,
    ROUND(SUM(oi.quantity * oi.sale_price), 2) AS total_spent
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.status = 'completed'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- 5. Order counts by status
SELECT
    status,
    COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

-- 6. Overall completed-order revenue
SELECT
    ROUND(SUM(oi.quantity * oi.sale_price), 2) AS completed_revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
WHERE o.status = 'completed';
