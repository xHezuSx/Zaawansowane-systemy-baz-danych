--zad 5
DECLARE
    CURSOR c_mgr IS
        SELECT *
        FROM jobs
        WHERE job_title LIKE '%Manager%';
    v_job     jobs%ROWTYPE;
    v_licznik NUMBER := 0;
BEGIN
    OPEN c_mgr;
    LOOP
        FETCH c_mgr INTO v_job;
        EXIT WHEN c_mgr%NOTFOUND;

        UPDATE jobs
        SET min_salary = ROUND(v_job.min_salary * 1.05)
        WHERE job_id = v_job.job_id;

        v_licznik := v_licznik + SQL%ROWCOUNT;
    END LOOP;
    CLOSE c_mgr;

    DBMS_OUTPUT.PUT_LINE('Liczba zaktualizowanych rekordow: ' || v_licznik);

    -- cofnac wprowadzone zmiany
    ROLLBACK;
END;

SELECT job_id, job_title, min_salary FROM jobs WHERE job_title LIKE '%Manager%';
