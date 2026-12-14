SELECT current_database();
DROP TABLE IF EXISTS order_history;
DROP TABLE IF EXISTS products;

BEGIN;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL CHECK (quantity >= 0) -- Количество на складе
);

CREATE TABLE order_history (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products (product_id),
    quantity_changed INT NOT NULL,
    notes VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (product_id, name, quantity) VALUES
(1, 'Ноутбук', 20),
(2, 'Смартфон', 50);
COMMIT;
SELECT*FROM products;

-- Задание 1
BEGIN;

UPDATE products
SET quantity = quantity - 5
WHERE name = 'Ноутбук';

INSERT INTO order_history (product_id, quantity_changed, notes)
VALUES (1, -5, 'Продажа 5 ноутбуков');

COMMIT;

SELECT * FROM products;
SELECT * FROM order_history;

-- Задание 2
BEGIN;

INSERT INTO order_history (product_id, quantity_changed)
VALUES (2, -100);

UPDATE products
SET quantity = quantity - 100
WHERE product_id = 2;

ROLLBACK;

SELECT * FROM products;
SELECT * FROM order_history;

-- Задание 3
BEGIN;

UPDATE products
SET quantity = quantity - 2
WHERE name = 'Ноутбук';

ROLLBACK;

SELECT * FROM products;

SELECT current_database(),
       pg_backend_pid(),
       current_setting('transaction_isolation');

BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE products
SET quantity = quantity - 10
WHERE product_id = 2;

ROLLBACK;

COMMIT;
