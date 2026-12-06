--zad 6
DECLARE
    v_job jobs%ROWTYPE;
BEGIN
    SELECT *
    INTO v_job
    FROM jobs
    ORDER BY max_salary DESC
    FETCH FIRST 1 ROW ONLY;

    DBMS_OUTPUT.PUT_LINE(
        'ID: ' || v_job.job_id ||
        ', Stanowisko: ' || v_job.job_title ||
        ', min_salary: ' || v_job.min_salary ||
        ', max_salary: ' || v_job.max_salary
    );
END;
