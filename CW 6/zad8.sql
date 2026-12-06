--zad 8
CREATE OR REPLACE PROCEDURE przenies_pracownika(
    p_employee_id       IN employees.employee_id%TYPE,
    p_new_department_id IN departments.department_id%TYPE
) IS
    ex_brak_departamentu EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_brak_departamentu, -20004);
    ex_brak_pracownika EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_brak_pracownika, -20005);
    v_dept_exists NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_dept_exists
    FROM departments
    WHERE department_id = p_new_department_id;

    IF v_dept_exists = 0 THEN
        RAISE ex_brak_departamentu;
    END IF;

    UPDATE employees
    SET department_id = p_new_department_id
    WHERE employee_id = p_employee_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE ex_brak_pracownika;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Przeniesiono pracownika ' || p_employee_id || ' do departamentu ' || p_new_department_id);
EXCEPTION
    WHEN ex_brak_departamentu THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): Docelowy departament ' || p_new_department_id || ' nie istnieje.');
    WHEN ex_brak_pracownika THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): Pracownik o ID ' || p_employee_id || ' nie istnieje.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Inny blad (' || SQLCODE || '): ' || SQLERRM);
END przenies_pracownika;

BEGIN
    przenies_pracownika(103, 50);
    ROLLBACK;

    przenies_pracownika(103, 9999);
    przenies_pracownika(99999, 50);
END;
