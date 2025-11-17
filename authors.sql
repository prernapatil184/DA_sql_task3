create table authors(
author_id serial primary key,
first_name varchar ,
last_name varchar,
date_of_birth date,
nationality varchar,
book_id int,
foreign key (book_id)references books (book_id)
)
select * from authors

insert into authors ( author_id,first_name, last_name, date_of_birth, nationality, book_id) 
values
(1, 'Alex', 'Michaelides', '1977-09-04', 'Cypriot', 1),
(2, 'Delia', 'Owens', '1949-04-04', 'American', 2),
(3, 'Matt', 'Haig', '1975-07-03', 'British', 3),
(4, 'Brit', 'Bennett', '1990-09-15', 'American', 4),
(5, 'Madeline', 'Miller', '1978-07-24', 'American', 5),
(6, 'Taylor', 'Jenkins Reid', '1983-12-20', 'American', 6),
(7, 'Andy', 'Weir', '1972-06-16', 'American', 7),
(8, 'Colleen', 'Hoover', '1979-12-11', 'American', 154),
(9, 'J.D.', 'Salinger', '1919-01-01', 'American', 166),
(10, 'Harper', 'Lee', '1926-04-28', 'American', 47),
(11, 'Agatha', 'Christie', '1890-09-15', 'British', 43),
(12, 'Stephen', 'King', '1947-09-21', 'American', 42),
(13, 'Jane', 'Austen', '1775-12-16', 'British', 44),
(14, 'George', 'Orwell', '1903-06-25', 'British', 45),
(15, 'F. Scott', 'Fitzgerald', '1896-09-24', 'American', 46),
(16, 'Toni', 'Morrison', '1931-02-18', 'American', 48),
(17, 'Gabriel', 'García Márquez', '1927-03-06', 'Colombian', 49),
(18, 'Margaret', 'Atwood', '1939-11-18', 'Canadian', 50),
(19, 'Zadie', 'Smith', '1975-10-25', 'British', 51),
(20, 'Haruki', 'Murakami', '1949-01-12', 'Japanese', 52),
(21, 'Kazuo', 'Ishiguro', '1954-11-08', 'British', 53),
(22, 'Chimamanda Ngozi', 'Adichie', '1977-09-15', 'Nigerian', 54),
(23, 'Ernest', 'Hemingway', '1899-07-21', 'American', 55),
(24, 'Virginia', 'Woolf', '1882-01-25', 'British', 56),
(25, 'Ray', 'Bradbury', '1920-08-22', 'American', 57),
(26, 'Paulo', 'Coelho', '1947-08-24', 'Brazilian', 58),
(27, 'Khaled', 'Hosseini', '1965-03-04', 'American', 59),
(28, 'Amy', 'Tan', '1952-02-19', 'American', 60),
(29, 'Neil', 'Gaiman', '1960-11-10', 'British', 61),
(30, 'J.R.R.', 'Tolkien', '1892-01-03', 'British', 62),
(31, 'Herman', 'Melville', '1819-08-01', 'American', 63),
(32, 'Doris', 'Lessing', '1919-10-22', 'British', 64),
(33, 'Chinua', 'Achebe', '1930-11-16', 'Nigerian', 65),
(34, 'Kurt', 'Vonnegut', '1922-11-11', 'American', 66),
(35, 'Milan', 'Kundera', '1929-04-01', 'Czech', 67);

