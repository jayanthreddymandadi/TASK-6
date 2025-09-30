-- Connect to database
\c sales_db;

-- Create schema and table
CREATE SCHEMA online_sales;

CREATE TABLE online_sales.orders (
    order_id SERIAL PRIMARY KEY,
    order_date DATE NOT NULL,
    amount NUMERIC(10,2) NOT NULL,
    product_id INT NOT NULL
);

-- Insert sample data
INSERT INTO online_sales.orders (order_date, amount, product_id) VALUES
('2023-01-05', 250.00, 1),
('2023-01-15', 300.00, 2),
('2023-01-20', 450.00, 3),
('2023-02-02', 500.00, 2),
('2023-02-10', 700.00, 1),
('2023-02-15', 400.00, 3),
('2023-03-05', 600.00, 2),
('2023-03-15', 1000.00, 1),
('2023-03-20', 1200.00, 3),
('2023-04-01', 900.00, 2),
('2023-04-10', 750.00, 1),
('2023-04-15', 500.00, 3);

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales.orders
GROUP BY order_year, order_month
ORDER BY order_year, order_month;

SELECT 
    EXTRACT(YEAR FROM order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM online_sales.orders
GROUP BY order_year, order_month
ORDER BY total_revenue DESC
LIMIT 3;

