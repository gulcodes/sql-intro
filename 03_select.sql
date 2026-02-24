-- SELECT, WHERE, ORDER BY

SELECT * FROM customers;

SELECT first_name, last_name, credit_score
FROM customers
ORDER BY credit_score DESC;

SELECT first_name || ' ' || last_name AS full_name, email
FROM customers;

-- Şərt
SELECT * FROM loans WHERE status = 'ACTIVE' AND principal > 5000;

SELECT * FROM customers
WHERE credit_score BETWEEN 600 AND 800;

SELECT * FROM customers WHERE email LIKE '%@mail.az';

-- CASE
SELECT first_name, credit_score,
       CASE
         WHEN credit_score >= 700 THEN 'yaxşı'
         WHEN credit_score >= 550 THEN 'orta'
         ELSE 'aşağı'
       END AS score_class
FROM customers;

-- Yaş
SELECT first_name,
       TRUNC(MONTHS_BETWEEN(SYSDATE, birth_date) / 12) AS age
FROM customers;
