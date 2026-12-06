--zad 6
CREATE OR REPLACE PROCEDURE srednia_podwladnych(
    p_manager_id IN  employees.manager_id%TYPE,
    p_srednia    OUT NUMBER
) IS
BEGIN
    SELECT ROUND(AVG(salary), 2)
    INTO p_srednia
    FROM employees
    WHERE manager_id = p_manager_id;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): ' || SQLERRM);
END srednia_podwladnych;

DECLARE
    v_srednia NUMBER;
BEGIN
    srednia_podwladnych(100, v_srednia);
    IF v_srednia IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Srednia zarobkow podwladnych managera 100: ' || v_srednia);
    ELSE
        DBMS_OUTPUT.PUT_LINE('Brak podwladnych dla podanego managera.');
    END IF;
END;
