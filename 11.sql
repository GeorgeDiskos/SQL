create database infotech;

use infotech;
 
/*-- Πίνακας προϊόντων*/

CREATE TABLE products (

product_id INT AUTO_INCREMENT PRIMARY KEY,

name VARCHAR(100),

category VARCHAR(50),

price DECIMAL(10, 2),

stock INT

);
 
/* Πίνακας προμηθευτών*/

CREATE TABLE suppliers (

supplier_id INT AUTO_INCREMENT PRIMARY KEY,

name VARCHAR(100),

phone VARCHAR(20),

email VARCHAR(100)

);
 
 
/*Πίνακας πωλήσεων*/

CREATE TABLE sales (

sale_id INT AUTO_INCREMENT PRIMARY KEY,

product_id INT,

quantity INT,

sale_date DATE,

supplier_id INT,

FOREIGN KEY (product_id) REFERENCES products(product_id),

FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)

);
 
/*Προϊόντα*/

INSERT INTO products (name, category, price, stock) VALUES

('Toner HP 12A', 'Toner', 45.50, 120),

('Μελάνι Canon PG-545', 'Μελάνι', 18.00, 80),

('Χαρτί Α4 80gr', 'Χαρτί', 5.20, 200),

('USB 32GB', 'Αποθήκευση', 9.90, 50),

('Πληκτρολόγιο USB', 'Περιφερειακά', 15.00, 30);
 
/*Προμηθευτές*/

INSERT INTO suppliers (name, phone, email) VALUES

('TechSupplies A.E.', '2101234567', 'info@techsupplies.gr'),

('InkWorld ΕΠΕ', '2107654321', 'sales@inkworld.gr');
 
/*Πωλήσεις*/

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES

(1, 5, '2025-05-10', 1),

(2, 10, '2025-05-11', 2),

(3, 50, '2025-05-12', 1),

(1, 3, '2025-05-13', 2),

