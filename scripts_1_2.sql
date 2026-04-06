/*
	1. Створення схеми та таблиць
*/

-- a
create schema LibraryManagement;

use LibraryManagement;

-- b
create table authors (
	author_id int auto_increment primary key,
    author_name varchar(255)
);

-- c
create table genres (
	genre_id int auto_increment primary key,
    genre_name varchar(255)
);

-- d
create table books (
	book_id int auto_increment primary key,
    title varchar(255),
    publication_year year,
    author_id int,
    genre_id int,
    foreign key (author_id) references authors(author_id),
    foreign key (genre_id) references genres(genre_id)
);

-- e
create table users (
	user_id int auto_increment primary key,
    username varchar(255),
    email varchar(255)
);

-- f
create table borrowed_books (
	borrow_id int auto_increment primary key,
    book_id int,
    user_id int,
    borrow_date date,
    return_date date,
    foreign key (book_id) references books(book_id),
    foreign key (user_id) references users(user_id)
);


/*
 2. Заповнення таблиць даними
*/

INSERT INTO authors (author_name) VALUES
('Олег Шевченко'),
('Марія Бондаренко');

INSERT INTO genres (genre_name) VALUES
('Орнітологія'),
('Наукова фантастика');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES
('Сова, яка думала, що вона кіт', 2019, 1, 1),
('Чому папуги повторюють, але не розуміють', 2021, 2, 1);

INSERT INTO users (username, email) VALUES
('vasyl_kovalenko', 'vasyl@email.com'),
('oksana_petrenko', 'oksana@email.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES
(1, 1, '2024-01-15', '2024-02-01'),
(2, 2, '2024-03-10', NULL);

