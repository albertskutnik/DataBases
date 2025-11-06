-- test_script.sql

-- Wyczyszczenie bazy danych na początku testów
BEGIN
    CleanDatabase;
END;
/

-- Dodanie podstawowych danych do bazy
BEGIN
    InsertSampleData;
END;
/

-- TESTY TRIGGERÓW:

INSERT INTO Users (first_name, last_name, email, phone, password, is_admin)
VALUES ('Test', 'User1', 'test1@example.com', '123456789', 'password123', 0);

INSERT INTO Users (first_name, last_name, email, phone, password, is_admin)
VALUES ('Test', 'User2', 'test2@example.com', '987654321', 'password123', 0);

INSERT INTO Users (first_name, last_name, email, phone, password, is_admin)
VALUES ('Valid', 'Email', 'valid@example.com', '555444333', 'password123', 0);

-- POKAZUJE BŁĄD CZYLI DZIAŁA
INSERT INTO Users (first_name, last_name, email, phone, password, is_admin)
VALUES ('Invalid', 'Email', 'invalidexample.com', '111222333', 'password123', 0);

--TESTY WIDOKÓW Z DDL_scripts

-- Test 1: Sprawdzenie, czy widok zawiera tylko aktywne rezerwacje (payment_status = 1)
SELECT *
FROM Active_Reservations
WHERE payment_status = 1;

-- Test 2: Sprawdzenie, czy widok poprawnie zwraca dane o użytkowniku i filmie dla aktywnej rezerwacji
SELECT reservation_id, full_name, movie_title, theater_name, total_price
FROM Active_Reservations
WHERE reservation_id = 1;

-- Testy dla widoku Showtime_Seat_Availability

-- Test 1: Sprawdzenie, czy widok poprawnie oblicza liczbę dostępnych miejsc
SELECT showtime_id, reserved_seats, available_seats
FROM Showtime_Seat_Availability
WHERE showtime_id = 1;

-- Test 2: Sprawdzenie, czy widok zwraca dane dla seansu bez żadnych zarezerwowanych miejsc
SELECT showtime_id, reserved_seats, available_seats
FROM Showtime_Seat_Availability
WHERE showtime_id NOT IN (
    SELECT DISTINCT showtime_id
    FROM Reservation
);

-- Testy dla kursora usuwającego rezerwacje przekraczające 24h od rezerwacji

-- Test 1: Wstawienie nieopłaconej rezerwacji starszej niż 24 godziny i sprawdzenie, czy zostanie anulowana
INSERT INTO Reservation (reservation_id, user_id, showtime_id, reservation_time, total_price, payment_status)
VALUES (999, 1, 1, SYSDATE - 2, 50.00, 0);
BEGIN
    DECLARE
CURSOR cur_unpaid_reservations IS
SELECT reservation_id
FROM Reservation
WHERE payment_status = 0
  AND reservation_time < (SYSDATE - 1);
BEGIN
FOR res IN cur_unpaid_reservations LOOP
UPDATE Reservation
SET payment_status = 2
WHERE reservation_id = res.reservation_id;
END LOOP;
COMMIT;
END;
END;
/
-- Sprawdzenie, czy rezerwacja została anulowana
SELECT *
FROM Reservation
WHERE reservation_id = 999 AND payment_status = 2;

-- Test 2: Sprawdzenie, czy kursora nie dotyczy rezerwacja opłacona lub młodsza niż 24 godziny
INSERT INTO Reservation (reservation_id, user_id, showtime_id, reservation_time, total_price, payment_status)
VALUES (998, 2, 2, SYSDATE - 0.5, 30.00, 0);
BEGIN
    -- Wywołanie kursora
    DECLARE
CURSOR cur_unpaid_reservations IS
SELECT reservation_id
FROM Reservation
WHERE payment_status = 0
  AND reservation_time < (SYSDATE - 1);
BEGIN
FOR res IN cur_unpaid_reservations LOOP
UPDATE Reservation
SET payment_status = 2 -- 2: Anulowana
WHERE reservation_id = res.reservation_id;
END LOOP;
COMMIT;
END;
END;
/
-- Sprawdzenie, czy rezerwacja pozostała aktywna
SELECT *
FROM Reservation
WHERE reservation_id = 998 AND payment_status = 0;


-- Testy dla kursora usuwającego rezerwacje przekraczające 24h od rezerwacji

INSERT INTO Reservation (reservation_id, user_id, showtime_id, reservation_time, total_price, payment_status)
VALUES (2000, 1, 1, SYSDATE - 2, 50.00, 0);


-- Wywołanie kursora
DECLARE
CURSOR cur_unpaid_reservations IS
SELECT reservation_id
FROM Reservation
WHERE payment_status = 0 -- Nieopłacone
  AND reservation_time < (SYSDATE - 1); -- Starsze niż 24 godziny
BEGIN
FOR res IN cur_unpaid_reservations LOOP
UPDATE Reservation
SET payment_status = 2 -- 2: Anulowana
WHERE reservation_id = res.reservation_id;
END LOOP;
COMMIT;
END;
/

