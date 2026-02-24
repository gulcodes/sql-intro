-- Cədvəllərin yaradılması

CREATE TABLE customers (
  customer_id   NUMBER PRIMARY KEY,
  first_name    VARCHAR2(40) NOT NULL,
  last_name     VARCHAR2(40) NOT NULL,
  birth_date    DATE,
  phone         VARCHAR2(20),
  email         VARCHAR2(80),
  credit_score  NUMBER(4) DEFAULT 500
);

CREATE TABLE accounts (
  account_id    NUMBER PRIMARY KEY,
  customer_id   NUMBER NOT NULL REFERENCES customers(customer_id),
  account_type  VARCHAR2(20) NOT NULL,
  balance       NUMBER(14,2) DEFAULT 0,
  opened_at     DATE DEFAULT SYSDATE
);

CREATE TABLE loans (
  loan_id       NUMBER PRIMARY KEY,
  customer_id   NUMBER NOT NULL REFERENCES customers(customer_id),
  principal     NUMBER(14,2) NOT NULL,
  interest_rate NUMBER(5,2)  NOT NULL,
  term_months   NUMBER(3)    NOT NULL,
  issued_at     DATE DEFAULT SYSDATE,
  status        VARCHAR2(15) DEFAULT 'ACTIVE'
);

CREATE TABLE loan_payments (
  payment_id   NUMBER PRIMARY KEY,
  loan_id      NUMBER NOT NULL REFERENCES loans(loan_id),
  paid_at      DATE DEFAULT SYSDATE,
  amount       NUMBER(14,2) NOT NULL
);

CREATE SEQUENCE seq_customer START WITH 1;
CREATE SEQUENCE seq_account  START WITH 1;
CREATE SEQUENCE seq_loan     START WITH 1;
CREATE SEQUENCE seq_payment  START WITH 1;
