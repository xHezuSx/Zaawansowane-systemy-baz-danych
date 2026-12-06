--zad 5
CREATE SEQUENCE seq_employees START WITH 300 INCREMENT BY 1;

CREATE OR REPLACE PROCEDURE dodaj_pracownika(
    p_first_name     IN employees.first_name%TYPE DEFAULT 'Jan',
    p_last_name      IN employees.last_name%TYPE DEFAULT 'Kowalski',
    p_email          IN employees.email%TYPE DEFAULT 'JKOWALSKI',
    p_phone_number   IN employees.phone_number%TYPE DEFAULT '515.123.0000',
    p_hire_date      IN employees.hire_date%TYPE DEFAULT SYSDATE,
    p_job_id         IN employees.job_id%TYPE DEFAULT 'IT_PROG',
    p_salary         IN employees.salary%TYPE DEFAULT 5000,
    p_commission_pct IN employees.commission_pct%TYPE DEFAULT NULL,
    p_manager_id     IN employees.manager_id%TYPE DEFAULT 100,
    p_department_id  IN employees.department_id%TYPE DEFAULT 60
) IS
    ex_za_wysoka_pensja EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_za_wysoka_pensja, -20003);
    v_new_id employees.employee_id%TYPE;
BEGIN
    IF p_salary > 20000 THEN
        RAISE ex_za_wysoka_pensja;
    END IF;

    v_new_id := seq_employees.NEXTVAL;

    INSERT INTO employees (
        employee_id, first_name, last_name, email, phone_number,
        hire_date, job_id, salary, commission_pct, manager_id, department_id
    ) VALUES (
        v_new_id, p_first_name, p_last_name, p_email, p_phone_number,
        p_hire_date, p_job_id, p_salary, p_commission_pct, p_manager_id, p_department_id
    );

    DBMS_OUTPUT.PUT_LINE('Dodano pracownika ID: ' || v_new_id || ' (' || p_first_name || ' ' || p_last_name || ')');
EXCEPTION
    WHEN ex_za_wysoka_pensja THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): Wynagrodzenie nie moze przekraczac 20000 (podano: ' || p_salary || ').');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): ' || SQLERRM);
END dodaj_pracownika;

BEGIN
    dodaj_pracownika(p_first_name => 'Anna', p_last_name => 'Testowa', p_email => 'ATESTOWA', p_salary => 8500);
    ROLLBACK;

    dodaj_pracownika(p_last_name => 'Bogaty', p_email => 'BOGATY', p_salary => 25000);
END;
