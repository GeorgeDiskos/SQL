create database hotel;
use hotel;

create table rooms(
	roomNumber smallint primary key,
    price int,
    roomType enum('1 bed' , '2 beds' , '3 beds' , '4 beds'),
    floor enum('1', '2', '3', '4', '5'),
    tv enum('yes', 'no'),
    ac enum('yes', 'no'),
    notes varchar(80)
);

insert into rooms values(1, 50, '2 beds', '1', 'yes', 'no', null),(2, 60, '2 beds', '2', 'yes', 'yes', 'Sea view');

create table customers(
	customerId int primary key,
    customerFirstName varchar(50) not null,
    customerLastName varchar(50) not null
);