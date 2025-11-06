--usuwanie rezerwacji jezeli przekroczyla 24h od rezerwacji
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
/


-- obnizenie cen biletow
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
