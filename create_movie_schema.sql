CREATE TABLE Users (
    user_id NUMBER PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) NOT NULL UNIQUE,
    phone VARCHAR2(15),
    password VARCHAR2(255) NOT NULL,
    is_admin NUMBER(1) DEFAULT 0 -- 0: użytkownik zwykły, 1: administrator
);

CREATE TABLE Movie (
    movie_id NUMBER PRIMARY KEY,
    title VARCHAR2(255) NOT NULL,
    genre VARCHAR2(50),
    duration NUMBER NOT NULL, -- czas trwania w minutach
    description VARCHAR2(500)
);

CREATE TABLE Theater (
    theater_id NUMBER PRIMARY KEY,
    theater_name VARCHAR2(100) NOT NULL,
    capacity NUMBER NOT NULL
);

CREATE TABLE Showtime (
    showtime_id NUMBER PRIMARY KEY,
    movie_id NUMBER NOT NULL,
    theater_id NUMBER NOT NULL,
    time_of_show TIMESTAMP NOT NULL,
    price NUMBER(10, 2) NOT NULL,
    language VARCHAR2(50),
    FOREIGN KEY (movie_id) REFERENCES Movie(movie_id),
    FOREIGN KEY (theater_id) REFERENCES Theater(theater_id)
);

CREATE TABLE Reservation (
    reservation_id NUMBER PRIMARY KEY,
    user_id NUMBER NOT NULL,
    showtime_id NUMBER NOT NULL,
    reservation_time DATE DEFAULT SYSDATE,
    total_price NUMBER(10, 2) NOT NULL,
    payment_status NUMBER(1) DEFAULT 0, -- 0: nieopłacona, 1: opłacona, 2: anulowana
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (showtime_id) REFERENCES Showtime(showtime_id)
);

CREATE TABLE Seat (
    seat_id NUMBER PRIMARY KEY,
    theater_id NUMBER NOT NULL,
    seat_number VARCHAR2(10) NOT NULL,
    FOREIGN KEY (theater_id) REFERENCES Theater(theater_id)
);

CREATE TABLE Reserved_Seat (
    reservation_id NUMBER NOT NULL,
    seat_id NUMBER NOT NULL,
    PRIMARY KEY (reservation_id, seat_id),
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id),
    FOREIGN KEY (seat_id) REFERENCES Seat(seat_id)
);

CREATE TABLE Payment (
    payment_id NUMBER PRIMARY KEY,
    reservation_id NUMBER NOT NULL,
    payment_date DATE DEFAULT SYSDATE,
    payment_method VARCHAR2(50) NOT NULL,
    amount NUMBER(10, 2) NOT NULL,
    FOREIGN KEY (reservation_id) REFERENCES Reservation(reservation_id)
);
