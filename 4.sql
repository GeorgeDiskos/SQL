create database shop1;
use shop1;
SELECT DAYNAME('2024-04-28');
SELECT dayofmonth('2026-03-19');
SELECT dayofweek('2026-03-19');
SELECT dayofyear('2026-03-19');

SELECT current_date();

create table table1 (
	id smallint primary key not null,
	firstname varchar(50) not null,
    lastname varchar(50) not null,
    department smallint,
    salary float,
    hire_date date
);

insert into table1 values
  (102,'nikhforos','diamantidis',6,1212,'2023-06-02'),
   (109,'maria','athanasiou',1,2600,'2023-01-26'),
   (153,'maria','alevizatou',6,1200,'2023-05-15'),
  (172,'xristos','vlassis',3,1050,'2024-02-04'),
  (189,'teo','aggelinas',1,900,'2024-03-18');

/*αθροισμα μισθων υπαλοιλων*/
select sum(salary)
from table1;

/*αθροισμα μισθων υπαλοιλων τμηματος 6*/
select sum(salary)
from table1
where department = 6;

/*mesow orow mosthwn tvn ypallhlvn*/
select avg(salary)
from table1;

/*μεσος ορος μισθων τμηματος 6*/
select avg(salary)
from table1 
where department = 6;

/*μικροτερος μισθος υπαλληλων*/
select min(salary)
from table1;

/*mikroterow misuow tmhmatow 1*/
select min(salary)
from table1
where department = 1;

/*μεγαλυτερος μισθος*/
select max(salary)
from table1;

/*max μισθος ανα τμημα*/
select max(salary)
from table1
where department = 1;

/*ημερομηνια της πιο προσφατης προσληψης*/
select max(hire_date)
from table1;

/*ποσοι υπαλληλοι εργαζονται στι τμημα 6*/
select count(*)
from table1
where department = 6;

/*ευρος μισθων τμηματος 1*/
select max(salary) - min(salary)
from table1
where department = 1;

/*ο μικροτερος μισθος ανα τμημα υπαλληλων*/
select min(salary),department
from table1
group by department;

/*αθροισμα μισθων ανα τμημα σε φθινουσα ταξινομιση ως προς αθροισμα μισθων*/
select sum(salary),department
from table1
group by department
order by sum(salary) desc;/*desc φθινουσα ταξινομιση*/
/*order by sum(salary) asc; αυξουσα ταξινομιση αλλα ειναι τdefault η αυξουσα ταξινομιση*/

/*αθροισμα μισθων 2023 ανα τμημα που προσληφθηκαν το 2023*/
select department,sum(salary)
from table1
where hire_date between '2023-01-01' and '2023-12-31'
group by department;

/*αθροισμα τψν μισθων των υαπλληλων ανα τμημα με φθινουσα ταξινομιση ως προς το αθροισμα μισθων*/
select department,sum(salary)
from table1
group by department
order by sum(salary);
