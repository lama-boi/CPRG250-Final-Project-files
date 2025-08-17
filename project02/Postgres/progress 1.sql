DROP TABLE IF EXISTS Wishlist, Rental_info, Movie_Actor, Movie_Advisory, Movie_Category, 
    Subcategory_info, Category_info, Actor_info, Director_info, Advisory_info, Customer_info, Movie_info CASCADE;

	CREATE TABLE Category_info(
		category_id SERIAL PRIMARY KEY,
		category_name VARCHAR(255) NOT NULL
	);

	CREATE TABLE Subcategory_info(
		subcat_id SERIAL PRIMARY KEY,
		FOREIGN KEY category_name INT NOT NULL,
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
		advisory VARCHAR(5) PRIMARY KEY,
		short_desc VARCHAR(100) NOT NULL,
		detailed_desc TEXT
	);

	CREATE TABLE Movie_info(
		movie_id SERIAL PRIMARY KEY,
		category_id INT NOT NULL,
		director_id INT NOT NULL,
		actor_id INT NOT NULL,
		advisory VARCHAR(5) NOT NULL,
		title VARCHAR(255) NOT NULL,
		duration INT,
		rating NUMERIC CHECK(rating >= 1 AND rating <=5)
		sd_price NUMERIC CHECK (sd_price>0)
		hd_price NUMERIC CHECK (hd_price>0)
		FOREIGN KEY (category_id) REFERENCES Category_info(category_id)
		FOREIGN KEY (director_id) REFERENCES Director_info(director_id)
		FOREIGN KEY (actor_id) REFERENCES Actor_info(actor_id)
		FOREIGN KEY (advisory) REFERENCES Advisory_info(advisory)
	);

	CREATE TABLE Actors_in_movies(
		movie_id INT NOT NULL,
		actor_id INT NOT NULL,
		PRIMARY KEY(movie_id, actor_id),
		FOREIGN KEY(movie_id) REFERENCES Movie_info(movie_id)
	)