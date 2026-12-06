--zad 3
CREATE OR REPLACE PROCEDURE usun_job(
    p_job_id IN jobs.job_id%TYPE
) IS
    ex_no_jobs_deleted EXCEPTION;
    PRAGMA EXCEPTION_INIT(ex_no_jobs_deleted, -20002);
BEGIN
    DELETE FROM jobs
    WHERE job_id = p_job_id;

    IF SQL%ROWCOUNT = 0 THEN
        RAISE ex_no_jobs_deleted;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Usunieto stanowisko: ' || p_job_id);
EXCEPTION
    WHEN ex_no_jobs_deleted THEN
        DBMS_OUTPUT.PUT_LINE('Blad (' || SQLCODE || '): Brak usunietych rekordow (no Jobs deleted) dla ID: ' || p_job_id);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Inny blad (' || SQLCODE || '): ' || SQLERRM);
END usun_job;

BEGIN
    INSERT INTO jobs (job_id, job_title) VALUES ('TMP_DEL', 'Tymczasowe');
    usun_job('TMP_DEL');
    ROLLBACK;

    usun_job('BRAK_ID');
END;
