CREATE TABLE cinema(
	cinema_id SERIAL,
	name VARCHAR(100) NOT NULL,
	city VARCHAR(50) NOT NULL,
	location VARCHAR(255) NOT NULL,
	phone VARCHAR(20) NOT NULL,
	CONSTRAINT "cinemaPK" PRIMARY KEY(cinema_id),
	CONSTRAINT "cinemaLocationUnique" UNIQUE(location)
);

CREATE TABLE hall(
	hall_id SERIAL,
	name VARCHAR(100) NOT NULL,
	capacity SMALLINT NOT NULL,
	cinema_id INTEGER NOT NULL,
	CONSTRAINT "hallPK" PRIMARY KEY(hall_id),
	CONSTRAINT "hallCinemaFK" FOREIGN KEY(cinema_id) REFERENCES cinema(cinema_id)
		ON DELETE CASCADE,
CONSTRAINT "hallCapacityCheck" CHECK (capacity > 0)
);

CREATE TABLE seat(
	seat_id SERIAL,
	row SMALLINT NOT NULL,
	number SMALLINT NOT NULL,
	type VARCHAR(50) NOT NULL,
	hall_id INTEGER NOT NULL,
	CONSTRAINT "seatPK" PRIMARY KEY(seat_id),
	CONSTRAINT "seatHallFK" FOREIGN KEY(hall_id) REFERENCES hall(hall_id)
		ON DELETE CASCADE,
	CONSTRAINT "seatUniqueHallIdRowNumber" UNIQUE(hall_id, row, number) 
);

CREATE TABLE rating(
	rating_id SERIAL,
	min_age SMALLINT NOT NULL,
	description TEXT NOT NULL,
	CONSTRAINT "ratingPK" PRIMARY KEY(rating_id),
	CONSTRAINT "ratingUniqueMinAge" UNIQUE(min_age)
);

CREATE TABLE movie(
	movie_id SERIAL,
	title VARCHAR(100) NOT NULL,
	release_date DATE,
	duration SMALLINT,
	language VARCHAR(50) NOT NULL,
	subtitles BOOLEAN NOT NULL DEFAULT(FALSE),
	poster_url TEXT,
	description TEXT NOT NULL DEFAULT('there is no description'),
	is_active BOOLEAN NOT NULL DEFAULT(FALSE),
	rating_id INTEGER NOT NULL,
	CONSTRAINT "moviePK" PRIMARY KEY(movie_id),
	CONSTRAINT "movieUniqueTitle" UNIQUE(title),
	CONSTRAINT "movieRatingFK" FOREIGN KEY(rating_id) REFERENCES rating(rating_id)
);

CREATE TABLE showtime(
	showtime_id SERIAL,
	start_time TIMESTAMP,
	end_time TIMESTAMP,
	format VARCHAR(50) NOT NULL,
	price NUMERIC(10, 2) NOT NULL,
	movie_id INTEGER NOT NULL,
	hall_id INTEGER NOT NULL,
	CONSTRAINT "showtimePK" PRIMARY KEY(showtime_id),
	CONSTRAINT "showtimeMovieFK" FOREIGN KEY(movie_id) REFERENCES movie(movie_id),
	CONSTRAINT "showtimeHallFK" FOREIGN KEY(hall_id) REFERENCES hall(hall_id)
);

CREATE TABLE genre(
	genre_id SERIAL,
	name VARCHAR(50) NOT NULL,
	description TEXT NOT NULL,
	CONSTRAINT "genrePK" PRIMARY KEY(genre_id),
	CONSTRAINT "genreUniqueName" UNIQUE(name)
);

