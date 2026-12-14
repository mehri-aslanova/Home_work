SELECT current_database(),
       pg_backend_pid(),
       current_setting('transaction_isolation');

BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT product_id, name, quantity
FROM products
WHERE product_id = 2;

ROLLBACK;

BEGIN ISOLATION LEVEL READ COMMITTED;
SELECT product_id, name, quantity
FROM products
WHERE product_id = 2;

SELECT*FROM products;

COMMIT;



