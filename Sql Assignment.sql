CREATE TABLE assignment.customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(50),
    registration_date DATE,
    membership_status VARCHAR(10)
);
-- CREATE Products table in the assignment schema
CREATE TABLE assignment.products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10, 2),
    supplier VARCHAR(100),
    stock_quantity INT
);
-- CREATE Sales table in the assignment schema
CREATE TABLE assignment.sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_amount DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES assignment.customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- CREATE Inventory table in the assignment schema
CREATE TABLE assignment.inventory (
    product_id INT PRIMARY KEY,
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES assignment.products(product_id)
);

-- Inserting data into assignment.Customers table
INSERT INTO assignment.Customers 
(customer_id, first_name, last_name, email, phone_number, registration_date, membership_status) 
VALUES
(1, 'Karen', 'Molina', 'gonzalezkimberly@glass.com', '(728)697-1206', '2020-08-27', 'Bronze'),
(2, 'Elizabeth', 'Archer', 'tramirez@gmail.com', '778.104.6553', '2023-08-28', 'Silver'),
(3, 'Roberta', 'Massey', 'davislori@gmail.com', '+1-365-606-7458x399', '2024-06-12', 'Bronze'),
(4, 'Jacob', 'Adams', 'andrew72@hotmail.com', '246-459-1425x462', '2023-02-10', 'Gold'),
(5, 'Cynthia', 'Lowery', 'suarezkiara@ramsey.com', '001-279-688-8177x4015', '2020-11-13', 'Silver'),
(6, 'Emily', 'King', 'igoodwin@howard.com', '(931)575-5422x5900', '2021-05-01', 'Silver'),
(7, 'Linda', 'Larsen', 'pware@yahoo.com', '289-050-2028x7673', '2021-08-20', 'Silver'),
(8, 'Angela', 'Hanson', 'zanderson@gmail.com', '+1-403-917-3585', '2023-03-17', 'Bronze'),
(9, 'Whitney', 'Wilson', 'norma70@yahoo.com', '001-594-317-6656', '2024-01-27', 'Bronze'),
(10, 'Angela', 'Atkins', 'burnsjorge@medina.org', '344.217.5788', '2025-02-05', 'Silver'),
(11, 'Gary', 'Lucero', 'ssnyder@hotmail.com', '001-842-595-7853', '2024-10-08', 'Silver'),
(12, 'Matthew', 'Romero', 'jennifer22@gmail.com', '556.328.91896', '2022-04-07', 'Bronze'),
(13, 'Ronald', 'Thompson', 'hramos@hayes.biz', '298-487-2483', '2023-07-31', 'Bronze'),
(14, 'Suzanne', 'Anderson', 'michaelcole@ruiz-ware.com', '+1-018-029-7257', '2023-11-02', 'Bronze'),
(15, 'Mary', 'Kelly', 'matthewmurphy@gmail.com', '(845)934-9x286', '2021-01-20', 'Bronze'),
(16, 'John', 'George', 'burnettlauren@gmail.com', '+1-708-200-4286', '2022-05-17', 'Bronze'),
(17, 'James', 'Rodriguez', 'brownbrian@blair-sanford.com', '8826047658', '2022-11-25', 'Gold'),
(18, 'Steven', 'Burnett', 'zblackburn@yahoo.com', '(055)912-6726x1246', '2020-01-28', 'Gold'),
(19, 'Jonathan', 'White', 'millsseth@choi-kelly.org', '755-979-1934x772', '2022-02-06', 'Bronze'),
(20, 'Christopher', 'Santiago', 'heidimaddox@hotmail.com', '118-589-6973x058', '2021-10-16', 'Silver'),
(21, 'John', 'Diaz', 'gsmith@hotmail.com', '369.915.4337', '2022-09-17', 'Gold'),
(22, 'Curtis', 'Rose', 'ryanmartinez@moore.com', '(921)461-2128', '2021-12-14', 'Bronze'),
(23, 'Charles', 'Hughes', 'jonesangela@frank-lynn.com', '(152)603-5387x8994', '2024-07-29', 'Silver'),
(24, 'Sarah', 'Cooke', 'whitedennis@tucker.org', '(641)830-6756x56741', '2024-12-15', 'Bronze'),
(25, 'Luis', 'Harrison', 'melvin70@gmail.com', '516.509.9493', '2021-08-19', 'Silver'),
(26, 'Annette', 'Greene', 'aaron68@hall.com', '(733)734-1847x1078', '2025-04-12', 'Bronze'),
(27, 'Melissa', 'Jacobson', 'becklarry@gmail.com', '562-245-7784x4729', '2023-04-28', 'Bronze'),
(28, 'Julie', 'Gardner', 'adamsrodney@hall.com', '+1-014-029-3206x188', '2024-03-31', 'Gold'),
(29, 'Margaret', 'Taylor', 'lfuller@hotmail.com', '(299)340-8900x297', '2021-09-06', 'Bronze'),
(30, 'Erika', 'Mckee', 'wsmith@gmail.com', '(160)040-7321', '2021-05-25', 'Silver'),
(31, 'Donna', 'Whitney', 'justinnicholson@gmail.com', '7086491657', '2022-08-07', 'Gold'),
(32, 'Kristina', 'Wade', 'ashley30@richards-young.com', '603-604-2831x303', '2024-03-16', 'Silver'),
(33, 'Joshua', 'Green', 'ihartman@yahoo.com', '988-232-8285x00933', '2024-05-14', 'Silver'),
(34, 'John', 'Leblanc', 'herickson@green.info', '229.016.2527x20209', '2022-12-24', 'Silver'),
(35, 'Nicholas', 'Campbell', 'ghernandez@hotmail.com', '(982)215-6626', '2022-06-06', 'Gold'),
(36, 'Christopher', 'Hicks', 'ryan48@gmail.com', '884.881.7758', '2021-04-03', 'Silver'),
(37, 'Craig', 'Miller', 'scampbell@johnson.net', '390-328-7286x021', '2024-04-30', 'Silver'),
(38, 'Jennifer', 'Bailey', 'dwright@hotmail.com', '001-992-011-9250', '2022-09-07', 'Silver'),
(39, 'Emma', 'Davis', 'lisalester@hotmail.com', '911.706.3025', '2021-06-04', 'Gold'),
(40, 'Michael', 'Wilson', 'lmerritt@wallace-wang.com', '462.021.3233', '2025-01-14', 'Bronze'),
(41, 'Sarah', 'Church', 'deniseramos@gmail.com', '(840)285-3653x61868', '2021-03-14', 'Silver'),
(42, 'Carolyn', 'Stevenson', 'george62@garrison.net', '040.179.1155', '2024-07-26', 'Silver'),
(43, 'Sarah', 'Cole', 'amandamartin@hotmail.com', '481-651-5206x4800', '2024-07-27', 'Silver'),
(44, 'Jeremiah', 'Lozano', 'bethany38@lopez.net', '846-327-7426', '2023-01-02', 'Bronze'),
(45, 'Leslie', 'Boyd', 'cartermorgan@scott-franco.com', '+1-583-786-3525', '2022-10-22', 'Silver'),
(46, 'Carrie', 'Anderson', 'stevenlivingston@yahoo.com', '+1-086-709-5530x6149', '2024-08-23', 'Gold'),
(47, 'Jared', 'Davis', 'mooretodd@cook.com', '001-069-544-8807x2397', '2022-08-29', 'Bronze'),
(48, 'James', 'Soto', 'patriciaburns@yahoo.com', '129.857.8193x421', '2023-01-27', 'Gold'),
(49, 'Cody', 'Kline', 'bradfordleslie@hotmail.com', '+1-710-706-3703x7998', '2022-06-28', 'Bronze'),
(50, 'Jennifer', 'Perkins', 'austinowens@hill.info', '762.009.1882', '2020-10-19', 'Silver');

