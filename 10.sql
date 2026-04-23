create database SKG02042026;

use SKG02042026;

create table Aeroplana(

KODAEROPLANOU varchar(5),

typos varchar(30),

theseis int,

etos int,

primary key (KODAEROPLANOU)

);

insert into Aeroplana values("DR400","ME ELIKES","50","2001");

insert into Aeroplana values("DR500","ME ELIKES","60","2002");

insert into Aeroplana values("DS200","ME ELIKES","50","2008");

insert into Aeroplana values("EA302","ME TOURBINES","400","2003");

insert into Aeroplana values("EF101","ME TOURBINES","300","1999");

insert into Aeroplana values("ES123","ME TOURBINES","200","2006");

insert into Aeroplana values("ES800","ME TOURBINES","800","2023");

create table Proorismoi(

KODAERODROMIOU varchar(3),

Polh varchar(50),

Xwra varchar(50),

primary key(KODAERODROMIOU)

);

insert into Proorismoi values("ALE","ALEXANDROUPOLI","GREECE");

insert into Proorismoi values("ATH","ATHENS","GREECE");

insert into Proorismoi values("SOF","SOFIA","BULGARIA");

insert into Proorismoi values("TIR","TIRANA","ALBANIA");

create table Diadromes(

KODDIADROMIS int auto_increment,

KodAeroplanou varchar(5),

KodAerodromiou varchar(3),

Hmera varchar(9),

Wra time,

primary key (KODDIADROMIS),

foreign key (KodAeroplanou)

references Aeroplana(KODAEROPLANOU)

on delete restrict

on update cascade,

foreign key (KodAerodromiou)

references Proorismoi(KODAERODROMIOU)

on delete restrict

on update cascade

);

insert into Diadromes values("1","DR400","ALE","MONDAY","08:30");

insert into Diadromes values("2","DR500","ALE","WEDNESDAY","14:30");

insert into Diadromes values("3","EA302","ATH","TUESDAY","14:30");

insert into Diadromes values("4","EF101","SOF","THURSDAY","18:00");

insert into Diadromes values("5","ES123","TIR","SUNDAY","20:30");

insert into Diadromes values("6","DR500","ATH","FRIDAY","10:00");

insert into Diadromes values("7","DS200","SOF","MONDAY","13:30");
 