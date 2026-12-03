-- 1. ПОДГОТОВКА (Создание схемы и таблиц)
CREATE SCHEMA hw07;
SET search_path TO hw07;

CREATE TABLE departments (
    department_id integer PRIMARY KEY,
    department_name text NOT NULL
);

CREATE TABLE employees (
    employee_id integer PRIMARY KEY,
    employee_name text NOT NULL,
    department_id integer REFERENCES departments(department_id),
    mentor_id integer REFERENCES employees(employee_id)
);

INSERT INTO departments VALUES 
(1, 'Разработка'),
(2, 'Дизайн'),
(3, 'Поддержка'),
(4, 'Аналитика');

INSERT INTO employees VALUES 
(1, 'Анна', 1, NULL),
(2, 'Борис', 1, 1),
(3, 'Вера', 2, 1),
(4, 'Глеб', NULL, NULL),
(5, 'Дина', 3, 3);

-- 2. ОБЯЗАТЕЛЬНЫЕ ЗАПРОСЫ

-- Задание 1. INNER JOIN
SELECT e.employee_id, e.employee_name, d.department_id, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- Задание 2. LEFT JOIN
SELECT e.employee_id, e.employee_name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id
ORDER BY e.employee_id;

-- Задание 3. RIGHT JOIN
SELECT e.employee_id, e.employee_name, d.department_id, d.department_name
FROM employees e
RIGHT JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_id, e.employee_id;

-- Задание 4. FULL JOIN
SELECT e.employee_id, e.employee_name, d.department_id, d.department_name
FROM employees e
FULL JOIN departments d ON e.department_id = d.department_id
ORDER BY d.department_id, e.employee_id;

-- Задание 5. LEFT JOIN и IS NULL
SELECT d.department_id, d.department_name
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
WHERE e.employee_id IS NULL;

-- Задание 6. CROSS JOIN
SELECT e.employee_name, d.department_name
FROM employees e
CROSS JOIN departments d
ORDER BY e.employee_name, d.department_name;

-- 3. ДОПОЛНИТЕЛЬНАЯ ЗАДАЧА (SELF JOIN)
SELECT 
    e.employee_name AS сотрудник, 
    m.employee_name AS наставник
FROM employees e
LEFT JOIN employees m ON e.mentor_id = m.employee_id
ORDER BY e.employee_id;

-- 4. ОТВЕТЫ НА ВОПРОСЫ 
-- 1. LEFT JOIN сохраняет все строки из левой таблицы (employees), а RIGHT JOIN — все строки из правой таблицы (departments).
-- 2. FULL JOIN добавляет в результат строки, для которых не нашлось соответствия ни в одной из таблиц (Глеб без отдела и Аналитика без сотрудников).
-- 3. CROSS JOIN дает 20 строк, потому что он создает декартово произведение: каждой из 5 строк сотрудников сопоставляются все 4 строки отделов (5 * 4 = 20).