-- Генерируем 100 000 клиентов
INSERT INTO sql_final_project.customers (name, email)
SELECT 'Customer_' || id,
       'customer_' || id || '@example.com'
FROM generate_series(1, 100000) AS id;

-- Генерируем 10 000 товаров
INSERT INTO sql_final_project.products (name, price)
SELECT 'Product_' || id,
       (RANDOM() * 1000 + 1)::NUMERIC(10, 2)
FROM generate_series(1, 10000) AS id;

-- Генерация 40 млн строк одной командой
INSERT INTO sql_final_project.orders (customer_id, product_id, created_at, amount, status)
SELECT (1 + (RANDOM() * 99999))::INT,
       (1 + (RANDOM() * 9999))::INT,
       NOW() - (RANDOM() * INTERVAL '365 days'),
       (RANDOM() * 1000 + 1)::NUMERIC(10, 2),
       CASE WHEN RANDOM() > 0.1 THEN 'completed' ELSE 'cancelled' END
FROM generate_series(1, 40000000) s(i);


