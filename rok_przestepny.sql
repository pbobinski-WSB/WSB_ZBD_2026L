SET SERVEROUTPUT ON;

DECLARE
    -- Deklaracja zmiennych
    v_rok NUMBER := &podaj_rok; -- Zmienna podstawienia (prompt w SQL*Plus)
    v_wynik VARCHAR2(100);
BEGIN
    -- Logika sprawdzania roku przestępnego
    -- Rok jest przestępny, gdy: podzielny przez 4 i niepodzielny przez 100 LUB podzielny przez 400
    IF (MOD(v_rok, 4) = 0 AND MOD(v_rok, 100) != 0) OR (MOD(v_rok, 400) = 0) THEN
        v_wynik := ' jest rokiem PRZESTĘPNYM.';
    ELSE
        v_wynik := ' NIE jest rokiem przestępnym.';
    END IF;

    DBMS_OUTPUT.PUT_LINE('Wynik: Rok ' || v_rok || v_wynik);

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Wystąpił błąd: Upewnij się, że podałeś liczbę.');
END;
/