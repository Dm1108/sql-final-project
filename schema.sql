CREATE SCHEMA IF NOT EXISTS sql_final_project;

CREATE TABLE sql_final_project.customers
(
    customer_id SERIAL PRIMARY KEY,
    name        TEXT,
    email       TEXT
);

CREATE TABLE sql_final_project.products
(
    product_id SERIAL PRIMARY KEY,
    name       TEXT,
    price      NUMERIC(10, 2) CHECK (price >= 0)
);


CREATE TABLE sql_final_project.orders
(
    order_id    SERIAL PRIMARY KEY,
    customer_id INT,
    product_id  INT,
    created_at  TIMESTAMP,
    amount      NUMERIC(10, 2) CHECK (amount >= 0),
    status      TEXT
);


ALTER TABLE sql_final_project.orders
    RENAME TO orders_old;

CREATE TABLE sql_final_project.orders
(
    order_id    BIGINT         NOT NULL,
    customer_id INT            NOT NULL,
    product_id  INT            NOT NULL,
    created_at  TIMESTAMP      NOT NULL,
    amount      NUMERIC(10, 2) NOT NULL,
    status      TEXT           NOT NULL,
    PRIMARY KEY (order_id, created_at)
) PARTITION BY RANGE (created_at);


CREATE TABLE orders_2024_12
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2024-12-01') TO ('2025-01-01');

CREATE TABLE orders_2025_01
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-01-01') TO ('2025-02-01');

CREATE TABLE orders_2025_02
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-02-01') TO ('2025-03-01');

CREATE TABLE orders_2025_03
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-03-01') TO ('2025-04-01');

CREATE TABLE orders_2025_04
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-04-01') TO ('2025-05-01');

CREATE TABLE orders_2025_05
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-05-01') TO ('2025-06-01');

CREATE TABLE orders_2025_06
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-06-01') TO ('2025-07-01');

CREATE TABLE orders_2025_07
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-07-01') TO ('2025-08-01');

CREATE TABLE orders_2025_08
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-08-01') TO ('2025-09-01');

CREATE TABLE orders_2025_09
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-09-01') TO ('2025-10-01');

CREATE TABLE orders_2025_10
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-10-01') TO ('2025-11-01');

CREATE TABLE orders_2025_11
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-11-01') TO ('2025-12-01');

CREATE TABLE orders_2025_12
    PARTITION OF sql_final_project.orders
        FOR VALUES FROM ('2025-12-01') TO ('2026-01-01');

INSERT INTO sql_final_project.orders
SELECT *
FROM sql_final_project.orders_old;

SELECT (SELECT COUNT(*) FROM sql_final_project.orders_old) as old_count,
       (SELECT COUNT(*) FROM sql_final_project.orders)     as new_count;