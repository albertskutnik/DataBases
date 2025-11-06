CREATE OR REPLACE FUNCTION get_available_seats(p_showtime_id NUMBER) RETURN NUMBER IS
    v_available_seats NUMBER;
    v_theater_id Showtime.THEATER_ID%TYPE;
BEGIN
SELECT st.theater_id
INTO v_theater_id
FROM Showtime st
WHERE st.showtime_id = p_showtime_id;

SELECT COUNT(*)
INTO v_available_seats
FROM Seat s
WHERE
    s.theater_id = v_theater_id
  AND s.seat_id NOT IN (
    SELECT rs.seat_id
    FROM Reserved_Seat rs
             JOIN Reservation r ON rs.reservation_id = r.reservation_id
    WHERE r.showtime_id = p_showtime_id
);

RETURN v_available_seats;
END;
/



CREATE OR REPLACE FUNCTION calculate_total_cost(p_showtime_id IN NUMBER, p_num_tickets IN NUMBER)
RETURN NUMBER IS
  v_total_cost NUMBER;
  v_ticket_price NUMBER;
BEGIN
SELECT price INTO v_ticket_price
FROM Showtime
WHERE showtime_id = p_showtime_id;

v_total_cost := v_ticket_price * p_num_tickets;

RETURN v_total_cost;
END;
/




CREATE OR REPLACE FUNCTION is_admin(p_user_id NUMBER)
RETURN NUMBER IS
  v_role NUMBER;
BEGIN
SELECT is_admin INTO v_role FROM Users WHERE user_id = p_user_id;
RETURN v_role;
END;
/
