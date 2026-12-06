--zad 8
DECLARE
    CURSOR c_pracownicy IS
        SELECT salary, last_name
        FROM employees
        WHERE department_id = 50;
BEGIN
    FOR v_rec IN c_pracownicy LOOP
        IF v_rec.salary > 3100 THEN
            DBMS_OUTPUT.PUT_LINE(v_rec.last_name || ' - nie dawać podwyżki');
        ELSE
            DBMS_OUTPUT.PUT_LINE(v_rec.last_name || ' - dać podwyżkę');
        END IF;
    END LOOP;
END;
