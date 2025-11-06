CREATE VIEW Active_Reservations AS --dodatkowy widok pokazujacy szczegoly aktywnych rezerwacji i info o uzytkowniach
SELECT
    r.reservation_id,
    u.first_name || ' ' || u.last_name AS full_name,
    m.title AS movie_title,
    t.theater_name,
    s.time_of_show,
    r.total_price,
    r.payment_status
FROM Reservation r
         JOIN Users u ON r.user_id = u.user_id
         JOIN Showtime s ON r.showtime_id = s.showtime_id
         JOIN Movie m ON s.movie_id = m.movie_id
         JOIN Theater t ON s.theater_id = t.theater_id
WHERE r.payment_status = 1;


-- Tworzenie widoku pokazującego szczegóły seansów wraz z dostępnością miejsc
CREATE VIEW Showtime_Seat_Availability AS
SELECT
    s.showtime_id,
    m.title AS movie_title,
    t.theater_name,
    s.time_of_show,
    s.price,
    COUNT(se.seat_id) AS reserved_seats,
    (th.capacity - COUNT(se.seat_id)) AS available_seats
FROM Showtime s
         JOIN Movie m ON s.movie_id = m.movie_id
         JOIN Theater t ON s.theater_id = t.theater_id
         JOIN Theater th ON s.theater_id = th.theater_id
         LEFT JOIN Reservation r ON s.showtime_id = r.showtime_id
         LEFT JOIN Reserved_Seat rs ON r.reservation_id = rs.reservation_id
         LEFT JOIN Seat se ON rs.seat_id = se.seat_id
GROUP BY s.showtime_id, m.title, t.theater_name, s.time_of_show, s.price, th.capacity;