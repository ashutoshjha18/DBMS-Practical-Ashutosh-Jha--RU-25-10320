-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 3
-- Question Number: 3.2
-- Practical Title: Retail Analytics Using Joins, Subqueries & Aggregates

CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    city VARCHAR(50)
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price NUMERIC(10,2) NOT NULL CHECK (price > 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customer(customer_id),
    order_date DATE NOT NULL
);

CREATE TABLE order_item (
    item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id),
    product_id INT NOT NULL REFERENCES product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0)
);

INSERT INTO customer (name, city) VALUES
('Amit', 'Delhi'), ('Neha', 'Mumbai'), ('Karan', 'Bengaluru'), ('Sneha', 'Pune');

INSERT INTO product (product_name, category, price) VALUES
('Laptop', 'Electronics', 55000), ('Headphones', 'Electronics', 2500),
('Desk Chair', 'Furniture', 7000), ('Notebook Pack', 'Stationery', 500),
('Smart Watch', 'Electronics', 12000);

INSERT INTO orders (customer_id, order_date) VALUES
(1, '2026-10-05'), (2, '2026-10-12'), (1, '2026-11-02'), (3, '2026-11-18');

INSERT INTO order_item (order_id, product_id, quantity) VALUES
(1, 1, 1), (1, 2, 2), (2, 3, 2), (3, 4, 10), (4, 1, 1), (4, 3, 1);

SELECT c.customer_id, c.name, SUM(oi.quantity * p.price) AS total_spent
FROM customer c
INNER JOIN orders o ON c.customer_id = o.customer_id
INNER JOIN order_item oi ON o.order_id = oi.order_id
INNER JOIN product p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
ORDER BY total_spent DESC;

SELECT p.product_id, p.product_name
FROM product p
LEFT JOIN order_item oi ON p.product_id = oi.product_id
WHERE oi.item_id IS NULL;

SELECT o.order_id, SUM(oi.quantity * p.price) AS order_total
FROM orders o
JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
GROUP BY o.order_id
HAVING SUM(oi.quantity * p.price) = (
    SELECT MAX(sub.tot) FROM (
        SELECT SUM(oi2.quantity * p2.price) AS tot
        FROM order_item oi2 JOIN product p2 ON oi2.product_id = p2.product_id
        GROUP BY oi2.order_id
    ) sub
);

SELECT TO_CHAR(o.order_date, 'YYYY-MM') AS month, SUM(oi.quantity * p.price) AS revenue
FROM orders o
JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY month;

SELECT p.category, SUM(oi.quantity) AS units_sold, SUM(oi.quantity * p.price) AS total_sales
FROM product p
JOIN order_item oi ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY total_sales DESC;

SELECT c.name, SUM(oi.quantity * p.price) AS total_spent
FROM customer c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_item oi ON o.order_id = oi.order_id
JOIN product p ON oi.product_id = p.product_id
GROUP BY c.customer_id, c.name
HAVING SUM(oi.quantity * p.price) > (
    SELECT AVG(cust_total) FROM (
        SELECT SUM(oi2.quantity * p2.price) AS cust_total
        FROM orders o2
        JOIN order_item oi2 ON o2.order_id = oi2.order_id
        JOIN product p2 ON oi2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) t
);