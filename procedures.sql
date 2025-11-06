CREATE SEQUENCE SEQ_RESERVATION_ID
    START WITH 4
    INCREMENT BY 1
    NOCACHE;


--procedura dziala tylko trzeba uwazac na to jakie dane ma sie w swojej bazie danych
CREATE OR REPLACE PROCEDURE makeReservation(
    p_user_id NUMBER,
    p_showtime_id NUMBER,
    p_theater_id NUMBER,
    p_total_price NUMBER,
    p_payment_status NUMBER DEFAULT 0
) AS
    v_reservation_id NUMBER;
    v_seat_id NUMBER;
BEGIN
SELECT seat_id
INTO v_seat_id
FROM (
         SELECT s.seat_id
         FROM Seat s
         WHERE s.theater_id = p_theater_id
           AND NOT EXISTS (
             SELECT 1
             FROM Reserved_Seat rs
                      JOIN Reservation r ON rs.reservation_id = r.reservation_id
             WHERE rs.seat_id = s.seat_id
               AND r.showtime_id = p_showtime_id
         )
         ORDER BY s.seat_id
     )
WHERE ROWNUM = 1;

INSERT INTO Reservation (reservation_id, user_id, showtime_id, total_price, payment_status)
VALUES (SEQ_RESERVATION_ID.NEXTVAL, p_user_id, p_showtime_id, p_total_price, p_payment_status)
    RETURNING reservation_id INTO v_reservation_id;

INSERT INTO Reserved_Seat (reservation_id, seat_id)
VALUES (v_reservation_id, v_seat_id);

COMMIT;

END;
/


--makeReservation dziala

--problem byl w tym ze sekwencja byla ustawiona od 1, a mielismy juz Rezerwacje o id 1
--w insertowanych wartosciach przez co Unique Constraint byl nieprzestrzegany


CREATE OR REPLACE PROCEDURE update_showtime_price (
  p_showtime_id IN NUMBER,
  p_new_price IN NUMBER
) IS
BEGIN
UPDATE Showtime SET price = p_new_price WHERE showtime_id = p_showtime_id;
COMMIT;
END;
/

