--zad 7
CREATE OR REPLACE PROCEDURE aktualizuj_pensje_dzialu(
    p_department_id IN employees.department_id%TYPE,
    p_procent       IN NUMBER
) IS
    ex_brak_departamentu EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_brak_departamentu, -2291);
    v_dept_exists NUMBER;
    v_nowa_pensja employees.salary%TYPE;

    CURSOR c_prac IS
        SELECT e.employee_id, e.last_name, e.salary, j.min_salary, j.max_salary
        FROM employees e
        JOIN jobs j ON e.job_id = j.job_id
        WHERE e.department_id = p_department_id;
BEGIN
    SELECT COUNT(*)
    INTO v_dept_exists
    FROM departments
    WHERE department_id = p_department_id;

    IF v_dept_exists = 0 THEN
        RAISE ex_brak_departamentu;
    END IF;

    FOR v_rec IN c_prac LOOP
        v_nowa_pensja := ROUND(v_rec.salary * (1 + p_procent / 100), 2);

        IF v_nowa_pensja BETWEEN v_rec.min_salary AND v_rec.max_salary THEN
            UPDATE employees
            SET salary = v_nowa_pensja
            WHERE employee_id = v_rec.employee_id;

            DBMS_OUTPUT.PUT_LINE('Zaktualizowano: ' || v_rec.last_name || ' -> ' || v_nowa_pensja);
        ELSE
            DBMS_OUTPUT.PUT_LINE('Pominieto ' || v_rec.last_name || ': nowa pensja ' || v_nowa_pensja ||
                                 ' poza widelkami (' || v_rec.min_salary || ' - ' || v_rec.max_salary || ')');
        END IF;
    END LOOP;
EXCEPTION
    WHEN ex_brak_departamentu THEN
        DBMS_OUTPUT.PUT_LINE('Blad ORA-02291: Departament o ID ' || p_department_id || ' nie istnieje.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): ' || SQLERRM);
END aktualizuj_pensje_dzialu;

BEGIN
    aktualizuj_pensje_dzialu(60, 10);
    ROLLBACK;

    aktualizuj_pensje_dzialu(9999, 10);
END;
