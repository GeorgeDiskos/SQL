show databases;

create database thessaloniki;
drop database thessaloniki;-- delete this db

create database shop;
use shop;

create table synergates(
	onoma char(50),
    epitheto char(50)
);
    
describe synergates;

/*5 - 3 - 2026--------------------------------------------------*/

create table employee(
	id smallint not null auto_increment primary key,-- auto_increment = αυτοματη αριθμιση // μπορω να δηλωσω το primary key και στην μεταβλητη που θελω να ειναι αμεσως 
    /*το primary key δεν χρειαζεται not null γιατι ποτε δεν μπορει να ειναι κενο*/
    employeeName char(20) not null,-- not null  = να μην μπορει να μεινει κενο
    employeeLastName varchar(30) not null,
    address varchar(100),
    phoneNumber varchar(20),
    email varchar(50),
    department enum ('dioikish', 'polhseis' , 'logistirio' , 'loipo prosopiko') not null,-- στο enum παιρνει μονο τις τιμες που εχω στην παρενθεση σαν custom τυπος
    birthDate date
    /*primary key(id) τροπος για να δηλωσω primary key*/
);

alter table employee add column project set ('project a' , 'project b' , 'project c' , 'project d' , 'project e') after department;
/*προσθετω μια νεα γραμμη στον πινακα employee με τιμες μεσα στο συνολο που εβαλα και να ειναι μετα την γραμμη department*/

select *			/*για να δω ολα τα περιεχομενα*/
from employees;		/*του πινακα employee*/

/*προσθετω στο τελος την στηλη phoneNumber2 ειναι αλφαριθμιτικο μηκους 20 χαρακτηρων*/
alter table employee add column phoneNumber2 varchar(20);-- οταν θελω να προστεθει στο τελος δεν χρειαζεται να γραψω κατι για την θεση 

/*προσθετω στηλη age που θελω να μπει στην αρχη*/
alter table employee add column age int first;

/*διαγραφη στηλης*/
alter table employee drop column phoneNumber2;

/*Αλλαγη τυπου δεδομενων*/
alter table employee modify column email varchar(40);

/*θα προσθεσω την σητλη yearReqruitment(χρονος αριθμος τεσσαρων ψηφιων)*/
alter table employee add column yearReqruitment year;

/*μετονομασια πινακα*/
alter table employee rename to companyEmployees;

/*διαγραφη ολοκληρου του πινακα*/
drop table companyEmployees;

create table employees(
	id tinyint primary key,
    firstname varchar(30),
    lastname varchar(30),
    AFM char(9)
);

/*εισαγωγη δεδομενων στον πινακα*/
insert into employees values(1, 'george', 'diskos' , '123456789');
insert into employees values(2, 'maria' , 'eleutheriou' , '157948631');
insert into employees values(3, 'eleni' , 'nikou' , '678945013');

/*δευτερος τροπος εισαγωγης μπορω να βαζω πολλες εγγραφες σε μια γραμμη*/
insert into employees values(4, 'διμιτρισ', 'ααα' , '123456774'),(5, 'marios', 'bbb' , '123455894'),(6, 'anastaisis', 'ccc' , '663456774');

