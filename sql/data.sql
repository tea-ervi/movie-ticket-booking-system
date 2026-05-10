-- 1. Ratings
INSERT INTO rating (min_age, description) VALUES 
(0, 'General Audiences - All ages admitted'),
(12, 'Suitable for 12 years and over'),
(18, 'Adults only - Restricted to 18+');

-- 2. Genres
INSERT INTO genre (name, description) VALUES 
('Sci-Fi', 'Science fiction movies'),
('Action', 'Fast-paced and physical excitement'),
('Drama', 'Emotional and narrative-driven stories');

-- 3. Cinemas
INSERT INTO cinema (name, city, location, phone) VALUES 
('Star Cinema', 'Astana', 'Mega Silk Way, 2nd floor', '+77015550101'),
('Moonlight', 'Almaty', 'Dostyk Plaza, 3rd floor', '+77025550202'),
('Kinoplex', 'Petropavl', 'City Mall, 1st floor', '+77055550303');

-- 4. Halls
INSERT INTO hall (name, capacity, cinema_id) VALUES 
('IMAX Hall', 100, 1),
('Blue Hall', 50, 1),
('VIP Lounge', 20, 2);

-- 5. Seats
INSERT INTO seat (row, number, type, hall_id) VALUES 
(1, 1, 'Standard', 1),
(1, 2, 'Standard', 1),
(5, 10, 'VIP', 1);

-- 6. Movies
INSERT INTO movie (title, release_date, duration, language, subtitles, poster_url, rating_id, is_active, description) VALUES 
('Inception', '2010-07-16', 148, 'English', TRUE, 'url_to_inception.jpg', 2, TRUE, 'A professional thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.'),
('The Matrix', '1999-03-31', 136, 'English', FALSE, 'url_to_matrix.jpg', 2, TRUE, 'A computer hacker learns from mysterious rebels about the true nature of his reality and his role in the war against its controllers.'),
('Joker', '2019-10-04', 122, 'English', TRUE, 'url_to_joker.jpg', 3, TRUE, 'In Gotham City, mentally troubled comedian Arthur Fleck is disregarded and mistreated by society. He then embarks on a downward spiral of revolution and crime.');

-- 7. Movie_Genre
INSERT INTO movie_genre (movie_id, genre_id) VALUES 
(1, 1), -- Inception - Sci-Fi
(1, 2), -- Inception - Action
(3, 3); -- Joker - Drama

-- 8. Showtimes
INSERT INTO showtime (start_time, end_time, format, price, movie_id, hall_id) VALUES 
('2026-05-10 18:00:00', '2026-05-10 20:28:00', 'IMAX 3D', 2500.00, 1, 1),
('2026-05-10 21:00:00', '2026-05-10 23:16:00', '2D', 1800.00, 2, 1),
('2026-05-11 15:00:00', '2026-05-11 17:02:00', '2D', 2000.00, 3, 3);

-- 9. Customers
INSERT INTO customer (first_name, last_name, email, phone) VALUES 
('Ivan', 'Ivanov', 'ivan.ivanov@mail.com', '+77071112233'),
('Alice', 'Smith', 'alice.s@gmail.com', '+77074445566'),
('Erlan', 'Saduakas', 'erlan.s@kzt.kz', '+77077778899');

-- 10. Staff Members
INSERT INTO staff_member (first_name, last_name, role, cinema_id, manager_id) VALUES 
('John', 'Brown', 'General Manager', 1, NULL),
('Sarah', 'Due', 'Admin', 1, 1),
('Bakyt', 'Smith', 'Cashier', 1, 2);

-- 11. Bookings
INSERT INTO booking (total_price, status, customer_id, showtime_id) VALUES 
(2500.00, 'Confirmed', 1, 1),
(1800.00, 'Pending', 2, 2),
(5000.00, 'Confirmed', 3, 1);

-- 12. Payments
INSERT INTO payment (method, paid_price, status, booking_id) VALUES 
('Credit Card', 2500.00, 'Success', 1),
('Cash', 1800.00, 'Success', 2),
('Apple Pay', 5000.00, 'Success', 3);

-- 13. Tickets
INSERT INTO ticket (price, type, is_used, booking_id, seat_id, showtime_id) VALUES 
(2500.00, 'Adult', FALSE, 1, 1, 1),
(1800.00, 'Student', FALSE, 2, 2, 2),
(2500.00, 'Adult', FALSE, 3, 3, 1);
