Create database etaireia_ae;
Use etaireia_ae;
create table proxeirh_paraggelia(
kodpar int auto_increment,
onoma varchar(30),
eponimo varchar(40),
diefthinsi varchar(60),
polh varchar(30),
thl varchar(20),
proion varchar(20),
posotita_proiontos int,
timi float,
hmeromhnia date,
primary key (kodpar)
);
insert into proxeirh_paraggelia values(1,"Aggelos","Voros","Korinthou 200","Patra","2610-
9919890","Aporipantiko","2",25,"2020-10-18");
insert into proxeirh_paraggelia values(2,"Aggelos","Voros","Korinthou 200","Patra","2610-
9919890","Tetradio","5",3,"2020-10-18");
insert into proxeirh_paraggelia values(3,"Kostas","Perdiou","Athinon 6","Athina","210-
9919890","Thleorash","1",600,"2020-10-18");
insert into proxeirh_paraggelia values(4,"Kostas","Perdiou","Athinon 6","Athina","210-
9919890","Psomi","1",2,"2020-10-18");
insert into proxeirh_paraggelia values(5,"Giwrgos","Kalemis","Aratou 111","Patra","2610-
887960","Tetradio","2",3,"2020-10-10");
insert into proxeirh_paraggelia values(6,"Giwrgos","Kalemis","Aratou 111","Patra","2610-
887960","Thleorash","1",600,"2020-10-12");

/*1*ΝΑ ΒΡΕΙΤΕ ΤΗΝ ΜΕΓΙΣΤΗ ΤΙΜΗ ΤΟΥ ΠΡΟΪΟΝΤΟΣ ΚΑΙ ΝΑ ΤΗΝ ΑΠΟΘΗΚΕΥΣΕΤΕ ΣΕ ΜΙΑ ΣΤΗΛΗ ΠΟΥ ΘΑ ΟΝΟΜΑΖΕΤΕ ΜΕΓΙΣΤΗ ΤΙΜΗ*/
SELECT MAX(timi) AS "ΜΕΓΙΣΤΗ ΤΙΜΗ" 
FROM proxeirh_paraggelia;

/*2 ΝΑ ΒΡΕΙΤΕ ΤΗΝ ΜΕΣΗ ΤΙΜΗ ΤΟΥ ΠΡΟΪΟΝΤΟΣ ΚΑΙ ΝΑ ΤΗΝ ΑΠΟΘΗΚΕΥΣΕΤΕ ΣΕ ΜΙΑ ΣΤΗΛΗ ΠΟΥ ΘΑ ΟΝΟΜΑΖΕΤΕ ΜΕΣΗ ΤΙΜΗ*/
SELECT AVG(timi) AS "ΜΕΣΗ ΤΙΜΗ" 
FROM proxeirh_paraggelia;

/*3 ΝΑ ΒΡΕΙΤΕ ΤΟ ΠΛΗΘΟΣ ΤΩΝ ΠΑΡΑΓΓΕΛΙΩΝ ΠΟΥ ΕΧΟΥΝ ΓΙΝΕΙ ΣΥΝΟΛΙΚΑ ΑΙ ΝΑ ΤΗΝ ΑΠΟΘΗΚΕΥΣΕΤΕ ΣΕ ΜΙΑ ΣΤΗΛΗ ΠΟΥ ΘΑ ΟΝΟΜΑΖΕΤΕ ΠΛΗΘΟΣ ΠΑΡΑΓΓΕΛΙΩΝ*/
SELECT COUNT(*) AS "ΠΛΗΘΟΣ ΠΑΡΑΓΓΕΛΙΩΝ" 
FROM proxeirh_paraggelia;

/*4 ΝΑ ΒΡΕΙΤΕ ΤΟ ΠΛΗΘΟΣ ΤΩΝ ΠΑΡΑΓΓΕΛΙΩΝ ΠΟΥ ΕΧΟΥΝ ΓΙΝΕΙ ΣΥΝΟΛΙΚΑ ΓΙΑ ΚΑΘΕ ΗΜΕΡΟΜΗΝΙΑ ΚΑΙ ΝΑ ΤΟ ΑΠΟΘΗΚΕΥΕΙ ΣΕ ΜΙΑ ΣΤΗΛΗ ΠΟΥ ΘΑ ΟΝΟΜΑΖΕΤΑΙ ΠΑΡΑΓΓΕΛΙΕΣ ΕΜΦΑΝΙΖΟΝΤΑΣ ΣΕ ΔΙΠΛΑΝΗ ΣΤΗΛΗ ΚΑΙ ΤΗΝ ΗΜΕΡΟΜΗΝΙΑ ΣΤΗΝ ΟΠΟΙΑ ΑΝΑΦΕΡΕΤΑΙ ΤΟ ΣΥΝΟΛΟ ΤΩΝ ΠΑΡΑΓΓΕΛΙΩΝ*/
SELECT hmeromhnia, COUNT(*) AS "ΠΑΡΑΓΓΕΛΙΕΣ" 
FROM proxeirh_paraggelia 
GROUP BY hmeromhnia;

/*5 ΝΑ ΒΡΕΙΤΕ ΤΟ ΠΛΗΘΟΣ ΤΩΝ ΠΑΡΑΓΓΕΛΙΩΝ ΠΟΥ ΕΧΟΥΝ ΓΙΝΕΙ ΣΥΝΟΛΙΚΑ ΣΤΙΣ 18/10/2020 ΚΑΙ ΤΟ ΑΠΟΘΗΚΕΥΕΙ ΣΕ ΕΝΑΝ ΠΙΝΑΚΑ ΜΕ ΟΝΟΜΑ ΠΑΡΑΓΓΕΛΙΕΣ_18102020*/
CREATE TABLE ΠΑΡΑΓΓΕΛΙΕΣ_18102020 AS 
SELECT COUNT(*) AS "ΠΛΗΘΟΣ" 
FROM proxeirh_paraggelia 
WHERE hmeromhnia = '2020-10-18';

/*6 ΝΑ ΕΠΙΣΤΡΕΦΕΙ ΟΛΟΚΛΗΡΟ ΤΟΝ ΠΑΡΑΠΑΝΩ ΠΙΝΑΚΑ ΠΡΟΣΘΕΤΟΝΤΑΣ ΜΙΑ ΑΚΟΜΑ ΣΤΗΛΗ Η ΟΠΟΙΑ ΘΑ ΟΝΟΜΑΖΕΤΑΙ ΣΥΝΟΛΙΚΟ_ΚΟΣΤΟΣ ΚΑΙ ΘΑ ΠΕΡΙΕΧΕΙ ΤΟ ΣΥΝΟΛΙΚΟ ΠΟΣΟ ΠΟΥ ΘΑ ΠΡΕΠΕΙ ΝΑ ΠΛΗΡΩΣΕΙ Ο ΠΕΛΑΤΗΣ ΣΕ ΚΑΘΕ ΠΑΡΑΓΓΕΛΙΑ*/
SELECT *, (posotita_proiontos * timi) AS "ΣΥΝΟΛΙΚΟ_ΚΟΣΤΟΣ" 
FROM proxeirh_paraggelia;

/*7 ΜΕ ΔΕΔΟΜΕΝΟ ΟTΙ Η ΤΙΜΗ ΜΟΝΑΔΑΣ ΚΑΘΕ ΠΡΟΪΟΝΤΟΣ ΠΕΡΙΕΧΕΙ ΦΠΑ 19% ΤΡΟΠΟΠΟΙΗΣΤΕ ΤΟ ΠΡΟΗΓΟΥΜΕΝΟ ΕΡΩΤΗΜΑ ΩΣΤΕ ΝΑ ΠΡΟΣΘΕΤΕΙ ΑΚΟΜΑ ΜΙΑ ΣΤΗΛΗ ΜΕ ΟΝΟΜΑ ΣΥΝΟΛΙΚΟ ΦΠΑ ΠΟΥ ΘΑ ΠΕΡΙΕΧΕΙ ΤΟ ΜΕΡΟΣ ΕΚΕΙΝΟ ΑΠΟ ΤΟ ΣΥΝΟΛΙΚΟ ΚΟΣΤΟΣ ΠΟΥ ΑΝΤΙΣΤΟΙΧΕΙ ΣΤΟ ΦΠΑ.
ΣΥΜΒΟΥΛΗ: ΑΝ ΜΙΑ ΤΙΜΗ Χ ΠΕΡΙΕΧΕΙ ΦΠΑ 19% ΤΟΤΕ ΤΟ ΦΠΑ=Χ-Χ/1.19*/
SELECT *, 
       (posotita_proiontos * timi) AS "ΣΥΝΟΛΙΚΟ_ΚΟΣΤΟΣ",
       (posotita_proiontos * timi) - ((posotita_proiontos * timi) / 1.19) AS "ΣΥΝΟΛΙΚΟ ΦΠΑ"
FROM proxeirh_paraggelia;

/*8 ΝΑ ΓΙΝΕΙ ΕΡΩΤΗΜΑ ΤΟ ΟΠΟΙΟ ΒΡΙΣΚΕΙ ΤΗΝ ΣΥΝΟΛΙΚΗ ΠΟΣΟΤΗΤΑ ΤΕΤΡΑΔΙΩΝ ΠΟΥ ΕΧΟΥΝ ΠΑΡΑΓΓΕΛΘΕΙ ΚΑΙ ΝΑ ΤΗΝ ΑΠΟΘΗΚΕΥΕΙ ΣΕ ΜΙΑ ΣΤΗΛΗ ΠΟΥ ΘΑ ΟΝΟΜΑΖΕΤΑΙ ΣΥΝΟΛΙΚΑ ΤΕΤΡΑΔΙΑ*/
SELECT SUM(posotita_proiontos) AS "ΣΥΝΟΛΙΚΑ ΤΕΤΡΑΔΙΑ" 
FROM proxeirh_paraggelia 
group by proion
having proion= 'Tetradio';/*αντι για where βαζω having οταν εχω group by*/