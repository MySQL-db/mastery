CREATE DATABASE tan_org;

CREATE TABLE employees (
					employeeID INT,
					name VARCHAR(25),
					department VARCHAR(25),
					salary DECIMAL(10, 2),
					HireDate date
);

INSERT INTO employees
VALUES
	(101, 'John Doe', 'Marketing', 6000, '2022-04-01');

SELECT * FROM employees;

INSERT INTO employees
VALUES
	(102, 'Clarise Tan', 'Sales', 2000, '2024-08-02'),
	(103, 'Vincent Delotina', 'Marketing', 6400, '2023-09-07'),
	(104, 'Monica Aron', 'Marketing', 6750, '2021-02-02'),
	(105, 'Pauline Bustamante', 'Sales', 4500, '2022-04-09');

CREATE TABLE products (
					productID INT,
					name VARCHAR(25),
					category VARCHAR(25),
					price DECIMAL(10, 2),
					quantity INT
);


INSERT INTO products
VALUES
	(11, 'Smartphone', 'Electronics', 799.99, 100),
	(1, 'cupcake', 'pastries', 200.00, 200),
	(2, 'brownies', 'pastries', 302.50, 200),
	(3, 'cookies', 'pastries', 250.00, 100),
	(4, 'pasta with chicken wings', 'main course', 490.99, 200);

SELECT * FROM products;

-- Increase the salary of all employees in the 'sales' department by 10%
UPDATE employees
SET salary = salary + salary * 0.1
WHERE department = 'Sales';

-- Update the price of the products with productID = 3 to 99.99
UPDATE products
SET price = 99.99
WHERE productID = 3;

-- Delete the employee with employeeID = 102
DELETE FROM employees
WHERE employeeID = 102;

-- Remove all products with a Quantity less than 10
DELETE FROM products
WHERE quantity < 10;