select * from assignment.customers;

-- Inserting data into assignment.Products table
INSERT INTO assignment.Products 
(product_id, product_name, category, price, supplier, stock_quantity) 
VALUES
(1, 'Laptop', 'Electronics', 999.99, 'Dell', 50),
(2, 'Smartphone', 'Electronics', 799.99, 'Samsung', 150),
(3, 'Washing Machine', 'Appliances', 499.99, 'LG', 30),
(4, 'Headphones', 'Accessories', 199.99, 'Sony', 100),
(5, 'Refrigerator', 'Appliances', 1200.00, 'Whirlpool', 40),
(6, 'Smart TV', 'Electronics', 1500.00, 'Samsung', 20),
(7, 'Microwave', 'Appliances', 180.00, 'Panasonic', 75),
(8, 'Blender', 'Appliances', 50.00, 'Ninja', 200),
(9, 'Gaming Console', 'Electronics', 350.00, 'Sony', 60),
(10, 'Wireless Mouse', 'Accessories', 25.00, 'Logitech', 300),
(11, 'Keyboard', 'Accessories', 49.99, 'Logitech', 250),
(12, 'Monitor', 'Electronics', 250.00, 'Acer', 120),
(13, 'External Hard Drive', 'Electronics', 80.00, 'Seagate', 90),
(14, 'Tablet', 'Electronics', 400.00, 'Apple', 70),
(15, 'Smartwatch', 'Electronics', 199.99, 'Apple', 120);

