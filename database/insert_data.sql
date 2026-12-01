
-- ============================================
-- RETAIL SALES ANALYSIS SYSTEM
-- FILE: insert_data.sql
-- DATABASE: retail_sales
-- ============================================

USE retail_sales;


-- Insert Customers

INSERT INTO customers
(customer_name, email, city, join_date)
VALUES
('Aman Sharma', 'aman@gmail.com', 'Mumbai', '2026-01-15'),
('Riya Patel', 'riya@gmail.com', 'Pune', '2026-02-10'),
('Karan Mehta', 'karan@gmail.com', 'Nagpur', '2026-03-05'),
('Sneha Desai', 'sneha@gmail.com', 'Nashik', '2026-04-20'),
('Rahul Verma', 'rahul@gmail.com', 'Mumbai', '2026-05-12');


-- Insert Products

INSERT INTO products
(product_name, category, price)
VALUES
('Laptop', 'Electronics', 55000),
('Smartphone', 'Electronics', 25000),
('Headphones', 'Accessories', 2000),
('Keyboard', 'Accessories', 1500),
('Mouse', 'Accessories', 800),
('Office Chair', 'Furniture', 7500),
('Study Table', 'Furniture', 6000),
('USB Cable', 'Accessories', 300);


-- Insert Orders

INSERT INTO orders
(customer_id, order_date, order_status)
VALUES
(1, '2026-11-20', 'Delivered'),
(2, '2026-11-21', 'Pending'),
(3, '2026-11-22', 'Shipped'),
(1, '2026-11-23', 'Delivered'),
(4, '2026-11-24', 'Cancelled'),
(5, '2026-11-25', 'Delivered');


-- Insert Order Items

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),
(2, 2, 1, 25000),
(2, 5, 1, 800),
(3, 4, 2, 1500),
(3, 8, 3, 300),
(4, 6, 1, 7500),
(6, 7, 1, 6000);
