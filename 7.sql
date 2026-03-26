create database pwlites26032026;
use pwlites26032026;
CREATE TABLE politis (
politis_id int NOT NULL,
name varchar(50) NOT NULL,
genethlia date NOT NULL
) ;
INSERT INTO politis VALUES
(1, 'maria', '1999-05-05'),
(2, 'kostas', '1999-08-15'),
(3, 'marilena', '1978-12-03'),
(4, 'giorgos', '1984-04-30'),
(5, 'anna', '1996-09-08');
 
CREATE TABLE proion (
proion_id int NOT NULL,
name varchar(50) NOT NULL,
timi int NOT NULL,
politis int NOT NULL
) ;
INSERT INTO proion VALUES
(1, 'laptop', 500, 1),
(2, 'pen', 2, 2),
(3, 'camera', 40, 1),
(4, 'keyboard', 20, 3),
(5, 'tablet', 180, 1),
(6, 'Adapter bluetooth', 30, 5),
(7, 'games', 30, 2),
(8, 'othoni', 500, 1),
(9, 'hard drive', 500, 1),
(10, 'cables', 500, 3),
(11, 'card reader', 500, 1),
(12, 'glasses', 500, 5),
(13, 'hub', 150, 2),
(14, 'mouse', 10, 4),
(15, 'monitor lcd', 50, 5),
(16, 'monitor', 80, 1),
(17, 'keyboard wireless', 70, 2),
(18, 'mouse wireless', 120, 3),
(19, 'touce screen', 590, 2),
(20, 'usb hub', 90, 3),
(21, 'microphone', 210, 4),
(22, 'forma olosomi gynaikeia', 49, 5),
(23, 'forma set andriki', 29, 5),
(24, 'shoes female type 2', 187, 5),
(25, 'shoes male type 1', 57, 2),
(26, 'shoes male type 2', 387, 1),
(27, 'tshirt type 4', 37, 1),
(28, 'tshirt type 3', 17, 1),
(29, 'jeans', 97, 2),
(30, 'jeans female blue', 189, 2),
(31, 'tshirt black', 11, 1),
(32, 'kolan pink', 24, 3),
(33, 'underware male black', 22, 3),
(34, 'Lord of the rings', 64, 1),
(35, 'bike', 159, 2),
(36, 'Fastcar', 12000, 3),
(37, 'Lord of the rings 2', 64, 1),
(38, 'bike144', 159, 2),
(39, 'hdmi', 102, 4),
(40, 'sunglasses', 64, 1),
(41, 'Bmw', 119, 2),
(42, 'micro sd', 100, 3),
(43, 'T-shirt', 64, 5),
(44, 'No one,book', 159, 5),
(45, 'Fastcar', 120, 5);

select *
from politis
where month(politis.genethlia) = 05;

select count(*)
from politis
where month(politis.genethlia) = 05;

select *
from politis
where day(politis.genethlia) <= 7;

select count(*)
from politis
where day(politis.genethlia) <= 7;

select *
from politis
where day(politis.genethlia) >= 23;

select *
from politis
where month(politis.genethlia) between 1 and 5;

select *
from politis
where month(politis.genethlia) between 9 and 12;

select name,genethlia
from politis
order by genethlia;

select name,genethlia
from politis
order by month(politis.genethlia),day(politis.genethlia);

select name
from politis
where genethlia= ( select max(genethlia) from politis);

select max(timi)
from proion;

select name
from proion
where timi= ( select max(timi) from proion);

