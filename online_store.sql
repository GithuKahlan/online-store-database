
/* online_store: made by Kahlan Sultan Al-Awzari */

use online_store;


create table customers
(
customer_id INT auto_increment primary key,
full_name VARCHAR(100) not null ,
email VARCHAR(100) not null Unique,
phone VARCHAR(20),
address VARCHAR(200),
username VARCHAR(100) not null unique,
password VARCHAR(20) not null
);


ALTER TABLE customers ADD UNIQUE (full_name);

create table reviews
(

review_id INT auto_increment primary key,
product_id INT not null,
customer_id INT not null,
rating smallint not null,
review_text VARCHAR(500),
review_date DATETIME not null default Current_TIMESTAMP,

constraint fk_reviews_product foreign key(product_id) references product_catalog(product_id),
constraint fk_reviews_customer foreign key(customer_id) references customers(customer_id)

);



create table product_categories
(

category_id INT auto_increment primary key,
category_name VARCHAR(100) not null Unique

);


create table product_catalog
(
product_id INT auto_increment primary key,
product_name VARCHAR(100) not null,
description VARCHAR(500),
price DECIMAL(10,2) not null,
quantity_in_stock INT not null,
category_id INT,

constraint fk_product_category foreign key (category_id) references product_categories(category_id)

);

create table product_images
(

image_id INT auto_increment primary key,
image_url VARCHAR(400) not null,
product_id INT not null,
image_order smallint not null default 1,

constraint fk_product_images_product foreign key(product_id) references product_catalog (product_id)

);

create table orders
(

order_id INT auto_increment primary key,
customer_id INT not null,
order_date DATETIME not null default CURRENT_TIMESTAMP,
total_amount decimal(10, 2) not null,
status smallint not null default 0, /*(for example, 0 = Pending / Placed, 1 = Paid, 2 = Shipped, 3 = Delivered*/

constraint fk_orders_customer foreign key(customer_id) references customers(customer_id)

);

create table order_items
(

order_id INT not null,
product_id INT not null,
quantity INT not null,
price decimal(10, 2) not null,
total_items_price DECIMAL(10, 2) not null, /*price × quantity*/

primary key (order_id, product_id),
constraint fk_order_items_order foreign key (order_id) references orders(order_id),
constraint fk_order_items_product foreign key (product_id) references product_catalog(product_id)

);


create table payments
(

payment_id INT auto_increment primary key,
order_id INT not null,
amount DECIMAL(10, 2) not null,
payment_method VARCHAR(50) not null,
transaction_date_ DATETIME not null default CURRENT_TIMESTAMP,

constraint fk_payments_order foreign key(order_id) references orders(order_id)
);




create table shippings
(
shipping_id INT auto_increment primary key,
order_id INT not null,
carried_name VARCHAR(100) not null,
tracking_number VARCHAR(50),
shipping_status smallint not null default 0,/*(for example, 0 = Preparing / Not yet shipped, 1 = In transit, 2 = Delivered*/
estimated_delivery_date DATETIME,
actual_delivery_date DATETIME,

constraint fk_shippings_order foreign key(order_id) references orders(order_id)

);




/*------------------------- Data Insetion for all 9 Tables--------------------------------------------------------------- */


/*Customers*/

INSERT INTO customers (full_name, email, phone, address, username, password) VALUES
('Kahlan Al-Awzari', 'kahlan.carter@example.com', '+491556655', '12 Osloar St Berlin', 'Al-Awzari', 'PassWord123!'),
('Khalid  Nasir', 'khalid@example.com', '+498826677', '88 Alexandar st Hamburg', 'Nasir', 'SecurePass99#'),
('Mohammed Alin', 'mohammed.l@example.com', '+4923278855', '45 Clausthal st', 'Mohammed', 'MyStorePass2026');



INSERT INTO product_categories (category_name) VALUES
('Electronics'),
('Clothing'),
('Home & Kitchen'),
('Books');



INSERT INTO product_catalog (product_name, description, price, quantity_in_stock, category_id) VALUES
('Wireless Headphones', 'Over-ear Bluetooth headphones with 30h battery life', 149.99, 25, 1),
('Classic Cotton Hoodie', 'Heavyweight fleece hoodie for everyday wear', 49.50, 40, 2),
('Steel German Press', '800ml insulated coffee press', 29.95, 30, 3),
('Database Systems Guide', 'Practical textbook on SQL and schema design', 39.00, 15, 4);



