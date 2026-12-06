--zad 4
CREATE OR REPLACE PROCEDURE pobierz_dane_pracownika(
    p_employee_id IN  employees.employee_id%TYPE,
    p_salary      OUT employees.salary%TYPE,
    p_last_name   OUT employees.last_name%TYPE
) IS
BEGIN
    SELECT salary, last_name
    INTO p_salary, p_last_name
    FROM employees
    WHERE employee_id = p_employee_id;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        p_salary := NULL;
        p_last_name := NULL;
        DBMS_OUTPUT.PUT_LINE('Brak pracownika o ID: ' || p_employee_id);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): ' || SQLERRM);
END pobierz_dane_pracownika;

DECLARE
    v_pensja   employees.salary%TYPE;
    v_nazwisko employees.last_name%TYPE;
BEGIN
    pobierz_dane_pracownika(100, v_pensja, v_nazwisko);
    IF v_nazwisko IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Pracownik: ' || v_nazwisko || ', zarobki: ' || v_pensja);
    END IF;

    pobierz_dane_pracownika(99999, v_pensja, v_nazwisko);
END;
