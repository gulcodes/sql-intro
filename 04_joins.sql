-- JOIN-lər

-- Müştəri və hesabları
SELECT c.first_name, c.last_name, a.account_type, a.balance
FROM customers c
JOIN accounts  a ON a.customer_id = c.customer_id;

-- Müştəri və kreditləri
SELECT c.first_name, c.last_name, l.loan_id, l.principal, l.status
FROM customers c
JOIN loans l ON l.customer_id = c.customer_id
ORDER BY l.issued_at DESC;

-- Hesabı olmayan müştərilər (LEFT JOIN + IS NULL)
SELECT c.customer_id, c.first_name, c.last_name
FROM customers c
LEFT JOIN accounts a ON a.customer_id = c.customer_id
WHERE a.account_id IS NULL;

-- Üç cədvəl: müştəri + kredit + ödənişlər
SELECT c.first_name, l.loan_id, p.paid_at, p.amount
FROM customers c
JOIN loans l         ON l.customer_id = c.customer_id
JOIN loan_payments p ON p.loan_id    = l.loan_id
ORDER BY c.customer_id, p.paid_at;
