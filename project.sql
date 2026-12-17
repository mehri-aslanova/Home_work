DROP TABLE IF EXISTS
    rental_items,
    rentals,
    games,
    customers,
    categories
CASCADE;

DROP TYPE IF EXISTS rental_status CASCADE;

CREATE TYPE rental_status AS ENUM (
    'Активна',
    'Возвращена',
    'Просрочена'
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

CREATE TABLE games (
    game_id INT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    daily_price NUMERIC(8,2) NOT NULL,
    total_copies INT NOT NULL
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE rentals (
    rental_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    rental_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE,
    status rental_status NOT NULL
);

CREATE TABLE rental_items (
    rental_item_id INT PRIMARY KEY,
    rental_id INT REFERENCES rentals(rental_id),
    game_id INT REFERENCES games(game_id),
    quantity INT NOT NULL
);

INSERT INTO categories VALUES
(1, 'Стратегии'),
(2, 'Карточные'),
(3, 'Логические'),
(4, 'Семейные');

INSERT INTO games VALUES
(1, 'Монополия', 4, 150.00, 5),
(2, 'Уно', 2, 70.00, 10),
(3, 'Шахматы', 3, 100.00, 4),
(4, 'Каркассон', 1, 120.00, 3),
(5, 'Дженга', 4, 80.00, 6);

INSERT INTO customers VALUES
(1, 'Иван Иванов', '89001234567', 'ivan@mail.com'),
(2, 'Мария Петрова', '89007654321', 'maria@mail.com'),
(3, 'Алексей Смирнов', '89005554433', 'alex@mail.com');

INSERT INTO rentals VALUES
(1, 1, '2026-12-01', '2026-12-05', '2026-12-04', 'Возвращена'),
(2, 2, '2026-12-15', '2026-12-22', NULL, 'Активна'),
(3, 3, '2026-12-01', '2026-12-07', NULL, 'Просрочена');

INSERT INTO rental_items VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 2, 3, 1),
(4, 3, 4, 1);

SELECT * FROM categories;
SELECT * FROM games;
SELECT * FROM customers;
SELECT * FROM rentals;
SELECT * FROM rental_items;

-- Cколько заработали за текущий месяц?
SELECT SUM(g.daily_price * ri.quantity *
    (COALESCE(r.return_date, CURRENT_DATE) - r.rental_date))
    AS total_income
FROM rentals r
JOIN rental_items ri ON r.rental_id = ri.rental_id
JOIN games g ON ri.game_id = g.game_id
WHERE EXTRACT(MONTH FROM r.rental_date) = EXTRACT(MONTH FROM CURRENT_DATE)
AND EXTRACT(YEAR FROM r.rental_date) = EXTRACT(YEAR FROM CURRENT_DATE);

-- Сколько игр сейчас на руках у клиентов?
SELECT SUM(ri.quantity) AS games_on_hand
FROM rental_items ri
JOIN rentals r ON ri.rental_id = r.rental_id
WHERE r.status = 'Активна'
OR r.status = 'Просрочена';

-- Найти клиента, который чаще всех арендовал игры
SELECT c.full_name, COUNT(r.rental_id) AS rental_count
FROM customers c
JOIN rentals r ON c.customer_id = r.customer_id
GROUP BY c.full_name
ORDER BY rental_count DESC
LIMIT 1;

-- Найти самую непопулярную категорию игр
SELECT c.category_name, COUNT(ri.rental_item_id) AS rental_count
FROM categories c
LEFT JOIN games g ON c.category_id = g.category_id
LEFT JOIN rental_items ri ON g.game_id = ri.game_id
GROUP BY c.category_name
ORDER BY rental_count ASC
LIMIT 1;

-- Найти средний срок аренды в днях
SELECT AVG(return_date - rental_date) AS average_days
FROM rentals
WHERE return_date IS NOT NULL;





