--uzywamy gdy dodajemu usera, czyli pierwszy przycisk
CREATE OR REPLACE TRIGGER trg_before_insert_user
BEFORE INSERT ON Users
FOR EACH ROW
DECLARE
v_max_id NUMBER;
BEGIN
SELECT NVL(MAX(user_id), 0) INTO v_max_id FROM Users;
:NEW.user_id := v_max_id + 1;
END;
/


CREATE OR REPLACE TRIGGER email_must_contain_at_somewhere
BEFORE INSERT ON Users FOR EACH ROW
DECLARE
v_where_at NUMBER;
BEGIN
  v_where_at := INSTR(:new.email , '@');
  IF v_where_at = 0 THEN
    DBMS_OUTPUT.PUT_LINE('E-mail must contain @!');
    raise_application_error(-20001, 'Wrong email');
END IF;
END;
/

