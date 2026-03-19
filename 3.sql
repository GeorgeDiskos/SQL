/*12 - 3 - 2026*/

create database tmima_pliroforikis;
use tmima_pliroforikis;

create table student(
	am int,
    firstname varchar(50) not null,
    lastname varchar(50) not null,
    yearofstudy int not null,
    primary key(am)
);

insert into student values(150 , 'ΔΗΜΗΤΡΙΟΣ' , 'ΠΑΠΑΔΟΠΟΥΛΟΣ' , 1);
insert into student values(220 , 'ΑΝΤΩΝΙΟΣ' , 'ΑΝΤΩΝΙΑΔΗΣ' , 1);
insert into student values(223 , 'ΝΙΚΟΛΑΟΣ' , 'ΓΕΩΡΓΙΑΔΗΣ' , 2);
insert into student values(101 , 'ΑΛΕΞΑΝΔΡΑ' , 'ΚΑΡΑΝΙΚΟΛΑ' , 2);
insert into student values(98 , 'ΚΑΤΕΡΙΝΑ' , 'ΜΑΥΡΟΜΑΤΗ' , 3);
insert into student values(111 , 'ΠΑΝΙΑ' , 'ΑΝΔΡΕΑΔΗ' , 1);

select *
from student;

select am,lastname
from student;

select firstname,lastname
from student
where yearofstudy = 3;

/*θα εμφανιστουν τα στοιχεια σπουδαστων με ονομα αντωνη η νικος*/
select *
from student
where firstname = 'ΑΝΤΩΝΙΟΣ' OR firstname = 'ΝΙΚΟΛΑΟΣ';

/*να εμφανιστουν ολα τα στοιχεια που ειναι πανω απο το δευτερο ετος*/
select *
from student
where yearofstudy >= 2;

/*ο παπαδοπουλος δεν ειναι στο 2ο ετος αρα δεν θα εμφανισει τιποτα*/
select *
from student
where lastname = 'ΠΑΠΑΔΟΠΟΥΛΟΣ' AND yearofstudy = 2;

/*ονοματα σπουδαστων που το επιθετο αρχιζει απο α και ειναι στο πρωτο ετος*/
select *
from student
where lastname LIKE 'Α%' and yearofstudy = 1;


create table professor(
	kk int,
	firstname varchar(50) not null,
    lastname varchar(50) not null,
    primary key(kk)
);

create table course(
	courseid int,
    coursetitle varchar(50) not null,
    kk int not null,/* ειναι ξενο κλειδι αρα πρεπει να το δηλωσω*/
    primary key(courseid),
    foreign key(kk) references professor(kk)
    on delete restrict
    on update cascade
);
	
/*οταν ενα atribute που ειναι primary key σε καποιον αλλο πινακα πρεπει να το δηλωσω foreign key στον καινουριο πινακα
 και ας ειναι και στον καινουριο primary key*/
create table exam(
	am int not null,
    courseid int not null,
    exam_date date not null,
    grade float not null,
    primary key(am,courseid,exam_date),
	foreign key(am) references student(am)
    on delete restrict
    on update cascade,
    foreign key(courseid) references course(courseid)
    on delete restrict
    on update cascade
);

create table requires(
	courseid_1 int,
    courseid_2 int,
    primary key(courseid_1, courseid_2),
	foreign key(courseid_1) references course(courseid)
    on delete restrict
    on update cascade,
	foreign key(courseid_2) references course(courseid)
    on delete restrict
    on update cascade
);

create table thelephone(
	am int,
    phone_number varchar(50) not null,
    primary key(phone_number)
);