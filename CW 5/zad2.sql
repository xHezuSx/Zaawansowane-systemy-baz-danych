--zad 2
DECLARE
    numer_max   departments.department_id%TYPE;
    v_nazwa_dep departments.department_name%TYPE := 'EDUCATION';
BEGIN
    SELECT MAX(department_id)
    INTO numer_max
    FROM departments;

    DBMS_OUTPUT.PUT_LINE('Maksymalny numer departamentu: ' || numer_max);

    INSERT INTO departments (department_id, department_name)
    VALUES (numer_max + 10, v_nazwa_dep);

    UPDATE departments
    SET location_id = 3000
    WHERE department_id = numer_max + 10;

    COMMIT;
END;

SELECT * FROM departments ORDER BY department_id DESC;
