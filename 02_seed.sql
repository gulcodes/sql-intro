-- Nümunə verilənlər

INSERT INTO customers VALUES (seq_customer.NEXTVAL, 'Orxan',   'Əliyev',    DATE '1990-04-12', '0501112233', 'orxan@mail.az', 720);
INSERT INTO customers VALUES (seq_customer.NEXTVAL, 'Səbinə',  'Məmmədova', DATE '1988-08-25', '0502223344', 's.m@mail.az',   680);
INSERT INTO customers VALUES (seq_customer.NEXTVAL, 'Elşən',   'Quliyev',   DATE '1995-01-30', '0553334455', 'elsen@mail.az', 560);
INSERT INTO customers VALUES (seq_customer.NEXTVAL, 'Ülviyyə', 'Kərimli',   DATE '1992-11-02', '0704445566', 'ulvi@mail.az',  810);
INSERT INTO customers VALUES (seq_customer.NEXTVAL, 'Fərid',   'Əsgərov',   DATE '1985-07-19', '0555556677', 'ferid@mail.az', 640);
INSERT INTO customers VALUES (seq_customer.NEXTVAL, 'Aynur',   'Həsənova',  DATE '1998-03-08', '0706667788', 'aynur@mail.az', 750);

INSERT INTO accounts VALUES (seq_account.NEXTVAL, 1, 'CURRENT', 1250.75, SYSDATE);
INSERT INTO accounts VALUES (seq_account.NEXTVAL, 2, 'SALARY',  2100.00, SYSDATE);
INSERT INTO accounts VALUES (seq_account.NEXTVAL, 3, 'CURRENT',  150.20, SYSDATE);
INSERT INTO accounts VALUES (seq_account.NEXTVAL, 4, 'SAVINGS', 8750.00, SYSDATE);
INSERT INTO accounts VALUES (seq_account.NEXTVAL, 5, 'CURRENT',  320.40, SYSDATE);
INSERT INTO accounts VALUES (seq_account.NEXTVAL, 6, 'SAVINGS', 1200.00, SYSDATE);

INSERT INTO loans VALUES (seq_loan.NEXTVAL, 1,  5000, 18.5, 24, DATE '2024-01-15', 'ACTIVE');
INSERT INTO loans VALUES (seq_loan.NEXTVAL, 2, 12000, 17.0, 36, DATE '2024-03-10', 'ACTIVE');
INSERT INTO loans VALUES (seq_loan.NEXTVAL, 3,  3000, 22.0, 12, DATE '2024-05-20', 'OVERDUE');
INSERT INTO loans VALUES (seq_loan.NEXTVAL, 4, 80000,  9.5, 60, DATE '2023-11-01', 'ACTIVE');
INSERT INTO loans VALUES (seq_loan.NEXTVAL, 6,  7500, 19.0, 18, DATE '2024-09-18', 'ACTIVE');

INSERT INTO loan_payments VALUES (seq_payment.NEXTVAL, 1, DATE '2024-02-15', 250);
INSERT INTO loan_payments VALUES (seq_payment.NEXTVAL, 1, DATE '2024-03-15', 250);
INSERT INTO loan_payments VALUES (seq_payment.NEXTVAL, 2, DATE '2024-04-10', 420);
INSERT INTO loan_payments VALUES (seq_payment.NEXTVAL, 2, DATE '2024-05-10', 420);
INSERT INTO loan_payments VALUES (seq_payment.NEXTVAL, 4, DATE '2023-12-01', 850);
INSERT INTO loan_payments VALUES (seq_payment.NEXTVAL, 5, DATE '2024-10-18', 480);

COMMIT;
