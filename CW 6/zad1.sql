--zad 1
CREATE OR REPLACE PROCEDURE dodaj_job(
    p_job_id    IN jobs.job_id%TYPE,
    p_job_title IN jobs.job_title%TYPE
) IS
BEGIN
    INSERT INTO jobs (job_id, job_title)
    VALUES (p_job_id, p_job_title);

    DBMS_OUTPUT.PUT_LINE('Dodano stanowisko: ' || p_job_id || ' - ' || p_job_title);
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Blad: Stanowisko o ID ' || p_job_id || ' juz istnieje.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Inny blad (' || SQLCODE || '): ' || SQLERRM);
END dodaj_job;

BEGIN
    dodaj_job('TEST_DEV', 'Testowy Programista');
    ROLLBACK;

    dodaj_job('IT_PROG', 'Duplikat Stanowiska');
END;
