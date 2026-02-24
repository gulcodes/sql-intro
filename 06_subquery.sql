-- Subquery-lər

-- Orta məbləğdən yuxarı kreditlər
SELECT *
FROM loans
WHERE principal > (SELECT AVG(principal) FROM loans);

-- Skoru 700+ olan müştərilərin kreditləri
SELECT *
FROM loans
WHERE customer_id IN (
  SELECT customer_id FROM customers WHERE credit_score >= 700
);

-- Heç bir krediti olmayan müştərilər
SELECT customer_id, first_name, last_name
FROM customers c
WHERE NOT EXISTS (
  SELECT 1 FROM loans l WHERE l.customer_id = c.customer_id
);

-- Hər müştərinin kredit sayı (korrelativ)
SELECT c.customer_id,
       c.first_name,
       (SELECT COUNT(*) FROM loans l WHERE l.customer_id = c.customer_id) AS loans
FROM customers c;

-- Müştərinin qalıq borcu
SELECT c.customer_id,
       c.first_name,
       NVL((SELECT SUM(principal) FROM loans WHERE customer_id = c.customer_id), 0)
       -
       NVL((SELECT SUM(p.amount) FROM loans l JOIN loan_payments p ON p.loan_id = l.loan_id
            WHERE l.customer_id = c.customer_id), 0) AS outstanding
FROM customers c;
