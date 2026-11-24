CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,--
    name_lastname VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) NOT NULL
);

CREATE TABLE products (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100) NOT NULL,
    category VARCHAR2(50) NOT NULL,
    price NUMBER(10) NOT NULL
);

CREATE TABLE sales (
    sale_id NUMBER PRIMARY KEY,-- αυτο ειναι το id που εχετε στον πινακα στην εκφωνηση το id της παραγκελιας
    customer_id NUMBER NOT NULL,
    product_id NUMBER NOT NULL,
    quantity NUMBER NOT NULL,-- αυτο που μπερδευομαι ειναι το οτι εχω στοιχεια για το stock? νομιζω οχι αυτα που εχω ειναι μονο αυτα που παραγκελνουν οχι η αποθηκη... αρα στο products δεν θελει στηλη stock....
    sales_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),-- αυτο ειναι το ονομα που φαινετε στον πινακα στην εκφωνηση
    sales_product FOREIGN KEY (product_id) REFERENCES products(product_id)-- αυτο ειναι η στηλη προιον που λεει το ονομα του
);


INSERT INTO customers (customer_id, name_lastname, email) VALUES (1, 'Νίκος Παππάς', 'nikos@mail.gr');
INSERT INTO customers (customer_id, name_lastname, email) VALUES (2, 'Μαρία Ιωάννου', 'maria@mail.gr');
INSERT INTO customers (customer_id, name_lastname, email) VALUES (3, 'Γιώργος Νικολάου', 'george@mail.gr');
INSERT INTO customers (customer_id, name_lastname, email) VALUES (4, 'Ελένη Δημητρίου', 'eleni@mail.gr');

INSERT INTO products (product_id, product_name, category, price) VALUES (1, 'Laptop', 'Computers', 850);
INSERT INTO products (product_id, product_name, category, price) VALUES (2, 'Mouse', 'Accessories', 25);
INSERT INTO products (product_id, product_name, category, price) VALUES (3, 'Keyboard', 'Accessories', 45);
INSERT INTO products (product_id, product_name, category, price) VALUES (4, 'Monitor', 'Screens', 200);
INSERT INTO products (product_id, product_name, category, price) VALUES (5, 'Smartphone', 'Mobile', 500);

INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (1, 1, 1, 1);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (2, 2, 2, 2);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (3, 1, 3, 1);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (4, 3, 1, 2);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (5, 2, 4, 1);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (6, 1, 2, 3);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (7, 3, 3, 2);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (8, 2, 1, 1);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (9, 4, 5, 2);
INSERT INTO sales (sale_id, customer_id, product_id, quantity) VALUES (10, 4, 2, 1);



SELECT 
    s.sale_id,
    c.full_name,
    c.email,
    p.product_name,
    p.category,
    p.price,
    s.quantity,
    (p.price * s.quantity) AS total_amount
FROM sales s
JOIN customers c ON s.customer_id = c.customer_id
JOIN products p ON s.product_id = p.product_id
ORDER BY s.sale_id;