CREATE DATABASE IF NOT EXISTS fp_db;
USE fp_db;
CREATE TABLE customers (
    customer_id INT  PRIMARY KEY,
    customer_name VARCHAR(100),
    gender VARCHAR(10),
    age INT
);
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    order_month VARCHAR(15),
    order_time TIME,
    customer_id INT,
    state VARCHAR(50),
    category VARCHAR(50),
    product_name VARCHAR(100),
    amount DECIMAL(20,2),
    order_status VARCHAR(30),
    payment_method VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO customers (customer_id, customer_name, gender, age) VALUES(1001, 'Rohan Mehta', 'Male', 22),
(1002, 'Anjali Sharma', 'Female', 28),
(1003, 'Vikram Singh', 'Male', 35),
(1004, 'Meera Nair', 'Female', 42),
(1005, 'Arjun Das', 'Male', 19),
(1006, 'Neha Kumari', 'Female', 33),
(1007, 'Rahul Patil', 'Male', 26),
(1008, 'Divya Reddy', 'Female', 30),
(1009, 'Karan Gill', 'Male', 45),
(1010, 'Priya Sinha', 'Female', 37),
(1011, 'Amit Joshi', 'Male', 23),
(1012, 'Sneha Roy', 'Female', 31),
(1013, 'Mohit Agarwal', 'Male', 29),
(1014, 'Pooja Bhatt', 'Female', 34),
(1015, 'Sunny Paul', 'Male', 40);

INSERT INTO orders (
    order_date, order_month, order_time, customer_id, state,
    category, product_name, amount, order_status, payment_method)
VALUES
('2024-07-01', 'July', '10:15:00', 1001, 'Maharashtra', 'Electronics', 'Bluetooth Headphones', 1299.00, 'Delivered', 'UPI'),
('2024-07-01', 'July', '12:30:00', 1002, 'Karnataka', 'Fashion', 'Men\'s T-shirt', 499.00, 'Shipped', 'Credit Card'),
('2024-10-02', 'Oct', '14:05:00', 1003, 'Delhi', 'Books', 'Competitive Exam Book', 299.00, 'Delivered', 'COD'),
('2024-09-02', 'Sep', '09:45:00', 1004, 'Tamil Nadu', 'Home Appliances', 'Electric Kettle', 899.00, 'Cancelled', 'Debit Card'),
('2024-08-03', 'Aug', '11:20:00', 1005, 'Kerala', 'Beauty', 'Face Wash', 199.00, 'Returned', 'Wallet'),
('2024-06-03', 'July', '13:30:00', 1006, 'West Bengal', 'Grocery', 'Organic Rice 5kg', 599.00, 'Delivered', 'UPI'),
('2024-03-04', 'March', '08:10:00', 1007, 'Gujarat', 'Toys', 'Lego Set', 1099.00, 'Delivered', 'Credit Card'),
('2025-01-04', 'Jan', '15:00:00', 1008, 'Rajasthan', 'Electronics', 'Smartwatch', 2499.00, 'Shipped', 'Net Banking'),
('2025-02-05', 'Feb', '16:30:00', 1009, 'Punjab', 'Fashion', 'Ladies Handbag', 999.00, 'Delivered', 'COD'),
('2025-03-05', 'March', '17:45:00', 1010, 'Haryana', 'Footwear', 'Running Shoes', 1799.00, 'Delivered', 'UPI'),
('2025-04-06', 'April', '10:00:00', 1011, 'Uttar Pradesh', 'Books', 'Romantic Novel', 149.00, 'Shipped', 'Wallet'),
('2025-06-06', 'June', '11:30:00', 1012, 'Bihar', 'Fashion', 'Denim Jeans', 799.00, 'Delivered', 'Credit Card'),
('2025-05-07', 'May', '13:00:00', 1013, 'Chhattisgarh', 'Kitchen', 'Mixer Grinder', 2199.00, 'Cancelled', 'Net Banking'),
('2025-07-07', 'July', '14:30:00', 1014, 'Assam', 'Grocery', 'Cooking Oil 1L', 169.00, 'Delivered', 'UPI'),
('2025-07-07', 'July', '18:00:00', 1015, 'Odisha', 'Electronics', 'USB Cable', 199.00, 'Delivered', 'COD');

SELECT * FROM customers;

SELECT * FROM orders;

SELECT * FROM orders WHERE state = 'Karnataka';

SELECT * FROM orders  WHERE state IN ('Maharashtra', 'Delhi', 'Tamil Nadu');

SELECT DISTINCT category FROM orders;

SELECT payment_method, COUNT(*) AS total_orders FROM orders GROUP BY payment_method;

SELECT SUM(amount) AS total_revenue FROM orders;

SELECT MAX(amount) AS highest_sales FROM orders;

SELECT MIN(amount) AS lowest_sales FROM orders;

