--zad 3
CREATE TABLE nowa (
    wartosc VARCHAR2(10)
);

BEGIN
    FOR i IN 1..10 LOOP
        IF i NOT IN (4, 6) THEN
            INSERT INTO nowa (wartosc)
            VALUES (TO_CHAR(i));
        END IF;
    END LOOP;
    COMMIT;
END;

SELECT * FROM nowa;