select * from assignment.products;

-- Inserting data into assignment.Sales table
INSERT INTO assignment.Sales 
(sale_id, customer_id, product_id, quantity_sold, sale_date, total_amount) 
VALUES
(1, 1, 1, 1, '2023-07-15', 999.99),
(2, 2, 2, 2, '2023-08-20', 1599.98),
(3, 3, 3, 1, '2023-09-10', 499.99),
(4, 4, 4, 3, '2023-07-25', 599.97),
(5, 5, 5, 1, '2023-06-18', 1200.00),
(6, 6, 6, 1, '2023-10-05', 1500.00),
(7, 7, 7, 1, '2023-08-01', 180.00),
(8, 8, 8, 2, '2023-09-02', 100.00),
(9, 9, 9, 1, '2023-10-10', 350.00),
(10, 10, 10, 3, '2023-11-12', 75.00),
(11, 11, 11, 2, '2023-12-01', 100.00),
(12, 12, 12, 1, '2023-12-07', 250.00),
(13, 13, 13, 1, '2024-01-15', 80.00),
(14, 14, 14, 1, '2024-02-05', 400.00),
(15, 15, 15, 1, '2024-01-05', 199.99);

-- Inserting data into assignment.Inventory table
INSERT INTO assignment.inventory 
(product_id, stock_quantity) 
VALUES
(1, 50),
(2, 150),
(3, 30),
(4, 100),
(5, 40),
(6, 20),
(7, 75),
(8, 200),
(9, 60),
(10, 300),
(11, 250),
(12, 120),
(13, 90),
(14, 70),
(15, 120);

-- Select all data from assignment.Customers table
SELECT * FROM assignment.Customers;

-- Select all data from assignment.Products table
SELECT * FROM assignment.Products;

-- Select all data from assignment.Sales table
SELECT * FROM assignment.Sales;

-- Select all data from assignment.Inventory table
SELECT * FROM assignment.Inventory;

1. Write a query to select all data from the `Customers` table.

SELECT * FROM assignment.customers;

2. Write a query to select the total number of products from the `Products` table.

select count (*) as total_products FROM assignment.products;

3. Write a query to select the product name and its price from the `Products` table where the price is greater than 500.

