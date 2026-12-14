SELECT
    pg_backend_pid(),
    current_database();

BEGIN ISOLATION LEVEL READ COMMITTED;

SELECT balance
FROM accounts
WHERE id = 1;

UPDATE accounts
SET balance = balance - 200
WHERE id = 1;

COMMIT;

SELECT * FROM accounts;

BEGIN ISOLATION LEVEL READ COMMITTED;
UPDATE accounts
SET balance = balance - 300
WHERE id = 2;

UPDATE accounts
SET balance = balance + 300
WHERE id = 1;

ROLLBACK;

SELECT * FROM accounts
ORDER BY id;