create database ktra;

use ktra;
-- tao bangg
create table categories(
	category_id int primary key AUTO_INCREMENT,
    category_name varchar(100) not null,
    description VARCHAR(255) 
);

create table book (
	book_id int PRIMARY key AUTO_INCREMENT,
    title varchar(150) not null,
    status int DEFAULT 1,
    publish_date date,
    price DECIMAL(10,2),
    category_id int 
);

create table book_order (
	order_id int PRIMARY key AUTO_INCREMENT,
    customer_name varchar(100) not null,
    book_id int,
    FOREIGN KEY (book_id) REFERENCES book(book_id) on DELETE CASCADE,
    order_date date DEFAULT (current_date()),
    delivery_date date 
);
-- thay doi cau truc cua bang
ALTER TABLE book
ADD author_name VARCHAR(100) NOT NULL;

ALTER TABLE book_order
MODIFY customer_name VARCHAR(200) NOT NULL;

ALTER TABLE book_order
ADD CONSTRAINT chk_delivery_date
CHECK (delivery_date >= order_date);

-- them du lieu mau
insert into categories (category_name, description)
values
('IT & TeTech','Sách lập trình'),
('Business','Sách kinh doanh'),
('Novel','Tiểu thuyết');

insert into book(title, status,publish_date,price,category_id,author_name)
values
('Clean Code',1,'2020-05-10',500000,1,'Robert C. Martin'),
('Đắc Nhân tâm',0,'2018-08-20',150000,2,'Dale Carnegie'),
('Javascript nâng cao',1,'2023-01-15',350000,1,'Kyle Simpson'),
('Nhà Giả Kim',0,'2015-11-25',120000,3,'Paulo Coelho');

insert into book_order(customer_name, book_id, order_date, delivery_date)
values
('Nguyen Hai Nam',1,'2025-01-10','2025-01-15'),
('Tran Bao Ngoc',3,'2025-02-05','2025-02-10'),
('Le Hoang Yen',4,'2025-03-12',null);

-- cap nhat
UPDATE book
SET price = price + 50000
WHERE category_id = 1;

UPDATE book_order
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

-- xoa
DELETE FROM book_order
WHERE order_date < '2025-02-01';


-- truy van du lieu
SELECT title, author_name,
    CASE 
        WHEN status = 1 THEN 'Còn hàng'
        WHEN status = 0 THEN 'Hết hàng'
    END AS status_name
FROM book;

-- viet hoa
SELECT 
    UPPER(title) AS title_upper,
    YEAR(CURDATE()) - YEAR(publish_date)
FROM book;

-- hien thi title, price va name cua sach
SELECT 
    b.title,
    b.price,
    c.category_name
FROM book b
INNER JOIN categories c 
ON b.category_id = c.category_id;

-- sap xep giam dan
SELECT *
FROM book
ORDER BY price DESC
LIMIT 2;

-- thong ke so luong sach, hien thi tu 2 cuon sach tro len 
SELECT 
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM categories c
INNER JOIN book b 
ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name
HAVING COUNT(b.book_id) >= 2;

-- tim sach co gia tri lon hon gia tri trung bijnh cua toan bo cua hangg
select title, price
from book
where price >(
	select avg(price)
    from book
);
-- phan nay em khong biet lam a


-- tim ra sach co gia cao nhat trong the loai cua no
SELECT 
    b1.book_id,
    b1.title,
    b1.price,
    b1.category_id
FROM book b1
WHERE b1.price = (
    SELECT MAX(b2.price)
    FROM book b2
    WHERE b2.category_id = b1.category_id
);