SELECT product_name, price FROM assignment.products WHERE price > 500;

 4. Write a query to find the average price of all products from the `Products` table.

 select AVG(price) as average_price FROM assignment.products;
 
 5. Write a query to find the total sales amount from the `Sales` table.
 
 select sum(total_amount) as total_sales_amount from assignment.sales;
 
 6. Write a query to select distinct membership statuses from the `Customers` table.
 
 SELECT DISTINCT membership_status FROM assignment.customers;
 
 7. Write a query to concatenate first and last names of all customers and show the result as `full_name`.
 
 SELECT CONCAT(first_name, ' ', last_name) AS full_name FROM assignment.customers;

 8. Write a query to find all products in the `Products` table where the category is 'Electronics'.
 
 SELECT * FROM assignment.products WHERE category = 'Electronics';
 
9. Write a query to find the highest price from the `Products` table.

SELECT MAX(price) AS highest_price FROM assignment.products;

10. Write a query to count the number of sales for each product from the `Sales` table.

SELECT product_id, COUNT(*) AS sale_count FROM assignment.sales GROUP BY product_id;

11. Write a query to find the total quantity sold for each product from the `Sales` table.

SELECT product_id, SUM(quantity_sold) AS total_qty FROM assignment.sales GROUP BY product_id;

12. Write a query to find the lowest price of products in the `Products` table.

select MIN(price) as lowest_price from assignment.products;

13. Write a query to find customers who have purchased products with a price greater than 1000.

SELECT DISTINCT c.first_name, c.last_name
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
WHERE p.price > 1000;

14. Write a query to join the `Sales` and `Products` tables on product_id, and select the product name and total sales amount.

SELECT p.product_name, SUM(s.total_amount) AS total_sales
FROM assignment.sales s
JOIN assignment.products p 
ON s.product_id = p.product_id
GROUP BY p.product_name;

15. Write a query to join the `Customers` and `Sales` tables and find the total amount spent by each customer

SELECT c.customer_id, c.first_name, c.last_name,
SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s 
ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name;

16. Write a query to join the `Customers`, `Sales`, and `Products` tables, and show each customer's first and last name, product name, and quantity sold.


SELECT c.first_name, c.last_name, p.product_name, s.quantity_sold
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id;


17. Write a query to perform a self-join on the `Customers` table and find all pairs of customers who have the same membership status.


SELECT c1.customer_id, c2.customer_id, c1.membership_status
FROM assignment.customers c1
JOIN assignment.customers c2
ON c1.membership_status = c2.membership_status
AND c1.customer_id < c2.customer_id;

 --18. Write a query to join the `Sales` and `Products` tables, and calculate the total number of sales for each product.

SELECT p.product_name, COUNT(s.sale_id) AS total_sales
FROM assignment.products p
JOIN assignment.sales s
ON p.product_id = s.product_id
GROUP BY p.product_name;

19.Write a query to find the products in the `Products` table where the stock quantity is less than 10.

SELECT * FROM assignment.products WHERE stock_quantity < 10;

20. Write a query to join the `Sales` table and the `Products` table, and find products with sales greater than 5.

SELECT product_id, SUM(quantity_sold) AS total_sales
FROM assignment.sales
GROUP BY product_id
HAVING SUM(quantity_sold) > 5;

21.
SELECT DISTINCT c.first_name, c.last_name
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
JOIN assignment.products p ON s.product_id = p.product_id
WHERE p.category IN ('Electronics','Appliances');

22.
SELECT p.product_name, SUM(s.total_amount) AS total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name;

23.
SELECT DISTINCT c.first_name, c.last_name
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE EXTRACT(YEAR FROM s.sale_date) = 2023;

24.
SELECT c.first_name, c.last_name,
SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE EXTRACT(YEAR FROM s.sale_date) = 2023
GROUP BY c.first_name, c.last_name
ORDER BY total_spent DESC;

25.
SELECT p.product_name, p.price
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
ORDER BY p.price DESC
LIMIT 1;

26.
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM assignment.sales
WHERE total_amount > 500;

27.
SELECT COUNT(s.sale_id) AS total_sales
FROM assignment.sales s
JOIN assignment.customers c
ON s.customer_id = c.customer_id
WHERE c.membership_status = 'Gold';

