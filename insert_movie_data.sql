CREATE OR REPLACE PROCEDURE InsertSampleData IS
BEGIN
    -- Wstawianie danych do tabeli Users
INSERT INTO Users (user_id, first_name, last_name, email, phone, password, is_admin)
VALUES (1, 'John', 'Doe', 'john.doe@example.com', '123456789', 'password123', 0);
INSERT INTO Users (user_id, first_name, last_name, email, phone, password, is_admin)
VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com', '987654321', 'password123', 1);
INSERT INTO Users (user_id, first_name, last_name, email, phone, password, is_admin)
VALUES (3, 'Michael', 'Brown', 'michael.brown@example.com', '555444333', 'password123', 0);
INSERT INTO Users (user_id, first_name, last_name, email, phone, password, is_admin)
VALUES (4, 'Sarah', 'Johnson', 'sarah.johnson@example.com', '111222333', 'password123', 0);

-- Wstawianie danych do tabeli Movie
INSERT INTO Movie (movie_id, title, genre, duration, description)
VALUES (1, 'Inception', 'Sci-Fi', 148, 'A thief steals corporate secrets through dreams.');
INSERT INTO Movie (movie_id, title, genre, duration, description)
VALUES (2, 'The Dark Knight', 'Action', 152, 'Batman faces the Joker.');
INSERT INTO Movie (movie_id, title, genre, duration, description)
VALUES (3, 'Interstellar', 'Sci-Fi', 169, 'A team of explorers travel through a wormhole in space.');
INSERT INTO Movie (movie_id, title, genre, duration, description)
VALUES (4, 'Titanic', 'Drama', 195, 'A love story set on the doomed Titanic.');

-- Wstawianie danych do tabeli Theater
INSERT INTO Theater (theater_id, theater_name, capacity)
VALUES (1, 'Cinema One', 200);
INSERT INTO Theater (theater_id, theater_name, capacity)
VALUES (2, 'Grand Cinema', 300);
INSERT INTO Theater (theater_id, theater_name, capacity)
VALUES (3, 'Movie Palace', 150);

-- Wstawianie danych do tabeli Showtime
INSERT INTO Showtime (showtime_id, movie_id, theater_id, time_of_show, price, language)
VALUES (1, 1, 1, TO_TIMESTAMP('2025-01-29 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), 25.00, 'English');
INSERT INTO Showtime (showtime_id, movie_id, theater_id, time_of_show, price, language)
VALUES (2, 2, 2, TO_TIMESTAMP('2025-01-29 18:00:00', 'YYYY-MM-DD HH24:MI:SS'), 30.00, 'English');
INSERT INTO Showtime (showtime_id, movie_id, theater_id, time_of_show, price, language)
VALUES (3, 3, 3, TO_TIMESTAMP('2025-01-25 20:00:00', 'YYYY-MM-DD HH24:MI:SS'), 20.00, 'English');
INSERT INTO Showtime (showtime_id, movie_id, theater_id, time_of_show, price, language)
VALUES (4, 4, 1, TO_TIMESTAMP('2025-01-27 16:00:00', 'YYYY-MM-DD HH24:MI:SS'), 15.00, 'English');

-- Wstawianie danych do tabeli Reservation
INSERT INTO Reservation (reservation_id, user_id, showtime_id, reservation_time, total_price, payment_status)
VALUES (1, 1, 1, SYSDATE, 50.00, 1);
INSERT INTO Reservation (reservation_id, user_id, showtime_id, reservation_time, total_price, payment_status)
VALUES (2, 2, 2, SYSDATE, 30.00, 0);

-- Wstawianie danych do tabeli Seat
INSERT INTO Seat (seat_id, theater_id, seat_number)
VALUES (1, 1, 'A1');
INSERT INTO Seat (seat_id, theater_id, seat_number)
VALUES (2, 1, 'A2');
INSERT INTO Seat (seat_id, theater_id, seat_number)
VALUES (3, 2, 'B1');
INSERT INTO Seat (seat_id, theater_id, seat_number)
VALUES (4, 2, 'B2');
INSERT INTO Seat (seat_id, theater_id, seat_number)
VALUES (5, 3, 'C1');
INSERT INTO Seat (seat_id, theater_id, seat_number)
VALUES (6, 3, 'C2');

-- Wstawianie danych do tabeli Reserved_Seat
INSERT INTO Reserved_Seat (reservation_id, seat_id)
VALUES (1, 1);
INSERT INTO Reserved_Seat (reservation_id, seat_id)
VALUES (1, 2);
INSERT INTO Reserved_Seat (reservation_id, seat_id)
VALUES (2, 3);

-- Wstawianie danych do tabeli Payment
INSERT INTO Payment (payment_id, reservation_id, payment_date, payment_method, amount)
VALUES (1, 1, SYSDATE, 'Credit Card', 50.00);
INSERT INTO Payment (payment_id, reservation_id, payment_date, payment_method, amount)
VALUES (2, 2, SYSDATE, 'PayPal', 30.00);

COMMIT;
DBMS_OUTPUT.PUT_LINE('Podstawowe dane zostały pomyślnie wstawione do bazy.');
END;
/
