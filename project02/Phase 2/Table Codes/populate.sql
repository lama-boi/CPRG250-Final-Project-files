--CPRG250 Final Project
--Protsahan Lama
--00954223

--Table Population Scripts

--Populating Advisory table
-- Populate the Advisory_info table with standard Alberta film ratings
INSERT INTO Advisory_info (advisory_name, short_desc, full_desc) VALUES
('G', 'General', 'Suitable for all ages.'),
('PG', 'Parental Guidance', 'Parental guidance is advised. Theme or content may be unsuitable for some viewers.'),
('14A', '14 Accompaniment', 'Persons under 14 years of age must be accompanied by an adult.'),
('18A', '18 Accompaniment', 'Persons under 18 years of age must be accompanied by an adult.'),
('R', 'Restricted', 'Admittance restricted to persons 18 years of age and over.');

--Populating Director table with unique 1000 rows
copy Director_info(direct_first_name, direct_last_name, direct_dob, direct_email)
FROM 'C:/cprg250s/data/director_info.csv'
DELIMITER ','
CSV HEADER;

--Populating Actor table with unique 1000 rows
copy Actor_info(actor_first_name, actor_last_name, actor_dob, actor_email)
FROM 'C:/cprg250s/data/Actor_info_1000.csv'
DELIMITER ','
CSV HEADER;

--Populating Movie table with unique 1000 rows
copy Movie_info(movie_id,director_id,title,duration,rating,sd_price,hd_price,is_new_release,is_most_popular,is_coming_soon)
FROM 'C:/cprg250s/data/Movie_info.csv'
DELIMITER ','
CSV HEADER;

--Populating Rental table with unique 1000 rows
copy Rental_info(rental_id,customer_id,movie_id,rental_date,return_date,view_start_date,view_end_date,expiry_date,sd_price,hd_price)
FROM 'C:/cprg250s/data/Rental_info.csv'
DELIMITER ','
CSV HEADER;

--Populating Customer table with unique 1000 rows
copy Customer_info(customer_id,first_name,last_name,customer_email,cc_info,cc_type,phone_number,customer_address,postal_code,city)
FROM 'C:/cprg250s/data/Customer_info.csv'
DELIMITER ','
CSV HEADER;

--Populating Wishlist table with unique 1000 rows
copy Wishlist(wishlist_id,customer_id,movie_id,added_date)
FROM 'C:/cprg250s/data/Wishlist.csv'
DELIMITER ','
CSV HEADER;

--Populating Movie_Category table with unique 1000 rows
copy Movie_Category(movie_id, category_id)
FROM 'C:/cprg250s/data/Movie_Category.csv'
DELIMITER ','
CSV HEADER;

--Populating Movie_Advisory table with unique 1000 rows
copy Movie_Advisory(movie_id, advisory_id)
FROM 'C:/cprg250s/data/Movie_Advisory.csv'
DELIMITER ','
CSV HEADER;

--populating Actors_in_movies table with unique 1000 rows
copy Actors_in_movies(movie_id, actor_id)
FROM 'C:/cprg250s/data/Actors_in_movies_multi.csv'
DELIMITER ','
CSV HEADER;

--Populating subcategory_info table with unique 1000 rows
copy Subcategory_info(subcat_id,category_id,subcat_name)
FROM 'C:/cprg250s/data/Subcategory_info.csv'
DELIMITER ','
CSV HEADER;

--Populating category_info table with unique 1000 rows
copy Category_info(category_id, category_name)
FROM 'C:/cprg250s/data/Category_info.csv'
DELIMITER ','
CSV HEADER;
