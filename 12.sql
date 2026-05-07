CREATE DATABASE MyTechStore;
USE MyTechStore;

-- Πίνακας Κατηγορίες
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- Πίνακας Προϊόντα
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    price DECIMAL(10,2),
    stock INT,
    cat_id INT,
    FOREIGN KEY (cat_id) REFERENCES Categories(category_id)
);

-- Πίνακας Πελάτες
CREATE TABLE Customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    city VARCHAR(50)
);

-- Πίνακας Παραγγελίες
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    order_date DATE,
    cust_id INT,
    prod_id INT,
    quantity INT,
    FOREIGN KEY (cust_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (prod_id) REFERENCES Products(product_id)
);

-- Εισαγωγή Δεδομένων
INSERT INTO Categories (category_name) VALUES ('Laptops'), ('Phones'), ('Accessories');

INSERT INTO Products (name, price, stock, cat_id) VALUES 
('MacBook Air', 1200.00, 5, 1),
('iPhone 15', 1000.00, 10, 2),
('Mouse Logitech', 25.50, 50, 3),
('Dell XPS', 1500.00, 3, 1),
('Samsung S23', 900.00, 8, 2);

INSERT INTO Customers (first_name, last_name, city) VALUES 
('Nikos', 'Papadopoulos', 'Athina'),
('Eleni', 'Georgiou', 'Patra'),
('Andreas', 'Fotiou', 'Thessaloniki');

INSERT INTO Orders (order_date, cust_id, prod_id, quantity) VALUES 
('2023-10-01', 1, 1, 1),
('2023-10-02', 2, 3, 2),
('2023-10-05', 1, 2, 1),
('2023-10-10', 3, 4, 1);


select name,price
from Products
order by price;

select *
from Products
where price > 500 and stock > 5;

select *
from Customers
where city = 'Athina';

select avg(price)
from Products;

select cat_id as 'id',sum(stock) as 'Total Stock'
from Products
group by cat_id;

select max(Orders.quantity*Products.price)as 'biggest price'
from Orders join Products on Orders.prod_id = Products.product_id;

select Products.name,Categories.category_name
from Products join Categories;

select Customers.last_name,Products.name,Orders.order_date
from Customers join Orders on Customers.customer_id = Orders.cust_id join Products on Orders.prod_id = Products.product_id;

select sum(Orders.quantity*Products.price)
from Orders join Products on Orders.prod_id = Products.product_id;

select Products.name
from Products join Orders on Products.product_id = Orders.prod_id
group by Products.name
having Orders.quantity > 1;

