--zad 2
CREATE OR REPLACE PROCEDURE aktualizuj_tytul_job(
    p_job_id     IN jobs.job_id%TYPE,
    p_nowy_tytul IN jobs.job_title%TYPE
) IS
    ex_no_jobs_updated EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_no_jobs_updated, -20001);
BEGIN
    UPDATE jobs
    SET job_title = p_nowy_tytul
    WHERE job_id = p_job_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE ex_no_jobs_updated;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Zaktualizowano tytul dla ' || p_job_id || ' na: ' || p_nowy_tytul);
EXCEPTION
    WHEN ex_no_jobs_updated THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): Brak zaktualizowanych rekordow (no Jobs updated) dla ID: ' || p_job_id);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Inny blad (' || SQLCODE || '): ' || SQLERRM);
END aktualizuj_tytul_job;

BEGIN
    aktualizuj_tytul_job('IT_PROG', 'Senior Programmer');
    ROLLBACK;

    aktualizuj_tytul_job('BRAK_ID', 'Nieistniejacy');
END;
