-- 8 ПРАКТИКА
-- Создание таблицы Покупателей
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    registration_date DATE NOT NULL,
    recommended_by INT,
    FOREIGN KEY (recommended_by) REFERENCES Customers(customer_id)
);

-- Создание таблицы Товаров
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL
);

-- Создание таблицы Заказов
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT,
    order_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Создание таблицы Состава Заказа
CREATE TABLE Order_Items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL,
    price_per_unit DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Наполнение таблиц данными
INSERT INTO Customers (customer_id, full_name, email, registration_date, recommended_by) VALUES
(1, 'Иван Иванов', 'ivan.ivanov@example.com', '2023-01-15', NULL),
(2, 'Мария Петрова', 'maria.petrova@example.com', '2023-02-20', 1),
(3, 'Алексей Смирнов', 'alex.smirnov@example.com', '2023-03-10', 1),
(4, 'Елена Васильева', 'elena.v@example.com', '2023-04-01', 2),
(5, 'Андрей Николаев', 'andrey.n@example.com', '2023-05-01', NULL);

INSERT INTO Products (product_name, category, price) VALUES
('Смартфон', 'Электроника', 70000.00),
('Ноутбук', 'Электроника', 120000.00),
('Кофемашина', 'Бытовая техника', 25000.00),
('Книга "Основы SQL"', 'Книги', 1500.00),
('Фен', 'Бытовая техника', 4500.00),
('Пылесос', 'Бытовая техника', 15000.00);

INSERT INTO Orders (customer_id, order_date, status) VALUES
(1, '2024-05-10', 'Доставлен'),
(2, '2024-05-12', 'В обработке'),
(1, '2024-05-15', 'Отправлен'),
(3, '2024-05-16', 'Доставлен');

INSERT INTO Order_Items (order_id, product_id, quantity, price_per_unit) VALUES
(1, 1, 1, 70000.00),  -- Иван купил Смартфон
(1, 4, 2, 1400.00),   -- и 2 книги
(2, 2, 1, 120000.00), -- Мария купила Ноутбук
(3, 3, 1, 25000.00),  -- Иван купил Кофемашину
(4, 1, 1, 70000.00),  -- Алексей купил Смартфон
(4, 5, 1, 4500.00);   -- и Фен

-- 1 задание
SELECT Customers.full_name, Orders.order_date
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 2 задание
SELECT Customers.full_name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_id IS NULL;

-- 3 задание
SELECT Products.product_name,
Order_Items.quantity,
Order_Items.price_per_unit
FROM Order_Items
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Order_Items.order_id = 1;

-- 4 задание
SELECT full_name
FROM Customers
WHERE customer_id IN (
SELECT Orders.customer_id
FROM Orders
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Products.product_name = 'Смартфон'
);

-- 5 задание
SELECT product_name, price
FROM Products
WHERE price > (
SELECT AVG(price)
FROM Products
);

-- 6 задание
SELECT Orders.order_id, Orders.order_date
FROM Orders
WHERE EXISTS (
SELECT 1
FROM Order_Items
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Order_Items.order_id = Orders.order_id
AND Products.price > 100000
);

-- 7 задание
SELECT Customers.full_name
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id
LEFT JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
LEFT JOIN Products
ON Order_Items.product_id = Products.product_id
AND Products.product_name = 'Ноутбук'
WHERE Products.product_id IS NULL;

-- Второй способ 
SELECT full_name
FROM Customers
WHERE customer_id NOT IN (
SELECT Orders.customer_id
FROM Orders
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Products.product_name = 'Ноутбук'
);

-- 8 задание
SELECT Products.product_name
FROM Order_Items
RIGHT JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Order_Items.order_item_id IS NULL;

-- 9 задание
SELECT Customers.full_name,
Products.product_name,
Order_Items.quantity
FROM Customers
FULL OUTER JOIN Orders
ON Customers.customer_id = Orders.customer_id
FULL OUTER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
FULL OUTER JOIN Products
ON Order_Items.product_id = Products.product_id;

-- 10 задание
SELECT DISTINCT Customers.full_name
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id
INNER JOIN Order_Items
ON Orders.order_id = Order_Items.order_id
INNER JOIN Products
ON Order_Items.product_id = Products.product_id
WHERE Products.price = (
SELECT MAX(price)
FROM Products
);

-- Второй способ
SELECT full_name
FROM Customers
WHERE customer_id IN (
SELECT customer_id
FROM Orders
WHERE order_id IN (
SELECT order_id
FROM Order_Items
WHERE product_id IN (
SELECT product_id
FROM Products
WHERE price = (
SELECT MAX(price)
FROM Products
)
)
)
);

-- 11 задание
SELECT Customers.full_name,
       Products.category
FROM Customers
CROSS JOIN (
    SELECT DISTINCT category
    FROM Products
) AS Products;

-- 12 задание
SELECT NewCustomer.full_name AS new_customer,
       Recommender.full_name AS recommended_by
FROM Customers AS NewCustomer
INNER JOIN Customers AS Recommender
    ON NewCustomer.recommended_by = Recommender.customer_id;

-- 9 ПРАКТИКА
SELECT category, COUNT(*) AS product_count
FROM Products
GROUP BY category;

SELECT SUM(quantity * price_per_unit) AS total_revenue
FROM Order_Items;

SELECT Customers.full_name,
       COUNT(Orders.order_id) AS order_count
FROM Customers
LEFT JOIN Orders
    ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.full_name;

SELECT AVG(order_total) AS average_check
FROM (
    SELECT order_id,
           SUM(quantity * price_per_unit) AS order_total
    FROM Order_Items
    GROUP BY order_id
) AS OrderTotals;

SELECT status, COUNT(*) AS order_count
FROM Orders
GROUP BY status;

SELECT category, COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 1;

SELECT Customers.full_name
FROM Customers
INNER JOIN Orders
    ON Customers.customer_id = Orders.customer_id
GROUP BY Customers.customer_id, Customers.full_name
HAVING COUNT(Orders.order_id) > 1;

WITH ProductSales AS (
    SELECT Products.product_id,
           Products.product_name,
           SUM(Order_Items.quantity) AS total_sold
    FROM Products
    INNER JOIN Order_Items
        ON Products.product_id = Order_Items.product_id
    GROUP BY Products.product_id, Products.product_name
)
SELECT product_name, total_sold
FROM ProductSales
WHERE total_sold = (
    SELECT MAX(total_sold)
    FROM ProductSales
);