INSERT INTO product_images (image_url, product_id, image_order) VALUES
('https://example.com/images/headphones-1.jpg', 1, 1),
('https://example.com/images/books-2.jpg', 4, 2),
('https://example.com/images/hoodie-1.jpg', 2, 1),
('https://example.com/images/Germanpress-1.jpg', 3, 1);


INSERT INTO orders (customer_id, total_amount, status) VALUES
(1, 179.94, 1),
(2, 99.00, 2),
(3, 39.00, 0);



INSERT INTO order_items (order_id, product_id, quantity, price, total_items_price) VALUES
(1, 1, 1, 149.99, 149.99),
(1, 3, 1, 29.95, 29.95),
(2, 2, 2, 49.50, 99.00), /* the total price is quantity * product price */
(3, 4, 1, 39.00, 39.00);



INSERT INTO payments (order_id, amount, payment_method) VALUES
(1, 179.94, 'Credit Card'),
(2, 99.00, 'PayPal');



INSERT INTO shippings (order_id, carried_name, tracking_number, shipping_status, estimated_delivery_date, actual_delivery_date) VALUES
(1, 'DHL Germany', 'DHL-DE-100451', 0, '2026-12-06 14:00:00', NULL),
(2, 'Hermes Germany', 'HRM-DE-998210', 1, '2026-12-04 12:00:00', NULL);



INSERT INTO reviews (product_id, customer_id, rating, review_text) VALUES
(1, 1, 5, 'Great sound quality.'),
(2, 2, 4, 'Warm, soft cotton hoodie.'),
(3, 1, 5, 'Keeps coffee hot for hours.');


/*----------------------------------------------Indexing-----------------------------------------------------*/

-- Speed up product searches by name
CREATE INDEX idx_product_catalog_name ON product_catalog (product_name);

-- Speed up order lookups by customer and order date
CREATE INDEX idx_orders_customer_date ON orders (customer_id, order_date);












/*--------------------------------------------Quaries-----------------------------------------------*/


/*customers*/

UPDATE customers
SET email = 'kahlan.awzari@example.com'
WHERE customer_id = 1;

SELECT customer_id, full_name, email, address
FROM customers
WHERE customer_id = 1;

select * from product_categories order by category_id; 


/*product_catalog*/


SELECT product_id, product_name, price, quantity_in_stock
FROM product_catalog
WHERE price < 100.00 AND quantity_in_stock > 0
ORDER BY price;

-- Reduce stock when 2 units of Classic Cotton Hoodie (product_id = 2) are ordered
UPDATE product_catalog
SET quantity_in_stock = quantity_in_stock - 2
WHERE product_id = 2 AND quantity_in_stock >= 2;


SELECT product_id, product_name, quantity_in_stock FROM product_catalog WHERE product_id = 2;

/*product_images*/



DELETE FROM product_images
WHERE image_id = 2;

select * from product_images order by image_id;


/*orders*/


select * from orders order by order_id;


/*order_items*/


select * from order_items order by order_id , product_id;
 

/*payments*/


select * from payments order by payment_id;

/*shippings*/

-- Update shipping status to In Transit (1) for Order 1
UPDATE shippings
SET shipping_status = 1
WHERE order_id = 1;

SELECT shipping_id, order_id, carried_name, shipping_status FROM shippings WHERE order_id = 1;

/*reviews*/

select * from reviews order by review_id;




/*-----------------------Aggregations & Multi-Table Queries------------------------------------------------*/



-- Total spent and number of orders per customer who placed orders

SELECT
    c.customer_id,
    c.full_name,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.full_name
ORDER BY total_spent DESC;




-- Average rating and review count per reviewed product

SELECT
    p.product_id,
    p.product_name,
    COUNT(r.review_id) AS review_count,
    AVG(r.rating) AS avg_rating
FROM product_catalog p
JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
ORDER BY avg_rating DESC;



-- Full order details: customer, order status, product, quantity, and carrier

SELECT
    c.full_name,
    c.address,
    o.order_id,
    o.status AS order_status,
    p.product_name,
    oi.quantity,
    oi.total_items_price,
    s.carried_name,
    s.tracking_number
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN product_catalog p ON oi.product_id = p.product_id
LEFT JOIN shippings s ON o.order_id = s.order_id
ORDER BY o.order_id, p.product_name;



/*I runt these altered quaries so each order is restricted to at most one payment and one shipping record*/

ALTER TABLE payments ADD UNIQUE (order_id);
ALTER TABLE shippings ADD UNIQUE (order_id);


