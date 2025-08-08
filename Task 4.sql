USE sales;

CREATE TABLE Sales (
    id INTEGER PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    price DECIMAL(10, 2)
);

INSERT INTO sales (id, product, category, quantity, price) 
VALUES 
(1, 'Pen',	'Stationery',	10,	5),
(2,	'Notebook',	'Stationery', 5, 20),
(3,	'Apple',	'Fruits', 20,	3),
(4, 'Banana',	'Fruits',	15,	2),
(5,	'Marker',	'Stationery',	8,	15);

SELECT * FROM sales;

SELECT 
    category,
    SUM(quantity * price) AS total_sales
FROM sales
GROUP BY category;

SELECT 
    category,
    COUNT(*) AS product_count
FROM sales
GROUP BY category;

SELECT 
    category,
    AVG(price) AS avg_price
FROM sales
GROUP BY category;

SELECT 
    category,
    SUM(quantity * price) AS total_sales
FROM sales
GROUP BY category
HAVING SUM(quantity * price) > 100;


