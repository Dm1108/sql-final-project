EXPLAIN ANALYZE
SELECT o.order_id, c.name, p.name, o.amount
FROM sql_final_project.orders o
         JOIN sql_final_project.customers c ON o.customer_id = c.customer_id
         JOIN sql_final_project.products p ON o.product_id = p.product_id
WHERE o.created_at BETWEEN '2025-01-01' AND '2025-01-31';

EXPLAIN ANALYZE
SELECT *
FROM sql_final_project.orders
WHERE created_at >= '2025-01-01'
  AND created_at < '2025-02-01';

CREATE INDEX idx_orders_created_at_new ON sql_final_project.orders (created_at);
CREATE INDEX idx_orders_customer_id_new ON sql_final_project.orders (customer_id);


BEGIN;
SELECT *
FROM sql_final_project.orders
WHERE order_id = 12345 FOR UPDATE;

CREATE TABLE sql_final_project.orders_audit
(
    audit_id   SERIAL PRIMARY KEY,
    order_id   INT,
    old_amount NUMERIC(10, 2),
    new_amount NUMERIC(10, 2),
    changed_at TIMESTAMP DEFAULT now()
);

CREATE OR REPLACE FUNCTION log_order_change()
    RETURNS TRIGGER AS
$$
BEGIN
    INSERT INTO sql_final_project.orders_audit (order_id, old_amount, new_amount)
    VALUES (OLD.order_id, OLD.amount, NEW.amount);
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER orders_audit_trg
    AFTER UPDATE
    ON sql_final_project.orders
    FOR EACH ROW
EXECUTE PROCEDURE log_order_change();

SELECT *
FROM sql_final_project.orders
WHERE order_id = 40061652;

UPDATE sql_final_project.orders
SET amount=500
WHERE order_id = 40061652;

SELECT *
FROM sql_final_project.orders_audit;