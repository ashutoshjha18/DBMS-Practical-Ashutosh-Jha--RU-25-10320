-- Name: Ashutosh Jha
-- Roll Number: RU-25-10320
-- Unit Number: 4
-- Question Number: 4.2
-- Practical Title: Normalization Case Study: 1NF to BCNF

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(80) NOT NULL,
    customer_city VARCHAR(50) NOT NULL
);

CREATE TABLE product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(80) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price > 0)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL REFERENCES customer(customer_id)
);

CREATE TABLE order_item (
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO customer VALUES (1, 'Riya Sharma', 'Delhi'), (2, 'Kunal Mehta', 'Mumbai');
INSERT INTO product VALUES (101, 'Keyboard', 1500.00), (102, 'Mouse', 700.00);
INSERT INTO orders VALUES (5001, '2026-12-01', 1), (5002, '2026-12-02', 2);
INSERT INTO order_item VALUES (5001, 101, 1), (5001, 102, 2), (5002, 101, 3);

SELECT o.order_id, o.order_date, c.customer_id, c.customer_name, c.customer_city,
       p.product_id, p.product_name, p.unit_price, oi.quantity
FROM order_item oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customer c ON o.customer_id = c.customer_id
JOIN product p ON oi.product_id = p.product_id;