(5, 1, '2025-05-13', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 1, '2025-06-16', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 1, '2025-08-16', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 10, '2025-06-16', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 10, '2025-05-10', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 10, '2025-05-10', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 10, '2025-05-10', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (4, 20, '2025-05-10', 2);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (4, 20, '2025-06-10', 2);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (5, 18, '2025-04-28', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (3, 16, '2025-04-03', 1);
 
 
INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (3, 16, '2026-04-28', 1);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (2, 16, '2026-04-28', 2);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (3, 16, '2026-04-29', 2);

INSERT INTO sales (product_id, quantity, sale_date, supplier_id) VALUES (3, 16, '2026-04-29', 1);
 
 
select *

from products;
 
select *

from suppliers;
 
select *

from sales;

/*1. Ποια προϊόντα έχουν απόθεμα μικρότερο από 100;*/
 
select *

from products

where stock<100;

/*2. Πόσες πωλήσεις έχουν καταγραφεί συνολικά;*/

select count(*)

from sales;
 
 
/* 3.Ποιο προϊόν έχει πουληθεί περισσότερο (βάσει ποσότητας);*/

select products.name,sum(sales.quantity)as sinoliko

from sales join products on sales.product_id=products.product_id

group by sales.product_id

order by sales.product_id desc

limit 1;
 
/*4. Ποιες πωλήσεις έγιναν από τον προμηθευτή "InkWorld ΕΠΕ";*/
 
select sales.*

from sales join suppliers on sales.supplier_id=suppliers.supplier_id

where suppliers.name='InkWorld ΕΠΕ';

/*5. Ποια είναι το συνολικά έσοδά από τις πωλήσεις;*/

select sum(sales.quantity*products.price)as sinolo

from sales join products on sales.product_id=products.product_id;
 
/*6.Ποια προϊόντα δεν έχουν πουληθεί καθόλου;*/

select *

from products

where product_id not in ( select product_id from sales);
 
select *

from products;
 
select *

from suppliers;
 
select *

from sales;
 
/*7.Ποιες είναι οι συνολικές πωλήσεις ανά κατηγορία;*/

select products.category,sum(sales.quantity)as sinolikes_pwliseis

from sales join products on sales.product_id=products.product_id

group by products.category;
 
 
/* 8. Ποια είναι η μέση τιμή πώλησης ανά κατηγορία προϊόντων;*/

select category,avg(price) as mesi_timi_pwlisis

from products

group by products.category;
 
/* 9.Ποιοι προμηθευτές έχουν συμμετάσχει σε πωλήσεις τον Μάιο 2025;*/

select distinct suppliers.name

from sales join suppliers on sales.supplier_id=suppliers.supplier_id

where month(sales.sale_date)=6 and year(sales.sale_date)=2025;
 
/*10. Ποια προϊόντα έχουν τιμή μεγαλύτερη από τον μέσο όρο όλων των προϊόντων;*/

select *

from products

where price>(select avg(price) from products);
 
select *

from products;
 
select *

from suppliers;
 
select *

from sales;
 
/*12. Ποιο προϊόν έχει το υψηλότερο ποσοστό πώλησης ως προς το απόθεμά του;*/

select products.name,sum(sales.quantity)/products.stock as pososto_pwlisis

from sales join products on sales.product_id=products.product_id

group by sales.product_id

order by pososto_pwlisis desc

limit 1;
 
 
/*13. Ποιο είναι το μέσο απόθεμα ανά κατηγορία;*/

select category,avg(stock) as mesos_oros_stock

from products

group by category;
 
 
/*14. Πωλήσεις ανά ημέρα, ταξινομημένες με φθίνουσα ταξινόμηση*/

select sale_date,count(*) as pwliseis

from sales

group by sale_date

order by pwliseis desc;
 
 
/*15. Ποια είναι η συνολική ποσότητα πωλήσεων ανά προμηθευτή;*/

select suppliers.name,sum(sales.quantity) as sinoliki_posotita

from sales join suppliers on sales.supplier_id=suppliers.supplier_id

group by suppliers.name;
 
 
/*16. Προϊόντα που έχουν πουληθεί περισσότερες από 2 φορές (επαναλαμβανόμενες πωλήσεις);*/

select products.name,count(*) as katametrisi_pwlisewn

from sales join products on sales.product_id=products.product_id

group by products.product_id

having katametrisi_pwlisewn>=2;
 
/*17. Ημερομηνία πρώτης πώλησης ανά προϊόν*/

select products.name,min(sales.sale_date) as prwti_pwlisi

from sales join products on sales.product_id=products.product_id

group by products.product_id;
 
/*18. Η συνολική αξία πωλήσεων ανά κατηγορία προϊόντος*/
 
select products.category,sum(products.price*sales.quantity) as sinolo_pwlisewn

from sales join products on sales.product_id=products.product_id

group by products.category;

select *

from products;
 
select *

from suppliers;
 
select *

from sales;

/*19. Πωλήσεις που έγιναν το τελευταίο 2ήμερο */

select *

from sales

where sale_date between date_sub(curdate(),interval 2 day) and curdate();

/*20. Ποιοι προμηθευτές έχουν email με κατάληξη ".gr";*/
 
select *

from suppliers

where email like '%.gr';
 
 
 
/*21. Όλες οι πωλήσεις με αξία > μέσης τιμής όλων των πωλήσεων*/
 
select sales.sale_id,products.name,sales.quantity,sales.quantity*products.price as timi_pwliseis

from sales join products on sales.product_id=products.product_id

where sales.quantity*products.price>(select avg(quantity*price) from sales join products on sales.product_id=products.product_id);

 /*22 προιον με περισσοτερα τεμαχια που εχουν μεινει*/
 select name
 from products
 order by stock desc
 limit 1;
 
 /*23 πωλησεις προιοντων κατω απο 10€*/
select sales.*,products.price
from sales join products on sales.product_id=products.product_id
where products.price <=10;

 /*24 προιοντα με συνολικες πωλησεις κατω των 50€*/
 select products.name,sum(sales.quantity*products.price)as total_sales
 from sales join products on sales.product_id = products.product_id
 group by products.product_id
 having total_sales < 50;
 

 