SELECT * FROM orders WHERE amount = (SELECT MAX(amount) FROM orders);

SELECT * FROM orders WHERE amount = (SELECT MIN(amount) FROM orders);

SELECT AVG(amount) AS average_sales FROM orders;

SELECT category, AVG(amount) AS avg_sales FROM orders GROUP BY category;

SELECT state, AVG(amount) AS avg_sales FROM orders GROUP BY state;

SELECT customer_id, customer_name, COUNT(*) AS duplicate_count
FROM customers
GROUP BY customer_id, customer_name
HAVING duplicate_count > 1;

SELECT 
    c.customer_id,
    c.customer_name,
    SUM(o.amount) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_revenue DESC;

SELECT 
    o.state,
    ROUND(AVG(o.amount), 2) AS avg_order_value
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY o.state
ORDER BY avg_order_value DESC;

SELECT 
    c.gender,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.amount), 2) AS total_sales
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.gender;

SELECT 
    o.state,
    o.category,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY o.state, o.category
ORDER BY total_orders DESC;

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    ROUND(SUM(o.amount), 2) AS total_spent,
    ROUND(AVG(o.amount), 2) AS avg_order_value,
    MAX(o.amount) AS highest_order_value
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

ALTER TABLE orders ADD COLUMN Amounts DECIMAL(20,2);

SELECT * FROM orders WHERE amount > 1500;

SELECT order_month, COUNT(*) AS orders
FROM orders
WHERE order_month IN ('July', 'March')
GROUP BY order_month;

ALTER TABLE customers ADD COLUMN age_group VARCHAR(20);

ALTER TABLE orders ADD COLUMN delivery_rating INT;

ALTER TABLE orders  CHANGE amount total_amount DECIMAL(20,2);

RENAME TABLE orders TO flipkart_orders;

ALTER TABLE flipkart_orders
ADD CONSTRAINT fk_customer
FOREIGN KEY (customer_id)
REFERENCES customers(customer_id);

SELECT DISTINCT customer_id 
FROM flipkart_orders
WHERE customer_id NOT IN (SELECT customer_id FROM customers);



DROP TABLE customers;
DROP TABLE orders;

-- Create a log table to store trigger activity
CREATE TABLE order_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    action_type VARCHAR(50),
    action_time DATETIME
);

-- Trigger to log new order insertions
DELIMITER //
CREATE TRIGGER after_order_insert
AFTER INSERT ON flipkart_orders
FOR EACH ROW
BEGIN
    INSERT INTO order_log (order_id, action_type, action_time)
    VALUES (NEW.order_id, 'NEW ORDER INSERTED', NOW());
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER before_order_insert
BEFORE INSERT ON flipkart_orders
FOR EACH ROW
BEGIN
    IF NEW.total_amount < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Order amount cannot be negative';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE GetRevenueByState(IN input_state VARCHAR(50))
BEGIN
    SELECT 
        o.state,
        COUNT(o.order_id) AS total_orders,
        SUM(o.total_amount) AS total_revenue
    FROM flipkart_orders o
    WHERE o.state = input_state
    GROUP BY o.state;
END //
DELIMITER ;

CALL GetRevenueByState('Karnataka');

DELIMITER //
CREATE PROCEDURE GetCustomerSummary(IN input_customer_id INT)
BEGIN
    SELECT 
        c.customer_name,
        COUNT(o.order_id) AS total_orders,
        SUM(o.total_amount) AS total_spent,
        AVG(o.total_amount) AS avg_order_value
    FROM customers c
    JOIN flipkart_orders o ON c.customer_id = o.customer_id
    WHERE c.customer_id = input_customer_id
    GROUP BY c.customer_name;
END //
DELIMITER ;

CALL GetCustomerSummary(1001);

DELIMITER //
CREATE PROCEDURE GetTopCategory()
BEGIN
    SELECT 
        category,
        SUM(total_amount) AS total_revenue
    FROM flipkart_orders
    GROUP BY category
    ORDER BY total_revenue DESC
    LIMIT 1;
END //
DELIMITER ;

CALL GetTopCategory();

#Index

CREATE INDEX idx_orders_order_id ON flipkart_orders(order_id);
CREATE INDEX idx_orders_order_month ON flipkart_orders(order_month);

SHOW INDEXES FROM flipkart_orders;

#view

CREATE VIEW customers_order_summary AS
SELECT 
    c.customer_id,
    c.customer_name,
    c.gender,
    c.age,
    o.order_id,
    o.order_date,
    o.order_month,
    o.order_time,
    o.state,
    o.category,
    o.product_name,
    o.total_amount,
    o.order_status,
    o.payment_method
FROM customers c
JOIN flipkart_orders o 
ON c.customer_id = o.customer_id;

SELECT * FROM customer_order_summary;



