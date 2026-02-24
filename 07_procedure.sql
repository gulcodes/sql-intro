-- Prosedurlar

-- Yeni müştəri əlavə edir
CREATE OR REPLACE PROCEDURE add_customer (
  p_first   IN VARCHAR2,
  p_last    IN VARCHAR2,
  p_birth   IN DATE,
  p_phone   IN VARCHAR2,
  p_email   IN VARCHAR2,
  p_score   IN NUMBER DEFAULT 500
) AS
BEGIN
  INSERT INTO customers (customer_id, first_name, last_name,
                         birth_date, phone, email, credit_score)
  VALUES (seq_customer.NEXTVAL, p_first, p_last, p_birth, p_phone, p_email, p_score);
END;
/

-- Kreditə ödəniş qəbul edir, məbləğ tamamlanıbsa statusu bağlayır
CREATE OR REPLACE PROCEDURE register_payment (
  p_loan_id IN NUMBER,
  p_amount  IN NUMBER
) AS
  v_principal NUMBER;
  v_paid      NUMBER;
BEGIN
  INSERT INTO loan_payments (payment_id, loan_id, amount)
  VALUES (seq_payment.NEXTVAL, p_loan_id, p_amount);

  SELECT principal INTO v_principal FROM loans WHERE loan_id = p_loan_id;
  SELECT NVL(SUM(amount), 0) INTO v_paid
  FROM loan_payments WHERE loan_id = p_loan_id;

  IF v_paid >= v_principal THEN
    UPDATE loans SET status = 'CLOSED' WHERE loan_id = p_loan_id;
  END IF;

  COMMIT;
END;
/

-- Nümunə çağırışlar:
-- BEGIN add_customer('Test','User', DATE '2000-01-01', '0501234567','t@example.com'); END;
-- BEGIN register_payment(1, 500); END;