28.
SELECT p.product_name, i.stock_quantity
FROM assignment.products p
JOIN assignment.inventory i
ON p.product_id = i.product_id
WHERE i.stock_quantity < 10;

29.
SELECT customer_id, SUM(quantity_sold) AS total_products
FROM assignment.sales
GROUP BY customer_id
HAVING SUM(quantity_sold) > 5;

30.
SELECT product_id, AVG(quantity_sold) AS avg_quantity
FROM assignment.sales
GROUP BY product_id;

31.
SELECT COUNT(*) AS december_sales
FROM assignment.sales
WHERE EXTRACT(MONTH FROM sale_date) = 12
AND EXTRACT(YEAR FROM sale_date) = 2023;

32.
SELECT c.first_name, c.last_name,
SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE EXTRACT(YEAR FROM s.sale_date) = 2023
GROUP BY c.first_name, c.last_name
ORDER BY total_spent DESC;

33.
SELECT p.product_name, i.stock_quantity
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
JOIN assignment.inventory i ON p.product_id = i.product_id
WHERE i.stock_quantity < 5;

34.
SELECT p.product_name, SUM(s.total_amount) AS total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

35.
SELECT c.first_name, c.last_name
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE s.sale_date <= c.registration_date + INTERVAL '7 days';

36.
SELECT p.product_name, s.total_amount
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.price BETWEEN 100 AND 500;

37.
SELECT customer_id, COUNT(*) AS purchases
FROM assignment.sales
GROUP BY customer_id
ORDER BY purchases DESC
LIMIT 1;

38.
SELECT customer_id, SUM(quantity_sold) AS total_quantity
FROM assignment.sales
GROUP BY customer_id;

39.
SELECT product_name, stock_quantity
FROM assignment.products
WHERE stock_quantity = (SELECT MAX(stock_quantity) FROM assignment.products)
OR stock_quantity = (SELECT MIN(stock_quantity) FROM assignment.products);

40.
SELECT p.product_name, SUM(s.quantity_sold) AS total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.product_name LIKE '%Phone%'
GROUP BY p.product_name;

41.
SELECT c.first_name, p.product_name, s.total_amount
FROM assignment.customers c
INNER JOIN assignment.sales s ON c.customer_id = s.customer_id
INNER JOIN assignment.products p ON s.product_id = p.product_id
WHERE c.membership_status = 'Gold';

42.
SELECT p.category, SUM(s.total_amount) AS total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.category;

43.
SELECT p.product_name,
EXTRACT(YEAR FROM s.sale_date) AS year,
EXTRACT(MONTH FROM s.sale_date) AS month,
SUM(s.total_amount) AS total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
GROUP BY p.product_name, year, month;

44.
SELECT p.product_name, i.stock_quantity
FROM assignment.sales s
JOIN assignment.inventory i ON s.product_id = i.product_id
JOIN assignment.products p ON p.product_id = s.product_id
WHERE i.stock_quantity > 0;

45.
SELECT c.first_name, c.last_name,
SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 5;

46.
SELECT COUNT(DISTINCT product_id) AS unique_products
FROM assignment.sales
WHERE EXTRACT(YEAR FROM sale_date) = 2023;

47.
SELECT product_name
FROM assignment.products
WHERE product_id NOT IN (
SELECT product_id
FROM assignment.sales
WHERE sale_date >= CURRENT_DATE - INTERVAL '6 months'
);

48.
SELECT p.product_name, SUM(s.quantity_sold) AS total_quantity
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.price BETWEEN 200 AND 800
GROUP BY p.product_name;

49.
SELECT c.first_name, c.last_name,
SUM(s.total_amount) AS total_spent
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
WHERE EXTRACT(YEAR FROM s.sale_date) = 2023
GROUP BY c.first_name, c.last_name
ORDER BY total_spent DESC
LIMIT 1;

50.
SELECT p.product_name, SUM(s.quantity_sold) AS total_sales
FROM assignment.products p
JOIN assignment.sales s ON p.product_id = s.product_id
WHERE p.price > 200
GROUP BY p.product_name
HAVING SUM(s.quantity_sold) > 100;

