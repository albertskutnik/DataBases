CREATE OR REPLACE PROCEDURE CleanDatabase IS
BEGIN
DELETE FROM Payment;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Payment.');

DELETE FROM Reserved_Seat;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Reserved_Seat.');

DELETE FROM Reservation;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Reservation.');

DELETE FROM Seat;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Seat.');

DELETE FROM Showtime;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Showtime.');

DELETE FROM Theater;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Theater.');

DELETE FROM Movie;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Movie.');

DELETE FROM Users;
DBMS_OUTPUT.PUT_LINE('Wyczyszczono tabelę Users.');

COMMIT;
DBMS_OUTPUT.PUT_LINE('Baza danych została wyczyszczona pomyślnie.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Wystąpił błąd podczas czyszczenia bazy danych: ' || SQLERRM);
END;
/

BEGIN
    CLEANDATABASE;
END;
