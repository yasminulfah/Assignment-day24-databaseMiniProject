-- membuat database distreaming
CREATE DATABASE distreaming_db;
USE distreaming_db;

-- konversi erd tabel users
CREATE TABLE users (
	user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(250) NOT NULL,
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DESC users;
-- insert record tabel
insert into users (username, email, password, registration_date)
values
('Yasmin', 'yasmin@gmail.com', 'hash_yasmin', '2025-09-17 11:56:00'),
('Ulfah', 'ulfah@gmail.com', 'hash_ulfah', '2025-10-17 11:07:00'),
('Fahmi', 'fahmi@gmail.com', 'hash_fahmi', '2025-08-19 11:56:00'),
('Faeza', 'faeza@gmail.com', 'hash_faeza', '2025-08-26 11:07:00'),
('Arsyad', 'arsyad@gmail.com', 'hash_arsyad', '2025-11-17 11:56:00'),
('Siti', 'siti@gmail.com', 'hash_siti', '2025-02-23 11:07:00'),
('Amir', 'amir@gmail.com', 'hash_amir', '2025-10-01 11:56:00'),
('Ikhwan', 'ikhwan@gmail.com', 'hash_ikhwan', '2025-06-01 11:07:00'),
('Marso', 'marsoh@gmail.com', 'hash_marso', '2025-01-02 11:56:00'),
('Lastrih', 'lastri@gmail.com', 'hash_lastri', '2025-03-28 11:07:00');
select * from users;

-- konversi erd tabel movies
CREATE TABLE movies (
	movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(250) NOT NULL,
    release_date DATE NOT NULL,
    runtime INT NOT NULL CHECK (runtime > 0),
    sinopsis TEXT,
    poster_url VARCHAR(250),
    language VARCHAR(50)
);
DESC movies;
-- insert record tabel
insert into movies (title, release_date, runtime, sinopsis, poster_url, language)
values
('Dear X', '2025-11-01', 90, 'Seorang gadis dengan masa lalu buruk yang sosiopat', 'poster1.png', 'Korea'),
('The Conjuring', '2016-10-17', 120, 'Sepasang paranormal yang menghadapi berbagai iblis', 'poster2.png', 'Inggris'),
('Barbie Love Ken', '2024-03-13', 100, 'Kisah cinta barbie dan ken yang romantis', 'poster3.png', 'English'),
('Dragon Ball', '2023-07-25', 60, 'Seorang anak laki-laki yang mencari 7 dragon ball agar bisa memenuhi keinginannya', 'poster4.png', 'Jepang'),
('Harry Potter', '1990-10-17', 90, 'Kisah anak yatim piatu yang bersekolah di akademi sihir', 'poster5.png', 'Inggris'),
('You Are My Glory', '2022-04-18', 45, 'Kisah cinta seorang artis dan gamers yang penuh lika-liku', 'poster6.png', 'Mandarin'),
('Dear Nathan', '2021-01-19', 125, 'Nathan dengan kehidupannya yang menarik dan kisah cintanya bersama salma', 'poster7.png', 'Indonesia'),
('Final Destination', '2018-06-01', 90, 'Sekelompok teman dengan satu orang yang bisa melihat masa depan', 'poster8.png', 'Inggris'),
('Sore My Love', '2025-08-20', 120, 'Seorang laki-laki yang didatangi oleh istri dari masa depannya', 'poster9.png', 'Indonesia'),
('20th Century Girl', '2020-01-26', 105, 'Kisah cinta remaja sma di abad 20 yang berakhir menyedihkan', 'poster10.png', 'Korea');
select * from movies;
-- execute pertama movie_id dimulai dari 11
-- jadi saya menjalankan syntax dibawah dan memasukkan ulang
delete from movies;
alter table movies auto_increment = 1;

-- konversi erd tabel actors
create table actors (
	actor_id int primary key auto_increment,
    first_name varchar(100) not null,
    last_name varchar(100),
    birth_date date,
    nationality varchar(50)
);
desc actors;
-- insert record tabel
insert into actors (first_name, last_name, birth_date, nationality)
values
('Kim', 'Yo Jung', '1999-09-22', 'Korea Selatan'),
('Dilraba', 'Dilmurat', '1991-10-17', 'China'),
('Jefri', 'Nichole', '1995-04-05', 'Indonesia'),
('Reza', 'Rahardian', '1989-01-01', 'Indonesia'),
('Cha', 'Eunwoo', '1997-10-11', 'Korea Selatan'),
('Ariana', 'Grande', '1992-12-25', 'Amerika Serikat'),
('Shawn', 'Mendez', '1998-03-03', 'Amerika Serikat'),
('Dylan', 'Wang', '1998-05-29', 'China'),
('Kimono', 'Kiyoshi', '1980-02-02', 'Jepang'),
('Leonardo', 'Caprio', '1973-09-24', 'Amerika Serikat');
select * from actors;
-- execute pertama actor_id dimulai dari 11
-- jadi saya menjalankan syntax dibawah dan memasukkan ulang
delete from actors;
alter table actors auto_increment = 1;

-- konversi erd tabel directors
create table directors (
	actor_id int primary key auto_increment,
    first_name varchar(100) not null,
    last_name varchar(100),
    birth_date date,
    nationality varchar(50)
);
desc directors;
-- ada typo
alter table directors
change column actor_id director_id int not null auto_increment;
-- insert record tabel
insert into directors (first_name, last_name, birth_date, nationality)
values
('Joko', 'Anwar', '1976-01-02', 'Indonesia'),
('Riri', 'Riza', '1970-02-23', 'Indonesia'),
('Zhang', 'Yimou', '1950-03-28', 'China'),
('Hayao', 'Miyazaki', '1941-05-17', 'Jepang'),
('Bong', 'Jon-hoo', '1969-06-01', 'Korea Selatan'),
('Park', 'Chan-wook', '1963-06-26', 'Korea Selatan'),
('Na', 'Hong-jin', '1974-08-19', 'Korea Selatan'),
('Christopher', 'Nolan', '1970-08-26', 'Amerika Serikat'),
('Steven', 'Spielberg', '1946-10-01', 'Amerika Serikat'),
('Quentin', 'Tarantino', '1963-10-17', 'Amerika Serikat');
select * from directors;

-- konversi erd tabel category
create table category (
	category_id int primary key auto_increment,
    category_name varchar(50) not null unique
);
desc category;
-- insert record tabel
insert into category (category_name)
values
('Action'),
('Adventure'),
('Comedy'),
('Drama'),
('Fantasy'),
('Horror'),
('Romance'),
('Science Fiction'),
('Thriller/Mystery'),
('Musical');
select * from category;

-- konversi erd tabel reviews
create table reviews (
	review_id int primary key auto_increment,
    user_id int not null,
    movie_id int not null,
    rating_value decimal(3, 1) check (rating_value between 0.0 and 10.0),
    review_text text,
    review_date timestamp default current_timestamp,
    
    foreign key (user_id) references users(user_id) on delete cascade,
    foreign key (movie_id) references movies(movie_id) on delete cascade,
    
    unique (user_id, movie_id)
);
desc reviews;
-- insert record tabel
insert into reviews (user_id, movie_id, rating_value, review_text)
values
(1, 1, 9.0, 'Film thriller korea pertama yang aku tonton dan itu sangat bagus!'),
(2, 2, 8.5, 'Serem tapi seruuuu'),
(3, 3, 7.5, 'Penampilan karakternya seperti barbie dan ken, tapi aku kurang suka hehe'),
(4, 4, 9.5, 'Menonton ini membuat saya teringat masa kecil dan filmya emang keren'),
(5, 5, 9.7, 'Tidak perlu dijelaskan semua orang tahu kalo harry potter itu bagus banget!'),
(6, 6, 9.9, 'No debat! Dilraba dan Yutu chemistrynya dapet banget'),
(7, 7, 7.0, 'Jalan ceritanya bagus, cuma pemilihan castnya kurang tepat menurutku ya'),
(8, 8, 8.8, 'Menegangkan sih!'),
(9, 9, 8.0, 'Hmm, gimana ya? Bagus, tapi gimana gitu gabisa dijelasin, hehe'),
(10, 10, 9.0, 'Kim Yoo Jung sama Byo woon Seok bikin nangis. Ini film bagus banget. Sayang cuma bentar');
select * from reviews;

-- konversi erd tabel  movie_actors
create table movie_actors (
	movie_id int not null,
    actor_id int not null,
    
    primary key (movie_id, actor_id),
    
    foreign key (movie_id) references movies(movie_id) on delete cascade,
    foreign key (actor_id) references actors(actor_id) on delete cascade
);
desc movie_actors;
-- insert record tabel
insert into movie_actors (movie_id, actor_id)
values
(1, 1),
(2, 10),
(3, 6),
(4, 9),
(5, 8),
(6, 2),
(7, 3),
(8, 7),
(9, 4),
(10, 5);
select * from movie_actors;

-- konversi erd tabel  movie_directors
create table movie_directors (
	movie_id int not null,
    director_id int not null,
    
    primary key (movie_id, director_id),
    
    foreign key (movie_id) references movies(movie_id) on delete cascade,
    foreign key (director_id) references directors(director_id) on delete cascade
);
desc movie_directors;
-- insert record tabel
insert into movie_directors (movie_id, director_id)
values
(1, 1),
(2, 10),
(3, 6),
(4, 9),
(5, 8),
(6, 2),
(7, 3),
(8, 7),
(9, 4),
(10, 5);
select * from movie_directors;

 -- konversi erd tabel  movie_category
create table movie_category (
	movie_id int not null,
    category_id int not null,
    
    primary key (movie_id, category_id),
    
    foreign key (movie_id) references movies(movie_id) on delete cascade,
    foreign key (category_id) references category(category_id) on delete cascade
);
desc movie_category;
-- insert record tabel
insert into movie_category (movie_id, category_id)
values
(1, 9),
(2, 6),
(3, 7),
(4, 5),
(5, 5),
(6, 7),
(7, 7),
(8, 9),
(9, 4),
(10, 7);
select * from movie_category;

-- soal-soal
-- 1. SQL Fundamentals
	-- a. Menampilkan seluruh film dari tabel Movies
		select * from movies;

	-- b. Menampilkan film dengan rating di atas 8.0
		select
			movies.title,
			ROUND(AVG(reviews.rating_value) ,1) as avg_rating
		from
			movies
		inner join
			reviews on movies.movie_id = reviews.movie_id
		group by
			movies.movie_id, movies.title
		having
			avg_rating > 8.0;

	-- c. Menampilkan 5 user pertama berdasarkan nama (A-Z)
		select
			username
		from
			users
		order by
			username asc
		limit 5;
    
	-- d. Menampilkan film yang judulnya mengandung kata 'Love'
		select
			title
		from
			movies
		where
			title like '%Love%';
    
	-- e. Menampilkan film yang rilis tahun tertentu (case: tahun 2025)
		select
			title,
			release_date
		from
			movies
		where
			year(release_date) = 2025;

-- 2. Agregate & Conditional Logic
	-- a. Menghitung total user yang terdaftar
		select count(*) from users;
	
    -- b. Menghitung jumlah film per kategori
		select
            category.category_name,
            COUNT(movie_category.movie_id) as total_film
		from
			category
		inner join
			movie_category on category.category_id = movie_category.category_id
		group by
			category.category_name
		order by
			total_film desc;
            
	-- c. Membuat kategori film berdasarkan rating
		select
			movies.title,
            ROUND(AVG(reviews.rating_value) ,1) as avg_rating,
            case
				when AVG(reviews.rating_value) >= 8.5 then 'Top Rated'
                when AVG(reviews.rating_value) >= 7.0 then 'Popular'
                else 'Regular'
			end as category_rating
		from 
			movies
		inner join
			reviews on movies.movie_id = reviews.movie_id
		group by
			movies.movie_id, movies.title
		order by
			avg_rating desc;
            
-- 3. Join Statements
	-- a. Menampilkan daftar film lengkap
		select
			movies.title as Movies_Title,
            movies.release_date as Release_Date,
            GROUP_CONCAT(category.category_name SEPARATOR ', ') as Category,
            ROUND(AVG(reviews.rating_value) ,1) as Rating 
		from
			movies
		inner join 
			movie_category on movies.movie_id = movie_category.movie_id
		inner join
			category on movie_category.category_id = category.category_id
		left join
			reviews on movies.movie_id = reviews.movie_id
		group by
			movies.movie_id, 
            movies.title, 
            movies.release_date
		order by
			Rating desc;
            
	-- b. Menampilkan kategori yang belum memiliki film sama sekali
			select 
				category.category_name
			from
				category
			left join
				movie_category on category.category_id = movie_category.category_id
			where
				movie_category.movie_id is null;
            
        