51.
SELECT c.customer_id, c.first_name, c.last_name
FROM assignment.customers c
JOIN assignment.sales s ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
HAVING SUM(s.total_amount) >
(
    SELECT AVG(total_spent)
    FROM (
        SELECT SUM(total_amount) AS total_spent
        FROM assignment.sales
        GROUP BY customer_id
    ) avg_spending
);

52.
SELECT *
FROM assignment.products
WHERE price >
(
    SELECT AVG(price)
    FROM assignment.products
);

53.
SELECT *
FROM assignment.customers
WHERE customer_id NOT IN
(
SELECT customer_id
FROM assignment.sales
);

54.
SELECT *
FROM assignment.products
WHERE product_id NOT IN
(
SELECT product_id
FROM assignment.sales
);

55.
SELECT c.first_name, c.last_name, s.total_amount
FROM assignment.sales s
JOIN assignment.customers c
ON s.customer_id = c.customer_id
WHERE s.total_amount =
(
SELECT MAX(total_amount)
FROM assignment.sales
);

56.
SELECT product_id, SUM(total_amount) AS total_sales
FROM assignment.sales
GROUP BY product_id
HAVING SUM(total_amount) >
(
SELECT AVG(total_sales)
FROM (
SELECT SUM(total_amount) total_sales
FROM assignment.sales
GROUP BY product_id
) avg_sales
);

57.
SELECT *
FROM assignment.customers
WHERE registration_date <
(
SELECT AVG(registration_date)
FROM assignment.customers
);

58.
SELECT p.product_name, p.category, p.price
FROM assignment.products p
WHERE p.price >
(
SELECT AVG(price)
FROM assignment.products
WHERE category = p.category
);

59.
SELECT customer_id, SUM(total_amount) AS total_spent
FROM assignment.sales
GROUP BY customer_id
HAVING SUM(total_amount) >
(
SELECT SUM(total_amount)
FROM assignment.sales
WHERE customer_id = 10
);

60.
SELECT product_id, SUM(quantity_sold) AS total_quantity
FROM assignment.sales
GROUP BY product_id
HAVING SUM(quantity_sold) >
(
SELECT AVG(quantity_sold)
FROM assignment.sales
);

61.
WITH customer_spending AS (
SELECT customer_id, SUM(total_amount) AS total_spent
FROM assignment.sales
GROUP BY customer_id
)
SELECT *
FROM customer_spending
ORDER BY total_spent DESC
LIMIT 5;

62.
WITH product_sales AS (
SELECT product_id, SUM(quantity_sold) total_quantity
FROM assignment.sales
GROUP BY product_id
)
SELECT *
FROM product_sales
ORDER BY total_quantity DESC
LIMIT 3;

63.
WITH category_sales AS (
SELECT p.category, SUM(s.total_amount) revenue
FROM assignment.sales s
JOIN assignment.products p
ON s.product_id = p.product_id
GROUP BY p.category
)
SELECT *
FROM category_sales
ORDER BY revenue DESC
LIMIT 1;

64.
WITH purchase_count AS (
SELECT customer_id, COUNT(*) purchases
FROM assignment.sales
GROUP BY customer_id
)
SELECT *
FROM purchase_count
WHERE purchases > 2;

65.
WITH product_qty AS (
SELECT product_id, SUM(quantity_sold) total_qty
FROM assignment.sales
GROUP BY product_id
)
SELECT *
FROM product_qty
WHERE total_qty >
(
SELECT AVG(total_qty) FROM product_qty
);

66.
WITH spending AS (
SELECT customer_id, SUM(total_amount) total_spent
FROM assignment.sales
GROUP BY customer_id
)
SELECT *
FROM spending
WHERE total_spent >
(
SELECT AVG(total_spent) FROM spending
);

