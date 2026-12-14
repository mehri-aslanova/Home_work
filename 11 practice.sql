-- 1 задание 

-- Функциональные зависимости:
-- book_id -> title, author_name, publisher_id
-- publisher_id -> publisher_name, publisher_city
-- Транзитивная зависимость:
-- book_id -> publisher_id -> publisher_name, publisher_city
-- Нарушение 3НФ: название и город издательства зависят от publisher_id,
-- а не непосредственно от первичного ключа книги.

CREATE TABLE Publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(255),
    publisher_city VARCHAR(100)
);

CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(255),
    author_name VARCHAR(255),
    publisher_id INT,
    FOREIGN KEY (publisher_id) REFERENCES Publishers(publisher_id)
);

-- 2 задание 

-- Функциональные зависимости:
-- (race_id, driver_id) -> car_model, finish_time
-- car_model -> car_manufacturer
-- Транзитивная зависимость:
-- (race_id, driver_id) -> car_model -> car_manufacturer
-- Нарушение 3НФ: производитель зависит от модели автомобиля,
-- а не непосредственно от первичного ключа результата гонки.

CREATE TABLE CarModels (
    car_model VARCHAR(100) PRIMARY KEY,
    car_manufacturer VARCHAR(100)
);

CREATE TABLE RaceResults (
    race_id INT,
    driver_id INT,
    car_model VARCHAR(100),
    finish_time TIME,
    PRIMARY KEY (race_id, driver_id),
    FOREIGN KEY (car_model) REFERENCES CarModels(car_model)
);

-- 3 задание

-- Задание 3. Приведение к НФБК

-- Функциональные зависимости:
-- (booking_time, room_name) -> event_name, event_type
-- (booking_time, event_name) -> room_name, event_type
-- event_name -> event_type
-- event_type -> room_name
-- Нарушение НФБК: event_type определяет room_name,
-- но не является суперключом исходной таблицы.

CREATE TABLE EventTypes (
    event_type VARCHAR(50) PRIMARY KEY,
    room_name VARCHAR(100) NOT NULL,
    UNIQUE (event_type, room_name)
);

CREATE TABLE RoomBookings (
    booking_time TIMESTAMP,
    event_name VARCHAR(255),
    event_type VARCHAR(50) NOT NULL,
    room_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (booking_time, event_name),
    UNIQUE (booking_time, room_name),
    FOREIGN KEY (event_type, room_name)
        REFERENCES EventTypes(event_type, room_name)
);
