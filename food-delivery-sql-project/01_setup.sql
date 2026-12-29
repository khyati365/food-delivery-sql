CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30)
);

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(50),
    cuisine VARCHAR(30)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    restaurant_id INT REFERENCES restaurants(restaurant_id),
    order_date DATE,
    amount DECIMAL(10,2),
    status VARCHAR(15)
);

INSERT INTO customers VALUES
(1,'Aarav','Hyderabad'),(2,'Diya','Pune'),(3,'Kabir','Hyderabad'),
(4,'Meera','Bengaluru'),(5,'Rohan','Pune'),(6,'Sana','Bengaluru');

INSERT INTO restaurants VALUES
(1,'Biryani House','Hyderabadi'),(2,'Pizza Point','Italian'),
(3,'Dosa Corner','South Indian'),(4,'Wok Express','Chinese');

INSERT INTO orders VALUES
(101,1,1,'2026-01-05',450,'Delivered'),
(102,2,2,'2026-01-12',600,'Delivered'),
(103,3,1,'2026-01-20',520,'Cancelled'),
(104,4,3,'2026-01-25',220,'Delivered'),
(105,1,2,'2026-02-03',750,'Delivered'),
(106,5,4,'2026-02-10',380,'Delivered'),
(107,2,1,'2026-02-14',900,'Delivered'),
(108,3,3,'2026-02-22',180,'Delivered'),
(109,1,1,'2026-03-02',650,'Delivered'),
(110,4,4,'2026-03-09',420,'Cancelled'),
(111,5,2,'2026-03-15',550,'Delivered'),
(112,2,3,'2026-03-28',260,'Delivered');
