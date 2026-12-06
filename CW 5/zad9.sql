--zad 9
DECLARE
    CURSOR c_pracownicy(
        p_min_sal       employees.salary%TYPE,
        p_max_sal       employees.salary%TYPE,
        p_czesc_imienia VARCHAR2
    ) IS
        SELECT salary, first_name, last_name
        FROM employees
        WHERE salary BETWEEN p_min_sal AND p_max_sal
          AND LOWER(first_name) LIKE '%' || LOWER(p_czesc_imienia) || '%';
BEGIN
    DBMS_OUTPUT.PUT_LINE('Widelki 1000-5000, litera a/A:');
    FOR v_rec IN c_pracownicy(1000, 5000, 'a') LOOP
        DBMS_OUTPUT.PUT_LINE(v_rec.first_name || ' ' || v_rec.last_name || ' - ' || v_rec.salary);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Widelki 5000-20000, litera u/U:');
    FOR v_rec IN c_pracownicy(5000, 20000, 'u') LOOP
        DBMS_OUTPUT.PUT_LINE(v_rec.first_name || ' ' || v_rec.last_name || ' - ' || v_rec.salary);
    END LOOP;
END;
