-- Package: kredit əməliyyatları üçün sadə API

CREATE OR REPLACE PACKAGE pkg_loans AS
  FUNCTION issue_loan (
    p_customer_id IN NUMBER,
    p_principal   IN NUMBER,
    p_rate        IN NUMBER,
    p_months      IN NUMBER
  ) RETURN NUMBER;

  PROCEDURE close_loan (p_loan_id IN NUMBER);
END pkg_loans;
/

CREATE OR REPLACE PACKAGE BODY pkg_loans AS

  FUNCTION issue_loan (
    p_customer_id IN NUMBER,
    p_principal   IN NUMBER,
    p_rate        IN NUMBER,
    p_months      IN NUMBER
  ) RETURN NUMBER
  IS
    v_loan_id NUMBER;
    v_score   NUMBER;
  BEGIN
    SELECT credit_score INTO v_score
    FROM customers WHERE customer_id = p_customer_id;

    IF v_score < 500 THEN
      RAISE_APPLICATION_ERROR(-20010, 'Skor aşağıdır, kredit verilə bilməz');
    END IF;

    INSERT INTO loans (loan_id, customer_id, principal, interest_rate, term_months)
    VALUES (seq_loan.NEXTVAL, p_customer_id, p_principal, p_rate, p_months)
    RETURNING loan_id INTO v_loan_id;

    RETURN v_loan_id;
  END;

  PROCEDURE close_loan (p_loan_id IN NUMBER) AS
  BEGIN
    UPDATE loans SET status = 'CLOSED' WHERE loan_id = p_loan_id;
  END;

END pkg_loans;
/
