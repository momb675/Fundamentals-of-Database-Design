CREATE SCHEMA hw06;

SET search_path TO hw06;

CREATE TABLE raw_deliveries (
    delivery_id integer PRIMARY KEY,
    supplier text NOT NULL,
    items text NOT NULL
);

INSERT INTO raw_deliveries VALUES 
(5001, 'Север', '201|Тетрадь|10|45.50;202|Ручка|20|30.00'),
(5002, 'Вектор', '201|Тетрадь|5|44.00;203|Папка|8|120.00'),
(5003, 'Север', '202|Ручка|12|29.50');

CREATE TABLE delivery_lines_1nf (
    delivery_id integer NOT NULL,
    supplier text NOT NULL,
    product_id integer NOT NULL,
    product_title text NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(10, 2) NOT NULL,
    PRIMARY KEY (delivery_id, product_id)
);

-- ОТВЕТЫ НА ВОПРОСЫ (пункт 5 задания)
-- 1) Что описывает одна целевая строка? 
-- Одна строка описывает один конкретный товар в рамках одного конкретного поступления.

-- 2) Почему ключ состоит из двух полей? 
-- Ключ состоит из delivery_id и product_id, так как один товар может быть в разных поступлениях, а в одном поступлении может быть много товаров. Уникальна только их пара.

-- 3) Какое действие в скрипте разворачивает список позиций? 
-- Список разворачивает конструкция CROSS JOIN LATERAL string_to_table(r.items, ';') с псевдонимом p(item).