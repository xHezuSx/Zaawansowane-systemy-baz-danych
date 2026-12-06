--zad 4
DECLARE
    v_kraj countries%ROWTYPE;
BEGIN
    SELECT *
    INTO v_kraj
    FROM countries
    WHERE country_id = 'CA';

    DBMS_OUTPUT.PUT_LINE('Nazwa kraju: ' || v_kraj.country_name || ', region_id: ' || v_kraj.region_id);
END;
