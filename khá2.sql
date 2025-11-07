--1
SELECT 
    p.product_name, 
    SUM(o.total_price) AS total_revenue
FROM 
    products p
JOIN 
    orders o ON p.product_id = o.product_id
GROUP BY 
    p.product_name
ORDER BY 
    total_revenue DESC
LIMIT 1;
--2
SELECT 
    p.category, 
    SUM(o.total_price) AS total_sales
FROM 
    products p
JOIN 
    orders o ON p.product_id = o.product_id
GROUP BY 
    p.category;
--3
SELECT 
    p.category
FROM 
    products p
JOIN 
    orders o ON p.product_id = o.product_id
GROUP BY 
    p.category, p.product_name
HAVING 
    SUM(o.total_price) = (
        SELECT MAX(total_revenue)
        FROM (
            SELECT SUM(o2.total_price) AS total_revenue
            FROM orders o2
            GROUP BY o2.product_id
        ) AS sub
    )

INTERSECT

SELECT 
    p.category
FROM 
    products p
JOIN 
    orders o ON p.product_id = o.product_id
GROUP BY 
    p.category
HAVING 
    SUM(o.total_price) > 3000;
