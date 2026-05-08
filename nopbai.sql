CREATE DATABASE BookStoreDB ;
USE BookStoreDB;

CREATE TABLE categories (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
	description VARCHAR(255)
);

CREATE TABLE books (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
	title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(15,2),
    category_id INT ,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE book_order (
	order_id INT PRIMARY KEY  AUTO_INCREMENT,
    customer_name VARCHAR(100)  NOT NULL ,
    book_id INT ,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date  DATE ,
    FOREIGN KEY (book_id)  REFERENCES  books(book_id) ON DELETE CASCADE
);

ALTER TABLE books
ADD COLUMN author_name VARCHAR(100) NOT NULL;

ALTER TABLE book_order 
MODIFY COLUMN customer_name VARCHAR(200);

ALTER TABLE book_order
ADD CONSTRAINT chk_delivery_date CHECK ( delivery_date >= order_date OR delivery_date IS NULL);


INSERT INTO categories 
VALUES
	(1,'IT & Tech','Sách lập trình'),
    (2,'Business','Sách kinh doanh'),
    (3,'Novel','Tiểu thuyết');

INSERT INTO books
VALUES 
	(1,'Clean Code',1,'2020-05-10',500000,1,'Robert C. Martin'),
    (2,'Đắc Nhân Tâm',0,'2018-08-20',150000,2,'Dale Carnegie'),
    (3,'JavaScript Nâng cao',1,'2023-01-15',350000,1,'Kyle Simpson'),
    (4,'Nhà Giả Kim',0,'2015-11-25',120000,3,'Paulo Coelho');

INSERT INTO book_order
VALUES 
	(101,'Nguyen Hai Nam',1,'2025-01-10','2025-01-15'),
    (102,'Tran Bao Ngoc',3,'2025-02-05','2025-02-10'),
    (103,'Le Hoang Yen',4,'2025-03-12',NULL);
    
UPDATE books
SET price = price + 50000 
WHERE category_id = 1;

SET SQL_SAFE_UPDATES = 0;
UPDATE book_order 
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

DELETE FROM book_order
WHERE order_date < '2025-02-01';
SET SQL_SAFE_UPDATES = 1 ;

SELECT title, author_name,
CASE
WHEN status = 1 THEN 'Còn hàng'
ELSE 'Hết hàng'
END AS status_name
FROM books;

SELECT UPPER(title) AS title_uppercase,
(YEAR(CURDATE()) - YEAR(publish_date)) AS years_since_publication
FROM books;

SELECT b.title, b.price, c.category_name
FROM books b
INNER JOIN categories c ON b.category_id = c.category_id;

SELECT * FROM books
ORDER BY price DESC
LIMIT 2;

SELECT c.category_name, COUNT(b.book_id) AS total_books
FROM categories c
JOIN books b ON c.category_id = b.category_id
GROUP BY c.category_name
HAVING COUNT(b.book_id) >= 2;

SELECT * FROM books
WHERE price > (SELECT AVG(price) FROM books);

SELECT * FROM books
WHERE book_id IN (SELECT DISTINCT book_id FROM book_order);

SELECT * FROM books b1
WHERE price = (
SELECT MAX(price)
FROM books b2
WHERE b2.category_id = b1.category_id
);