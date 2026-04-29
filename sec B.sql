CREATE TABLE Users (
    user_id INT PRIMARY KEY ,
    user_name VARCHAR(100),
    user_email VARCHAR(100) UNIQUE
);

CREATE TABLE Movies (
    movie_id INT PRIMARY KEY ,
    movie_name VARCHAR(100)
);

CREATE TABLE Theatres (
    theatre_id INT PRIMARY KEY ,
    theatre_name VARCHAR(100),
    theatre_location VARCHAR(100)
);

CREATE TABLE Shows (
    show_id INT PRIMARY KEY ,
    movie_id INT,
    theatre_id INT,
    show_time DATETIME,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY ,
    show_id INT,
    total_price DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id)
);

CREATE TABLE Booking_Users (
    booking_id INT,
    user_id INT,
    PRIMARY KEY (booking_id, user_id),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY ,
    seat_number VARCHAR(10),
    screen_id INT
);

CREATE TABLE Booking_Seats (
    booking_id INT,
    seat_id INT,
    PRIMARY KEY (booking_id, seat_id),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);

INSERT INTO Users (user_name, user_email) VALUES
('Kiru', 'kiru@gmail.com'),
('Ravi', 'ravi@gmail.com');

INSERT INTO Movies (movie_name) VALUES
('KGF'),
('RRR');

INSERT INTO Theatres (theatre_name, theatre_location) VALUES
('PVR', 'Bangalore'),
('INOX', 'Hyderabad');

INSERT INTO Shows (movie_id, theatre_id, show_time) VALUES
(1, 1, '2026-05-01 18:00:00'),
(2, 2, '2026-05-02 20:00:00');

INSERT INTO Seats (seat_number, screen_id) VALUES
('A1', 1),
('A2', 1),
('A3', 1),
('B1', 1),
('B2', 1);

INSERT INTO Bookings (show_id, total_price, payment_status) VALUES
(1, 500, 'PAID'),
(2, 300, 'PENDING');

INSERT INTO Booking_Users (booking_id, user_id) VALUES
(1, 1),
(1, 2),
(2, 2);

INSERT INTO Booking_Seats (booking_id, seat_id) VALUES
(1, 1),
(1, 2),
(2, 3);



SELECT 
    u.user_name,
    m.movie_name,
    t.theatre_name,
    s.show_time,
    GROUP_CONCAT(se.seat_number) AS seats
FROM Booking_Users bu
JOIN Users u ON bu.user_id = u.user_id
JOIN Bookings b ON bu.booking_id = b.booking_id
JOIN Shows s ON b.show_id = s.show_id
JOIN Movies m ON s.movie_id = m.movie_id
JOIN Theatres t ON s.theatre_id = t.theatre_id
JOIN Booking_Seats bs ON b.booking_id = bs.booking_id
JOIN Seats se ON bs.seat_id = se.seat_id
WHERE u.user_id = 1
AND s.show_time BETWEEN '2026-05-01' AND '2026-05-10'


SELECT 
    m.movie_name,
    COUNT(b.booking_id) AS total_bookings
FROM Bookings b
JOIN Shows s ON b.show_id = s.show_id
JOIN Movies m ON s.movie_id = m.movie_id
GROUP BY m.movie_id, m.movie_name
ORDER BY total_bookings DESC
LIMIT 1;


SELECT 
    s.show_id,
    COUNT(DISTINCT bs.seat_id) AS booked_seats,
    (COUNT(DISTINCT se.seat_id) - COUNT(DISTINCT bs.seat_id)) AS available_seats
FROM Shows s
JOIN Theatres t ON s.theatre_id = t.theatre_id
JOIN Seats se ON se.screen_id = 1
LEFT JOIN Booking_Seats bs ON bs.seat_id = se.seat_id
GROUP BY s.show_id;
GROUP BY b.booking_id;


START TRANSACTION;

SELECT * FROM Booking_Seats 
WHERE seat_id IN (1,2);

INSERT INTO Bookings (show_id, total_price, payment_status)
VALUES (1, 500, 'PAID');

SET @booking_id = LAST_INSERT_ID();

INSERT INTO Booking_Users (booking_id, user_id)
VALUES (@booking_id, 1);

INSERT INTO Booking_Seats (booking_id, seat_id)
VALUES (@booking_id, 1), (@booking_id, 2);

COMMIT;

ROLLBACK;