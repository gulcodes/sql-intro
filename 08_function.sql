-- Funksiyalar

-- Müştərinin qalıq borcu
CREATE OR REPLACE FUNCTION outstanding_debt (
  p_customer_id IN NUMBER
) RETURN NUMBER
IS
  v_principal NUMBER := 0;
  v_paid      NUMBER := 0;
BEGIN
  SELECT NVL(SUM(principal), 0) INTO v_principal
  FROM loans
  WHERE customer_id = p_customer_id
    AND status IN ('ACTIVE', 'OVERDUE');

  SELECT NVL(SUM(p.amount), 0) INTO v_paid
  FROM loans l
  JOIN loan_payments p ON p.loan_id = l.loan_id
  WHERE l.customer_id = p_customer_id;

  RETURN GREATEST(v_principal - v_paid, 0);
END;
/

-- Aylıq annuitet ödənişi
CREATE OR REPLACE FUNCTION monthly_payment (
  p_principal IN NUMBER,
  p_rate      IN NUMBER,   -- illik %
  p_months    IN NUMBER
) RETURN NUMBER
IS
  r NUMBER := p_rate / 100 / 12;
BEGIN
  IF r = 0 THEN
    RETURN ROUND(p_principal / p_months, 2);
  END IF;
  RETURN ROUND(
    p_principal * r * POWER(1+r, p_months) / (POWER(1+r, p_months) - 1),
    2
  );
END;
/

-- İstifadə
SELECT customer_id, first_name, outstanding_debt(customer_id) AS debt
FROM customers;

SELECT loan_id, principal, interest_rate, term_months,
       monthly_payment(principal, interest_rate, term_months) AS monthly
FROM loans;
