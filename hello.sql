-- Ustawienie wyswietlania komunikatów (wymagane w SQL*Plus)
SET SERVEROUTPUT ON;

DECLARE
    v_user VARCHAR2(50);
    v_wersja VARCHAR2(100);
BEGIN
    -- Pobranie nazwy użytkownika i wersji bazy
    SELECT user INTO v_user FROM dual;
    SELECT banner INTO v_wersja FROM v$version WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Witaj w zaawansowanym kursie PL/SQL!');
    DBMS_OUTPUT.PUT_LINE('Zalogowany jako: ' || v_user);
    DBMS_OUTPUT.PUT_LINE('Baza: ' || v_wersja);
    DBMS_OUTPUT.PUT_LINE('-------------------------------------------');
END;
/