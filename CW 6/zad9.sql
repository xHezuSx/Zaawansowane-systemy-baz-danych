--zad 9
CREATE OR REPLACE PROCEDURE usun_departament(
    p_department_id IN departments.department_id%TYPE
) IS
    v_liczba_pracownikow NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_liczba_pracownikow
    FROM employees
    WHERE department_id = p_department_id;

    IF v_liczba_pracownikow > 0 THEN
        RAISE_APPLICATION_ERROR(-20006, 'Nie mozna usunac departamentu - przypisani pracownicy: ' || v_liczba_pracownikow);
    END IF;

    DELETE FROM departments
    WHERE department_id = p_department_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20007, 'Departament o podanym ID nie istnieje.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('Usunieto pusty departament o ID: ' || p_department_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): ' || SQLERRM);
END usun_departament;

BEGIN
    usun_departament(60);

    INSERT INTO departments (department_id, department_name) VALUES (990, 'TEMP_DEPT');
    usun_departament(990);
    ROLLBACK;
END;
