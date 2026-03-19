create database bookstore;
use bookstore;

create table books(
	book_id smallint primary key not null,
    title varchar(50) not null,
    publish_year int not null,
    edition int not null,
    pages int not null
);

insert into books values 
(1, 'ACCOUNT', 1993, 2, 273),
(2, 'GLOBAL WATER REPORT', 1994,1, 331),
(3, 'CARTOGRAPHY', 1996, 1, 594),
(4, 'EXPERT SYSTEMS', 1999, 1, 190);

create table writers (
    writer_id int primary key,
    full_name varchar(50),
    nationality varchar(50)
);

insert into writers values
(1, 'B. Hallbergd', 'Αγγλική'),
(2, 'Daniel T. Bobola', 'Ινδική'),
(3, 'Deam Scharf', 'Σουηδική'),
(4, 'Paul McFedries', 'Σκωτσέζικη'),
(5, 'J. Lozano', 'Ιταλική');

create table categories(
	category_id smallint primary key,
    categoty_name varchar(50)
);

insert into categories values
(1, 'Αστυνομικά'),
(2, 'Βιογραφίες'),
(3, 'Μουσική'),
(4, 'Οικονομία'),
(5, 'Πληροφορική');