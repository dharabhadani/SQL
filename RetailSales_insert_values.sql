-- Customers
INSERT INTO customers (customer_id, first_name,last_name, email,city, country, signup_date) VALUES
(1, 'Alice', 'Morgan',   'alice@email.com','New York',   'USA',       '2023-01-15'),
(2, 'Bruno','Silva',    'bruno@email.com', 'Amazonas',  'Brazil',    '2023-03-22'),
(3, 'Chloe' ,'Dubois',   'chloe@email.com','Paris',   'France',    '2023-05-10'),
(4, 'David','Kim',      'david@email.com', 'Seoul',  'South Korea','2023-07-01'),
(5, 'Eva',' Fischer',    'eva@email.com',  'Munich',   'Germany',   '2024-01-05'),
(6, 'Frank',' Nguyen',   'frank@email.com', 'Hanoi',  'Vietnam',   '2024-02-18'),
(7, 'Grace',' Patel',    'grace@email.com', 'Surat',  'India',     '2024-03-30'),
(8, 'Hiro',' Tanaka',    'hiro@email.com',  'Tokyo',  'Japan',     '2024-05-12'),
(9, 'Swara',' Tank',    'swara@email.com',  'Delhi',  'India',     '2025-05-2');

 

-- Categories
INSERT INTO categories (category_id, category_name, parent_id) VALUES
(1, 'Electronics',NULL),
(2, 'Smartphones',     1),
(3, 'Laptops',         1),
(4, 'Fashion',         NULL),
(5, 'Men''s Clothing', 4),
(6, 'Home & Garden',   NULL);
 
-- Products
INSERT INTO products (product_id, product_name, category_id, unit_price, stoke_quantity) VALUES
(1,  'Galaxy Pro 15',      2,  999.00, 120),
(2,  'iPhone Ultra',       2, 1199.00,  80),
(3,  'DevBook Air',        3, 1399.00,  45),
(4,  'SlimNote X1',        3,  849.00,  60),
(5,  'Classic Oxford Shirt',5, 59.99, 300),
(6,  'Slim Chino Pants',   5,  49.99, 200),
(7,  'Smart LED Bulb Pack',6,   29.99, 500),
(8,  'Cordless Drill Set', 6,   89.99,  90);
 

-- Orders
INSERT INTO orders (order_id, customer_id, order_date, status, shipping_country) VALUES

(1,  1, '2024-01-10 09:00', 'delivered',  'USA'),
(2,  2, '2024-01-15 14:30', 'delivered',  'Brazil'),
(3,  3, '2024-02-01 11:00', 'delivered',  'France'),
(4,  4, '2024-02-20 16:45', 'shipped',    'South Korea'),
(5,  1, '2024-03-05 08:15', 'delivered',  'USA'),
(6,  5, '2024-03-18 10:30', 'processing', 'Germany'),
(7,  6, '2024-04-02 13:00', 'cancelled',  'Vietnam'),
(8,  7, '2024-04-15 09:45', 'delivered',  'India'),
(9,  8, '2024-05-01 12:00', 'shipped',    'Japan'),
(10, 3, '2024-05-20 15:30', 'pending',    'France'),
(11, 2, '2024-06-01 10:00', 'delivered',  'Brazil'),
(16, 1, '2023-06-10 11:30', 'delivered',  'USA'),
(13, 1, '2025-06-10 11:30', 'delivered',  'USA'),
(14, 1, '2025-06-10 11:30', 'delivered',  'USA'),
(15, 1, '2025-06-10 11:30', 'delivered',  'USA'),


 
-- Order Items
INSERT INTO order_items (order_item_id,order_id, product_id, quantity, unit_price) VALUES
(1,1,  1, 1,  999.00),
(2,1,  7, 2,   29.99),
(3,2,  5, 3,   59.99),
(4,2,  6, 2,   49.99),
(5,3, 3, 1, 1399.00),
(6,4, 2, 1, 1199.00),
(7,5, 4, 1,  849.00),
(8,5, 8, 1,   89.99),
(9,6, 3, 2, 1399.00),
(10,7,  1, 1,  999.00),
(11,8,  7, 3,   29.99),
(12,9,  2, 1, 1199.00),
(13,10, 6, 4,   49.99),
(14,11, 1, 1,  999.00),
(15,11, 5, 2,   59.99),
(16,12, 4, 1,  849.00);
 
-- Reviews
INSERT INTO reviews (review_id, product_id, customer_id, rating, review_date, comment) VALUES
(1,1, 1, 5, '2024-01-20', 'Amazing phone, super fast!'),
(2,1, 2, 4, '2024-06-10', 'Great value for the price.'),
(3,3, 3, 5, '2024-02-10', 'Best laptop I have ever owned.'),
(4,2, 4, 4, '2024-03-01', 'Excellent camera and battery.'),
(5,4, 1, 3, '2024-03-15', 'Good but runs warm under load.'),
(6,5, 2, 4, '2024-01-25', 'Nice quality, fits well.'),
(7,7, 8, 5, '2024-05-10', 'Easy setup, works perfectly.'),
(8,8, 7, 4, '2024-04-25', 'Solid drill set, good power.');
 