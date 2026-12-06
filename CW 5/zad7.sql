--zad 7
DECLARE
    CURSOR c_kraje(p_region_id countries.region_id%TYPE) IS
        SELECT c.country_name,
               (
                   SELECT COUNT(*)
                   FROM employees e
                   JOIN departments d ON e.department_id = d.department_id
                   JOIN locations l ON d.location_id = l.location_id
                   WHERE l.country_id = c.country_id
               ) AS liczba_pracownikow
        FROM countries c
        WHERE c.region_id = p_region_id
        ORDER BY c.country_name;
BEGIN
    FOR v_rec IN c_kraje(1) LOOP
        DBMS_OUTPUT.PUT_LINE('Kraj: ' || v_rec.country_name || ', liczba pracownikow: ' || v_rec.liczba_pracownikow);
    END LOOP;
END;
