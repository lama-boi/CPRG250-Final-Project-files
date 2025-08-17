--CPRG250 Final Project
--Protsahan Lama 
--00954223


--Creating all the tables as specified in the VOD business rules as well as the conceptual and logical designs.

CREATE TABLE Category_info(
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL
);

CREATE TABLE Subcategory_info(
    subcat_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL,
    subcat_name VARCHAR(255) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES Category_info(category_id) ON DELETE CASCADE
);

CREATE TABLE Director_info(
    director_id Serial PRIMARY KEY,
    direct_first_name varchar(100) NOT NULL,
    direct_last_name varchar(100) NOT NULL,
    direct_dob DATE,
    direct_email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Actor_info(
    actor_id SERIAL PRIMARY KEY,
    actor_first_name VARCHAR(100) NOT NULL,
    actor_last_name VARCHAR(100) NOT NULL,
    actor_dob DATE,
    actor_email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Advisory_info(
advisory_id SERIAL PRIMARY KEY,
advisory_name VARCHAR(50) NOT NULL UNIQUE,
short_desc VARCHAR(100) NOT NULL,
detailed_desc TEXT
);

CREATE TABLE Movie_info (
    movie_id SERIAL PRIMARY KEY,
    director_id INT NOT NULL,
    title VARCHAR(255) NOT NULL,
    duration INT,
    rating NUMERIC CHECK(rating >= 1 AND rating <= 5),
    sd_price NUMERIC CHECK (sd_price > 0),
    hd_price NUMERIC CHECK (hd_price > 0),
    is_new_release BOOLEAN NOT NULL DEFAULT FALSE,
    is_most_popular BOOLEAN NOT NULL DEFAULT FALSE,
    is_coming_soon BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (director_id) REFERENCES Director_info(director_id) ON DELETE CASCADE,
    CHECK (NOT (is_new_release = TRUE AND is_coming_soon = TRUE))
);

CREATE TABLE Actors_in_movies(
    movie_id INT NOT NULL,
    actor_id INT NOT NULL,
    PRIMARY KEY(movie_id, actor_id),
    FOREIGN KEY(movie_id) REFERENCES Movie_info(movie_id) ON DELETE CASCADE,
    FOREIGN KEY(actor_id) REFERENCES Actor_info(actor_id) ON DELETE CASCADE
);

CREATE TABLE Customer_info(
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    customer_email VARCHAR(100) NOT NULL UNIQUE,
    cc_info VARCHAR(19) NOT NULL CHECK (cc_info ~ '[0-9]{4}-[0-9]{4}-[0-9]{4}-[0-9]{4}$'),
    cc_type VARCHAR(2) NOT NULL CHECK (cc_type IN ('AX', 'MC', 'VS')),
    phone_number VARCHAR(12) NOT NULL CHECK (phone_number ~ '^[0-9]{3}-[0-9]{3}-[0-9]{4}$'),
    customer_address TEXT,
    postal_code VARCHAR(10) NOT NULL CHECK (postal_code ~ '^[A-Z][0-9][A-Z][0-9][A-Z][0-9]$'),
    city VARCHAR(100) NOT NULL DEFAULT 'Unknown'
);

CREATE TABLE Rental_info(
    rental_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    movie_id INT NOT NULL,
    rental_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    return_date TIMESTAMP,
    view_start_date TIMESTAMP,
    view_end_date TIMESTAMP,
    expiry_date TIMESTAMP,
    sd_price NUMERIC CHECK (sd_price>0),
    hd_price NUMERIC CHECK (hd_price>0),
    CHECK (return_date IS NULL OR return_date > rental_date),
    CHECK (view_start_date IS NULL OR view_start_date > rental_date),
    CHECK (view_end_date IS NULL OR view_end_date > view_start_date),
    FOREIGN KEY (customer_id) REFERENCES Customer_info(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (movie_id) REFERENCES Movie_info(movie_id) ON DELETE CASCADE
);

CREATE TABLE Wishlist(
    wishlist_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    movie_id INT NOT NULL,
    added_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES Customer_info(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (movie_id) REFERENCES Movie_info(movie_id) ON DELETE CASCADE
);

CREATE TABLE Movie_Category(
    movie_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY(movie_id, category_id),
    FOREIGN KEY(movie_id) REFERENCES Movie_info(movie_id) ON DELETE CASCADE,
    FOREIGN KEY(category_id) REFERENCES Category_info(category_id) ON DELETE CASCADE
);

CREATE TABLE Movie_Advisory(
    movie_id INT NOT NULL,
    advisory_id INT NOT NULL,
    PRIMARY KEY(movie_id, advisory_id),
    FOREIGN KEY(movie_id) REFERENCES Movie_info(movie_id) ON DELETE CASCADE,
    FOREIGN KEY(advisory_id) REFERENCES Advisory_info(advisory_id) ON DELETE CASCADE
);