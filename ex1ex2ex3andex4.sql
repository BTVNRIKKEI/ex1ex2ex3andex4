CREATE DATABASE ex1ex2ex3andex4;
USE ex1ex2ex3andex4;

CREATE TABLE movies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT,
    age_restriction INT DEFAULT 0
);

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    max_seats INT,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE showtimes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    room_id INT,
    show_time DATETIME,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),

    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    showtime_id INT,
    customer_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    booking_date DATE DEFAULT (CURRENT_DATE),

    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) VALUES
('Avengers: Secret Wars', 150, 13),
('The Batman 2', 140, 16),
('Conan Movie 27', 120, 0),
('Deadpool 3', 130, 18);

INSERT INTO rooms (name, max_seats, status) VALUES
('Room 1', 100, 'active'),
('Room 2', 80, 'active'),
('Room 3', 120, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) VALUES
(1, 1, '2026-05-04 10:00:00', 90000),
(2, 2, '2026-05-04 13:00:00', 100000),
(3, 1, '2026-05-04 16:00:00', 80000),
(4, 2, '2026-05-04 19:00:00', 110000),
(1, 1, '2026-05-05 14:00:00', 95000);

INSERT INTO bookings (showtime_id, customer_name, phone) VALUES
(1, 'Nguyen Van A', '0900000001'),
(1, 'Tran Thi B', '0900000002'),
(2, 'Le Van C', '0900000003'),
(2, 'Pham Thi D', '0900000004'),
(3, 'Hoang Van E', '0900000005'),
(3, 'Do Thi F', '0900000006'),
(4, 'Vu Van G', '0900000007'),
(4, 'Nguyen Thi H', '0900000008'),
(5, 'Le Van I', '0900000009'),
(5, 'Tran Van K', '0900000010');

UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;

UPDATE showtimes
SET room_id = 2
WHERE room_id = 1;

DELETE FROM bookings
WHERE phone = '0987654321';

DELETE FROM movies WHERE id = 3;

DELETE FROM bookings
WHERE showtime_id IN (
    SELECT id FROM showtimes WHERE movie_id = 3
);

DELETE FROM showtimes
WHERE movie_id = 3;

DELETE FROM movies
WHERE id = 3;

SELECT * FROM movies
WHERE duration_minutes BETWEEN 90 AND 120;

SELECT * FROM bookings
WHERE showtime_id = 2;

SELECT * FROM movies
WHERE age_restriction = 18
OR duration_minutes > 150;

SELECT * FROM showtimes
WHERE ticket_price > 100000
AND MONTH(show_time) = MONTH(CURRENT_DATE)
AND YEAR(show_time) = YEAR(CURRENT_DATE);