67.
WITH revenue AS (
SELECT product_id, SUM(total_amount) revenue
FROM assignment.sales
GROUP BY product_id
)
SELECT *
FROM revenue
ORDER BY revenue DESC;

68.
WITH monthly_sales AS (
SELECT DATE_TRUNC('month', sale_date) month,
SUM(total_amount) revenue
FROM assignment.sales
GROUP BY month
)
SELECT *
FROM monthly_sales
ORDER BY revenue DESC
LIMIT 1;

69.
WITH sales_count AS (
SELECT product_id, COUNT(customer_id) purchases
FROM assignment.sales
GROUP BY product_id
)
SELECT *
FROM sales_count
WHERE purchases > 3;

70.
WITH product_sales AS (
SELECT product_id, SUM(quantity_sold) total_qty
FROM assignment.sales
GROUP BY product_id
)
SELECT *
FROM product_sales
WHERE total_qty <
(
SELECT AVG(total_qty)
FROM product_sales
);

71.
SELECT customer_id,
SUM(total_amount) total_spent,
RANK() OVER(ORDER BY SUM(total_amount) DESC) ranking
FROM assignment.sales
GROUP BY customer_id;

72.
SELECT product_id,
SUM(quantity_sold) total_qty,
RANK() OVER(ORDER BY SUM(quantity_sold) DESC)
FROM assignment.sales
GROUP BY product_id;

73.
SELECT *
FROM (
SELECT customer_id,
SUM(total_amount) total_spent,
RANK() OVER(ORDER BY SUM(total_amount) DESC) rnk
FROM assignment.sales
GROUP BY customer_id
) ranked
WHERE rnk = 3;

74.
SELECT *
FROM (
SELECT product_name, price,
RANK() OVER(ORDER BY price DESC) rnk
FROM assignment.products
) ranked
WHERE rnk = 2;

75.
SELECT product_name, category, price,
RANK() OVER(PARTITION BY category ORDER BY price DESC)
FROM assignment.products;

76.
SELECT customer_id,
COUNT(*) purchases,
RANK() OVER(ORDER BY COUNT(*) DESC)
FROM assignment.sales
GROUP BY customer_id;

77.
SELECT sale_date, total_amount,
SUM(total_amount) OVER(ORDER BY sale_date) running_total
FROM assignment.sales;

78.
SELECT sale_id, sale_date, total_amount,
LAG(total_amount) OVER(ORDER BY sale_date)
FROM assignment.sales;

79.
SELECT sale_id, sale_date, total_amount,
LEAD(total_amount) OVER(ORDER BY sale_date)
FROM assignment.sales;

80.
SELECT customer_id,
SUM(total_amount) total_spent,
NTILE(4) OVER(ORDER BY SUM(total_amount) DESC)
FROM assignment.sales
GROUP BY customer_id;

81.
SELECT customer_id
FROM assignment.sales s
JOIN assignment.products p
ON s.product_id = p.product_id
GROUP BY customer_id
HAVING COUNT(DISTINCT category) > 1;

82.
SELECT c.customer_id
FROM assignment.customers c
JOIN assignment.sales s
ON c.customer_id = s.customer_id
WHERE s.sale_date <= c.registration_date + INTERVAL '7 days';

83.
SELECT *
FROM assignment.products
WHERE stock_quantity <
(
SELECT AVG(stock_quantity)
FROM assignment.products
);

84.
SELECT customer_id, product_id, COUNT(*)
FROM assignment.sales
GROUP BY customer_id, product_id
HAVING COUNT(*) > 1;

85.
SELECT p.category, SUM(s.total_amount)
FROM assignment.sales s
JOIN assignment.products p
ON s.product_id = p.product_id
GROUP BY p.category
ORDER BY SUM(s.total_amount) DESC;

86.
SELECT *
FROM (
SELECT product_id,
SUM(quantity_sold) total_qty,
RANK() OVER(ORDER BY SUM(quantity_sold) DESC) rnk
FROM assignment.sales
GROUP BY product_id
) ranked
WHERE rnk <= 3;

