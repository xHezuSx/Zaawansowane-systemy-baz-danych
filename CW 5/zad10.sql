--zad 10
CREATE TABLE statystyki_menedzerow (
    manager_id         NUMBER(6),
    liczba_podwladnych NUMBER,
    roznica_pensji     NUMBER(8, 2)
);

DECLARE
    CURSOR c_stat IS
        SELECT manager_id,
               COUNT(*) AS liczba_podwladnych,
               MAX(salary) - MIN(salary) AS roznica_pensji
        FROM employees
        WHERE manager_id IS NOT NULL
        GROUP BY manager_id
        ORDER BY manager_id;
BEGIN
    FOR v_rec IN c_stat LOOP
        INSERT INTO statystyki_menedzerow (manager_id, liczba_podwladnych, roznica_pensji)
        VALUES (v_rec.manager_id, v_rec.liczba_podwladnych, v_rec.roznica_pensji);
    END LOOP;
    COMMIT;
END;

SELECT * FROM statystyki_menedzerow ORDER BY manager_id;