CREATE TABLE movie_genre (
movie_genre_id SERIAL, 
movie_id INTEGER NOT NULL,
genre_id INTEGER NOT NULL,
CONSTRAINT "movie_genrePK" PRIMARY KEY(movie_genre_id),
CONSTRAINT "movie_genreMovieFK" FOREIGN KEY(movie_id) 
    REFERENCES movie(movie_id) ON DELETE CASCADE,
CONSTRAINT "movie_genreGenreFK" FOREIGN KEY(genre_id) 
    REFERENCES genre(genre_id) ON DELETE CASCADE,
CONSTRAINT "movie_genre_unique_pair" UNIQUE(movie_id, genre_id)
);
CREATE TABLE customer(
	customer_id SERIAL,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	email VARCHAR(100) UNIQUE,
	phone VARCHAR(25) UNIQUE,
	CONSTRAINT "customerPK" PRIMARY KEY(customer_id),
	CONSTRAINT "customerUniqueEmail" UNIQUE(email),
	CONSTRAINT "customerUniquePhone" UNIQUE(phone)
);

CREATE TABLE booking(
	booking_id SERIAL,
	booking_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	total_price NUMERIC(10, 2) NOT NULL,
	status VARCHAR(20) NOT NULL,
	customer_id INTEGER NOT NULL,
	showtime_id INTEGER NOT NULL,
	CONSTRAINT "bookingPK" PRIMARY KEY(booking_id),
	CONSTRAINT "bookingCustomerFK" FOREIGN KEY(customer_id) REFERENCES customer(customer_id),
	CONSTRAINT "bookingShowtimeFK" FOREIGN KEY(showtime_id) REFERENCES showtime(showtime_id),
	CONSTRAINT "bookingTotalPriceCheck" CHECK (total_price >= 0), 
CONSTRAINT "bookingStatusCheck" CHECK (status IN ('Confirmed', 'Pending', 'Cancelled'))
);

CREATE TABLE payment(
	payment_id SERIAL,
	method VARCHAR(25) NOT NULL,
	transaction_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	paid_price NUMERIC(10, 2) NOT NULL,
	status VARCHAR(25) NOT NULL,
	booking_id INTEGER NOT NULL,
	CONSTRAINT "paymentPK" PRIMARY KEY(payment_id),
	CONSTRAINT "paymentBookingFK" FOREIGN KEY(booking_id) REFERENCES booking(booking_id)
		ON DELETE CASCADE,
	CONSTRAINT "paymentUniqueBooking" UNIQUE(booking_id),
CONSTRAINT "paymentPaidPriceCheck" CHECK (paid_price >= 0), 
CONSTRAINT "paymentStatusCheck" CHECK (status IN ('Success', 'Failed', 'Refunded'))
);

CREATE TABLE ticket(
	ticket_id SERIAL,
	price NUMERIC(10, 2) NOT NULL,
	type VARCHAR(25) NOT NULL,
	is_used BOOLEAN NOT NULL DEFAULT(FALSE),
	booking_id INTEGER NOT NULL,
	seat_id INTEGER NOT NULL,
	showtime_id INTEGER NOT NULL,
	CONSTRAINT "ticketPK" PRIMARY KEY(ticket_id),
	CONSTRAINT "ticketBookingFK" FOREIGN KEY(booking_id) REFERENCES booking(booking_id)
		ON DELETE CASCADE,
	CONSTRAINT "ticketSeatFK" FOREIGN KEY(seat_id) REFERENCES seat(seat_id),
	CONSTRAINT "ticketShowtimeFK" FOREIGN KEY(showtime_id) REFERENCES showtime(showtime_id) 
		ON DELETE CASCADE,
	CONSTRAINT "ticketUniqueSeatShowtime" UNIQUE(seat_id, showtime_id),
CONSTRAINT "ticketPriceCheck" CHECK (price >= 0), 
CONSTRAINT "ticketTypeCheck" CHECK (type IN ('Adult', 'Student', 'Child', 'VIP'))
);

CREATE TABLE staff_member(
	staff_id SERIAL,
	first_name VARCHAR(50) NOT NULL,
	last_name VARCHAR(50) NOT NULL,
	role VARCHAR(50) NOT NULL,
	cinema_id INTEGER NOT NULL,
	manager_id INTEGER,
	CONSTRAINT "staff_memberPK" PRIMARY KEY(staff_id),
	CONSTRAINT "staff_memberCinemaFK" FOREIGN KEY(cinema_id) REFERENCES cinema(cinema_id),
	CONSTRAINT "staff_memberStaff_memberFK" FOREIGN KEY(manager_id) REFERENCES staff_member(staff_id)
);