-- Sprawdzenie, czy status płatności zmienił się na "2" (Anulowana)
SELECT reservation_id, payment_status
FROM Reservation
WHERE reservation_id = 2000;

-- Test 2: Sprawdzenie, czy cena nie zmieni się dla seansu z mniej niż 30% wolnych miejsc
INSERT INTO Showtime (showtime_id, movie_id, theater_id, time_of_show, price, language)
VALUES (998, 2, 2, SYSDATE + (1/24), 200.00, 'English');
INSERT INTO Reservation (reservation_id, user_id, showtime_id, reservation_time, total_price, payment_status)
VALUES (997, 1, 998, SYSDATE, 200.00, 1);
INSERT INTO Reserved_Seat (reservation_id, seat_id)
VALUES (997, 1); -- Zajęcie miejsc dla tego seansu
BEGIN
    -- Wywołanie kursora
    DECLARE
CURSOR cur_discounted_showtimes IS
SELECT s.showtime_id, s.price
FROM Showtime s
         JOIN Theater t ON s.theater_id = t.theater_id
         LEFT JOIN Reservation r ON s.showtime_id = r.showtime_id
         LEFT JOIN Reserved_Seat rs ON r.reservation_id = rs.reservation_id
WHERE s.time_of_show BETWEEN SYSDATE AND (SYSDATE + (2/24)) -- Seans w ciągu najbliższych 2 godzin
GROUP BY s.showtime_id, s.price, t.capacity
HAVING COUNT(rs.seat_id) < (t.capacity * 0.7); -- Więcej niż 30% wolnych miejsc
BEGIN
FOR showtime IN cur_discounted_showtimes LOOP
UPDATE Showtime
SET price = price * 0.8 -- Obniżka ceny o 20%
WHERE showtime_id = showtime.showtime_id;
END LOOP;
COMMIT;
END;
END;
/
-- Sprawdzenie, czy cena pozostała bez zmian
SELECT price
FROM Showtime
WHERE showtime_id = 998;


-- TESTU FUNKCJI

-- Test 1: Sprawdzenie liczby dostępnych miejsc dla seansu bez wolnych miejsc
SELECT get_available_seats(1) AS available_seats
FROM dual;

-- Test 2: Sprawdzenie liczby dostępnych miejsc dla seansu, gdzie wszystkie miejsca są zajęte
-- showtime_id = 2 ma 1 wolne miejsce
SELECT get_available_seats(2) AS available_seats
FROM dual;

-- Test 1: Obliczenie całkowitego kosztu dla 3 biletów na seans z ID = 1
SELECT calculate_total_cost(1, 3) AS total_cost
FROM dual;

-- Test 2: Obliczenie całkowitego kosztu dla 0 biletów na seans z ID = 1
-- Powinno zwrócić 0
SELECT calculate_total_cost(1, 0) AS total_cost
FROM dual;


-- Testy dla funkcji is_admin

-- Test 1: Sprawdzenie, czy użytkownik o user_id = 1 jest administratorem
-- nie jest powinno zwrocic 0
SELECT is_admin(1) AS is_user_admin
FROM dual;

-- Test 2: Sprawdzenie, czy użytkownik o user_id = 2 jest administratorem
-- jest powinno zwrocic 1
SELECT is_admin(2) AS is_user_admin
FROM dual;

--TESTY PROCEDUR

-- Testy dla procedury makeReservation

-- Test 1: Tworzenie rezerwacji dla użytkownika z wolnym miejscem
BEGIN
    makeReservation(
        p_user_id => 1,
        p_showtime_id => 1,
        p_theater_id => 1,
        p_total_price => 50,
        p_payment_status => 1
    );
END;
/
-- Sprawdzenie, czy rezerwacja została dodana
SELECT *
FROM Reservation
WHERE user_id = 1 AND showtime_id = 1;

SELECT *
FROM Reserved_Seat
WHERE reservation_id = (SELECT MAX(reservation_id) FROM Reservation);

-- Test 2: Próba rezerwacji bez dostępnych miejsc
BEGIN
    makeReservation(
        p_user_id => 2,
        p_showtime_id => 1,
        p_theater_id => 1,
        p_total_price => 50,
        p_payment_status => 1
    );
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Brak dostępnych miejsc dla seansu.');
END;
/

-- Testy dla procedury update_showtime_price

-- Test 1: Aktualizacja ceny seansu o ID = 1
BEGIN
    update_showtime_price(
        p_showtime_id => 1,
        p_new_price => 40
    );
END;
/
-- Sprawdzenie, czy cena została zaktualizowana
SELECT price
FROM Showtime
WHERE showtime_id = 1;

-- Test 2: Aktualizacja ceny seansu, który nie istnieje (sprawdzenie poprawności procedury)
BEGIN
    update_showtime_price(
        p_showtime_id => 999, -- Nieistniejący ID
        p_new_price => 100
    );
END;
/
-- Sprawdzenie, czy procedura nie spowodowała zmian w istniejących danych
SELECT *
FROM Showtime
WHERE showtime_id = 999;


-- Wyczyszczenie bazy danych na końcu testów
BEGIN
    CleanDatabase;
END;
/

BEGIN
    InsertSampleData;
END;
/