87.
SELECT DISTINCT c.customer_id
FROM assignment.sales s
JOIN assignment.products p
ON s.product_id = p.product_id
JOIN assignment.customers c
ON s.customer_id = c.customer_id
WHERE p.price =
(
SELECT MAX(price)
FROM assignment.products
);

88.
SELECT product_id,
COUNT(DISTINCT customer_id) customers
FROM assignment.sales
GROUP BY product_id
ORDER BY customers DESC;

89.
SELECT DISTINCT customer_id
FROM assignment.sales
WHERE total_amount >
(
SELECT AVG(total_amount)
FROM assignment.sales
);

90.
SELECT customer_id,
SUM(quantity_sold)
FROM assignment.sales
GROUP BY customer_id
HAVING SUM(quantity_sold) >
(
SELECT AVG(quantity_sold)
FROM assignment.sales
);

91.
SELECT *
FROM (
SELECT customer_id,
SUM(total_amount) total_spent,
NTILE(10) OVER(ORDER BY SUM(total_amount) DESC) decile
FROM assignment.sales
GROUP BY customer_id
) ranked
WHERE decile = 1;

92.
WITH product_revenue AS (
SELECT product_id,
SUM(total_amount) revenue
FROM assignment.sales
GROUP BY product_id
)
SELECT *
FROM product_revenue
ORDER BY revenue DESC;

93.
SELECT customer_id
FROM (
SELECT customer_id,
sale_date,
LAG(sale_date) OVER(PARTITION BY customer_id ORDER BY sale_date) prev_date
FROM assignment.sales
) t
WHERE sale_date = prev_date + INTERVAL '1 month';

94.
SELECT p.product_name,
p.stock_quantity - COALESCE(SUM(s.quantity_sold),0) difference
FROM assignment.products p
LEFT JOIN assignment.sales s
ON p.product_id = s.product_id
GROUP BY p.product_name, p.stock_quantity
ORDER BY difference DESC;

95.
WITH spending AS (
SELECT c.customer_id, c.membership_status,
SUM(s.total_amount) total_spent
FROM assignment.customers c
JOIN assignment.sales s
ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.membership_status
)
SELECT *
FROM spending s1
WHERE total_spent >
(
SELECT AVG(total_spent)
FROM spending s2
WHERE s1.membership_status = s2.membership_status
);

96.
WITH category_sales AS (
SELECT p.product_id, p.category,
SUM(s.quantity_sold) qty
FROM assignment.sales s
JOIN assignment.products p
ON s.product_id = p.product_id
GROUP BY p.product_id, p.category
)
SELECT *
FROM category_sales cs1
WHERE qty >
(
SELECT AVG(qty)
FROM category_sales cs2
WHERE cs1.category = cs2.category
);

97.
SELECT *
FROM (
SELECT customer_id, sale_id, total_amount,
total_amount / SUM(total_amount) OVER(PARTITION BY customer_id) ratio
FROM assignment.sales
) ranked
ORDER BY ratio DESC
LIMIT 1;

98.
SELECT *
FROM (
SELECT p.product_name, p.category,
SUM(s.quantity_sold) qty,
RANK() OVER(PARTITION BY p.category ORDER BY SUM(s.quantity_sold) DESC) rnk
FROM assignment.sales s
JOIN assignment.products p
ON s.product_id = p.product_id
GROUP BY p.product_name, p.category
) ranked
WHERE rnk <= 3;

99.
SELECT *
FROM (
SELECT customer_id,
SUM(total_amount) total_spent,
RANK() OVER(ORDER BY SUM(total_amount) DESC) rnk
FROM assignment.sales
GROUP BY customer_id
) ranked
WHERE rnk = 1;

100.
SELECT product_id
FROM assignment.sales
GROUP BY product_id
HAVING COUNT(DISTINCT EXTRACT(YEAR FROM sale_date)) =
(
SELECT COUNT(DISTINCT EXTRACT(YEAR FROM sale_date))
FROM assignment.sales
);
