create database trial;

use trial;

create table car(
	id smallint auto_increment primary key,
	model_name varchar(50) not null,
    hp int not null,
    color varchar(50)
);

alter table car add column price float after hp;

select * 
from car;

insert into car values(1, "toyota", 1800, 17000 , "blue"), (2, "pegaut", 1300, 7000 , "silver");

select model_name,price 
from car;

select model_name,price
from car
where color = "blue";

select model_name, price
from car
where color like 's%';

insert into car values(3, "mazda", 1700, 35000 , "red"), (4, "nissan", 1400, 3500 , "black");

select sum(price)
from car
where hp > 1400;

select min(price),hp
from car
group by hp;

INSERT INTO car (model_name, hp, color) VALUES 
('Toyota Yaris', 116, 'White'),
('Toyota Yaris', 92, 'Black'),
('Audi A3', 150, 'Grey'),
('Audi A3', 110, 'White'),
('Fiat 500', 70, 'Red'),
('Fiat 500', 70, 'White'),
('Porsche 911', 450, 'Black'),
('Porsche 911', 385, 'Blue'),
('Ford Focus', 125, 'Blue'),
('Ford Focus', 150, 'Red');

UPDATE car SET price = 15000 WHERE id = 5;
UPDATE car SET price = 13500 WHERE id = 6;
UPDATE car SET price = 28000 WHERE id = 7;
UPDATE car SET price = 22000 WHERE id = 8;
UPDATE car SET price = 14000 WHERE id = 9;
UPDATE car SET price = 12500 WHERE id = 10;
UPDATE car SET price = 120000 WHERE id = 11;
UPDATE car SET price = 95000 WHERE id = 12;
UPDATE car SET price = 19000 WHERE id = 13;
UPDATE car SET price = 24000 WHERE id = 14;

