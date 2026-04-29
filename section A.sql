DROP TABLE IF EXISTS Booking_Seats;
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Seats;
DROP TABLE IF EXISTS Shows;
DROP TABLE IF EXISTS Screens;
DROP TABLE IF EXISTS Theatres;
DROP TABLE IF EXISTS Movies;
DROP TABLE IF EXISTS Users;

CREATE TABLE Users (
    user_id INT PRIMARY KEY,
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

CREATE TABLE Screens (
    screen_id INT PRIMARY KEY ,
    theatre_id INT,
    FOREIGN KEY (theatre_id) REFERENCES Theatres(theatre_id)
);

CREATE TABLE Shows (
    show_id INT PRIMARY KEY ,
    movie_id INT,
    screen_id INT,
    show_time DATETIME,
    FOREIGN KEY (movie_id) REFERENCES Movies(movie_id),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY ,
    screen_id INT,
    seat_number VARCHAR(10),
    FOREIGN KEY (screen_id) REFERENCES Screens(screen_id)
);

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY ,
    user_id INT,
    show_id INT,
    total_price DECIMAL(10,2),
    payment_status VARCHAR(20),
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (show_id) REFERENCES Shows(show_id)
);

CREATE TABLE Booking_Seats (
    booking_id INT,
    seat_id INT,
    PRIMARY KEY (booking_id, seat_id),
    FOREIGN KEY (booking_id) REFERENCES Bookings(booking_id),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
);

INSERT INTO Users (user_name, user_email)
VALUES ('Kiru', 'kiru@gmail.com');

INSERT INTO Movies (movie_name)
VALUES ('KGF');

INSERT INTO Theatres (theatre_name, theatre_location)
VALUES ('PVR', 'Bangalore');

INSERT INTO Screens (theatre_id)
VALUES (1);

INSERT INTO Shows (movie_id, screen_id, show_time)
VALUES (1, 1, '2026-05-01 18:00:00');

INSERT INTO Seats (screen_id, seat_number)
VALUES (1, 'A1'), (1, 'A2');

INSERT INTO Bookings (user_id, show_id, total_price, payment_status)
VALUES (1, 1, 500, 'PAID');

INSERT INTO Booking_Seats (booking_id, seat_id)
VALUES (1, 1), (1, 2);