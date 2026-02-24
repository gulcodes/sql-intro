-- GROUP BY və aggregate funksiyalar

SELECT COUNT(*) AS total_customers,
       AVG(credit_score) AS avg_score,
       MIN(credit_score) AS min_score,
       MAX(credit_score) AS max_score
FROM customers;

-- Statusa görə kredit sayı
SELECT status, COUNT(*) AS cnt, SUM(principal) AS total
FROM loans
GROUP BY status;

-- Müştəri üzrə cəmi kredit
SELECT customer_id, COUNT(*) AS loan_count, SUM(principal) AS total
FROM loans
GROUP BY customer_id
ORDER BY total DESC;

-- HAVING — birdən çox krediti olanlar
SELECT customer_id, COUNT(*) AS loan_count
FROM loans
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- Müştəri üzrə ödənilmiş məbləğ
SELECT l.customer_id, SUM(p.amount) AS paid
FROM loans l
JOIN loan_payments p ON p.loan_id = l.loan_id
GROUP BY l.customer_id;
