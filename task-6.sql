-- Drop tables if already exist
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

-- Create Customers table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);

-- Create Products table
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Create Orders table
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Insert Customers
INSERT INTO Customers VALUES
(1, 'Ashlesh', 'Hyderabad'),
(2, 'Sony', 'Mumbai'),
(3, 'Gagana', 'Chennai'),
(4, 'Hasvitha', 'Bangalore'),
(5, 'Rohit', 'Delhi');

-- Insert Products
INSERT INTO Products VALUES
(101, 'iPhone', 'Electronics', 80000),
(102, 'Laptop', 'Electronics', 60000),
(103, 'Headphones', 'Accessories', 2000),
(104, 'Shoes', 'Fashion', 4000),
(105, 'Smart Watch', 'Electronics', 15000);

-- Insert Orders
INSERT INTO Orders VALUES
(201, 1, 101, 1),   -- Ashlesh bought iPhone
(202, 2, 102, 1),   -- Sony bought Laptop
(203, 3, 103, 2),   -- Gagana bought Headphones
(204, 4, 105, 1),   -- Hasvitha bought Smart Watch
(205, 5, 104, 3);   -- Rohit bought Shoes


-- SUBQUERIES & NESTED QUERIES


-- 1. Scalar Subquery: Find product with maximum price
SELECT product_name, price
FROM Products
WHERE price = (SELECT MAX(price) FROM Products);

-- 2. Subquery in WHERE: Customers who ordered products above 50,000
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Orders
    WHERE product_id IN (
        SELECT product_id FROM Products WHERE price > 50000
    )
);

-- 3. Correlated Subquery: Find customers who bought products more expensive than average price
SELECT customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1 FROM Orders o
    JOIN Products p ON o.product_id = p.product_id
    WHERE o.customer_id = c.customer_id
    AND p.price > (SELECT AVG(price) FROM Products)
);

-- 4. Subquery in FROM (Derived Table): Show average price by category
SELECT category, avg_price
FROM (
    SELECT category, AVG(price) AS avg_price
    FROM Products
    GROUP BY category
) DerivedTable;

-- 5. Multiple Row Subquery with IN: List all products ordered by Sony
SELECT product_name
FROM Products
WHERE product_id IN (
    SELECT product_id FROM Orders
    WHERE customer_id = (SELECT customer_id FROM Customers WHERE customer_name = 'Sony')
);

-- 6. EXISTS Example: Find customers who have placed at least one order
SELECT customer_name
FROM Customers c
WHERE EXISTS (
    SELECT 1 FROM Orders o WHERE o.customer_id = c.customer_id
);
