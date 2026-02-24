-- Trigger-lər

-- Yeni müştəri üçün skor default-u və 18 yaş yoxlaması
CREATE OR REPLACE TRIGGER trg_customers_bi
BEFORE INSERT ON customers
FOR EACH ROW
BEGIN
  IF :NEW.credit_score IS NULL THEN
    :NEW.credit_score := 500;
  END IF;

  IF MONTHS_BETWEEN(SYSDATE, :NEW.birth_date) / 12 < 18 THEN
    RAISE_APPLICATION_ERROR(-20001, 'Müştəri ən azı 18 yaşında olmalıdır');
  END IF;
END;
/

-- Hesab balansı mənfi olmasın
CREATE OR REPLACE TRIGGER trg_accounts_bu
BEFORE UPDATE OF balance ON accounts
FOR EACH ROW
BEGIN
  IF :NEW.balance < 0 THEN
    RAISE_APPLICATION_ERROR(-20002, 'Hesab balansı mənfi ola bilməz');
  END IF;
END;
/
