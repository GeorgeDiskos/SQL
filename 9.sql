create database sinergeio02;

use sinergeio02;
 
CREATE TABLE pelates (

id int,

Onoma varchar(20),

Epitheto varchar(20),

TAUTOTITA varchar(10),

phone bigint,

ilikia int,

adress varchar(20),

tk varchar(5),

PRIMARY KEY (id)

);
 
select *

from pelates;

CREATE TABLE car (

pinakides varchar(10),

kpelatii int,

marka varchar(20),

modelo varchar(20),

year int,

PRIMARY KEY (pinakides, kpelatii),

FOREIGN KEY (kpelatii) REFERENCES pelates(id)

);
 
select *

from car;

CREATE TABLE ergasies (

Kergasias int,

kpelatii int,

imerominia date,

perigrafi varchar(50),

poso int,

fix_id int,

plirwthike enum("nai", "oxi"),

PRIMARY KEY (fix_id, kpelatii),

FOREIGN KEY (kpelatii) REFERENCES pelates(id)

);
 
select *

from ergasies;

INSERT INTO pelates VALUES (1, "ANDREAS", "PAPAS", "AA55555", 6973650890, 21, "EGNATIAS 10", 54645);

INSERT INTO pelates VALUES (2, "MARIA", "PAPAKOSTA", "GG54321", 6945667812, 28, "ERMOU 5", 54640);

INSERT INTO pelates VALUES (3, "GIORGOS", "XRISTOU", "MM888888", 6945676877, 42, "MITROPOLEWS 23", 54100);

INSERT INTO pelates VALUES (4, "KWSTAS", "XATZIS", "MA992211", 6973158545, 23, "VENIZELOU 5", 52100);

INSERT INTO pelates VALUES (5, "GIANNA", "ANAGNWSTOU", "AB12456", 6978987654, 30, "MARTIOU 25", 52200);

INSERT INTO car VALUES("NIA1232", 1, "BMW", "2018", 2018);

INSERT INTO car VALUES ("MOA8788", 2, "Ford", "Focus", 2004);

INSERT INTO car VALUES ("HMA7244", 3, "Skoda", "2014", 2014);

INSERT INTO car VALUES ("KTA3630", 4, "Toyta", "Alfa", 2012);

INSERT INTO car VALUES ("IKA5523", 5, "Pegeot", "3008", 2021);

INSERT INTO ergasies VALUES (1, 3, "2023-01-30", "MEGALO SERVICE", 500, 101, "nai");

INSERT INTO ergasies VALUES (2, 1, "2023-04-28", "ALLAGI LADIWN", 75, 102, "oxi");

INSERT INTO ergasies VALUES (3, 5, "2023-02-02", "FRENA", 160, 103, "nai");

INSERT INTO ergasies VALUES (4, 2, "2023-01-10", "MIKRO SERVICE", 200, 104, "oxi");


select pelates.Onoma,pelates.Epitheto,ergasies.poso
from pelates join ergasies on
pelates.id=ergates.kpelati
where plirwthike='oxi';
 