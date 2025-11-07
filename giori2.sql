CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_name VARCHAR(100),
    quantity INT,
    price NUMERIC(10,2)
);
INSERT INTO customers (customer_name, city) VALUES
('Nguyễn Văn A', 'Hà Nội'),
('Trần Thị B', 'Đà Nẵng'),
('Lê Văn C', 'Hồ Chí Minh'),
('Phạm Thị D', 'Hà Nội');

INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-05', 5000),
(1, '2025-02-10', 3000),
(2, '2025-02-15', 4000),
(3, '2025-03-01', 12000),
(4, '2025-03-05', 800);

INSERT INTO order_items (order_id, product_name, quantity, price) VALUES
(1, 'Laptop Dell', 1, 5000),
(2, 'Bàn học gỗ', 3, 1000),
(3, 'IPhone 15', 2, 2000),
(4, 'Ghế xoay', 6, 2000),
(5, 'Tai nghe Sony', 1, 800);
--1
SELECT 
    c.customer_name AS "Tên khách hàng",
    o.order_date AS "Ngày đặt hàng",
    o.total_amount AS "Tổng tiền"
FROM 
    customers AS c
JOIN 
    orders AS o ON c.customer_id = o.customer_id
ORDER BY 
    o.order_date;
--2
SELECT
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS avg_order_value,
    MAX(total_amount) AS max_order_value,
    MIN(total_amount) AS min_order_value,
    COUNT(order_id) AS order_count
FROM 
    orders;
--3
SELECT 
    c.city,
    SUM(o.total_amount) AS total_city_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.city
HAVING 
    SUM(o.total_amount) > 10000
ORDER BY 
    total_city_revenue DESC;
--4
SELECT 
    c.customer_name,
    c.city,
    o.order_date,
    oi.product_name,
    oi.quantity,
    oi.price,
    (oi.quantity * oi.price) AS total_item_amount
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
JOIN 
    order_items oi ON o.order_id = oi.order_id
ORDER BY 
    o.order_date;
--5
SELECT 
    c.customer_name,
    SUM(o.total_amount) AS total_revenue
FROM 
    customers c
JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_name
HAVING 
    SUM(o.total_amount) = (
        SELECT MAX(total_sum)
        FROM (
            SELECT SUM(total_amount) AS total_sum
            FROM orders
            GROUP BY customer_id
        ) AS sub
    );
