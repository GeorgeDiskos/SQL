Create database nautical260326;
Use nautical260326;

CREATE TABLE SAILORS (
sid INT PRIMARY KEY,
sname VARCHAR(50),
rating INT,
age FLOAT
);

CREATE TABLE BOATS (
bid INT PRIMARY KEY,
bname VARCHAR(50),
color VARCHAR(20)
);

CREATE TABLE RESERVES (
sid INT,
bid INT,
day DATE,
PRIMARY KEY (sid, bid, day),
FOREIGN KEY (sid) REFERENCES SAILORS(sid),
FOREIGN KEY (bid) REFERENCES BOATS(bid)
);

INSERT INTO SAILORS (sid, sname, rating, age) VALUES
(1, 'John Doe', 5, 25.5),
(2, 'Jane Smith', 3, 30.0),
(3, 'Alice Johnson', 4, 22.7),
(4, 'Bob Brown', 2, 35.1),
(5, 'Charlie Davis', 1, 28.8),
(6, 'Eve Wilson', 4, 29.0),
(7, 'Frank Miller', 5, 32.3),
(8, 'Grace Lee', 2, 27.4),
(9, 'Hank Thomas', 3, 26.6),
(10, 'Ivy Garcia', 4, 24.9);

INSERT INTO BOATS (bid, bname, color) VALUES
(1, 'Sea Breeze', 'Blue'),
(2, 'Ocean Explorer', 'Red'),
(3, 'Wave Rider', 'Green'),
(4, 'Sunset Cruiser', 'Yellow'),
(5, 'River Runner', 'White'),
(6, 'Coral Dream', 'Pink'),
(7, 'Nautical Star', 'Black'),
(8, 'Aquatic Adventure', 'Orange'),
(9, 'Marine Majesty', 'Purple'),
(10, 'Sailing Spirit', 'Red');

INSERT INTO RESERVES (sid, bid, day) VALUES
(1, 1, '2023-10-01'),
(1, 2, '2023-10-02'),
(2, 1, '2023-10-03'),
(3, 3, '2023-10-01'),
(4, 4, '2023-10-04'),
(5, 5, '2023-10-05'),
(6, 6, '2023-10-06'),
(7, 7, '2023-10-07'),
(8, 8, '2023-10-08'),
(9, 9, '2023-10-09');
