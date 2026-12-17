DROP DATABASE IF EXISTS BaoCaoDoanhThu;
create database BaoCaoDoanhThu;
use BaoCaoDoanhThu;
create table customers(
customer_id int primary key auto_increment,
customer_name varchar (50) not null,
email varchar(100) not null,
phone varchar(15) not null,
address varchar(300) not null
);
insert into customers (customer_name, email, phone, address) values
('Nguyễn Văn An', 'an.nguyen@gmail.com', '0912345671', 'Hà Nội'),
('Trần Thị Bình', 'binh.tran@gmail.com', '0912345672', 'TP HCM'),
('Lê Hoàng Cường', 'cuong.le@gmail.com', '0912345673', 'Đà Nẵng'),
('Phạm Minh Dung', 'dung.pham@gmail.com', '0912345674', 'Hải Phòng'),
('Hoàng Thu Hà', 'ha.hoang@gmail.com', '0912345675', 'Cần Thơ');
create table products(
product_id int primary key auto_increment,
product_name varchar(50) not null,
price decimal(12,2) not null check (price>0),
stock int not null check (stock > 0)
);
insert into products(product_name, price, stock) values
('Chuột Logitech M185', 250000, 50),
('Bàn phím cơ DareU', 650000, 30),
('Tai nghe Sony WH-CH520', 1190000, 20),
('Màn hình Dell 24 inch', 5400000, 15),
('Ổ cứng SSD Samsung 500GB', 1450000, 25);

create table orders(
    order_id int primary key auto_increment,
    customer_id int,
    product_id int,
    quantity int not null check (quantity > 0),
    total_amount decimal(12, 2) not null check (total_amount > 0),
    status ENUM('Pending', 'Success', 'Cancel') default 'Pending',
    foreign key (customer_id) references customers(customer_id),
    foreign key (product_id) references products(product_id)
);
insert into orders(customer_id,product_id,quantity,total_amount,status) values
(1, 1, 2, 500000, 'Success'),
(1, 2, 1, 650000, 'Success'),
(1, 3, 1, 1190000, 'Pending'),
(1, 4, 1, 5400000, 'Success'),
(2, 1, 3, 750000, 'Success'),
(2, 5, 2, 2900000, 'Success'),
(2, 2, 1, 650000, 'Cancel'),
(2, 3, 2, 2380000, 'Success'),
(3, 4, 1, 5400000, 'Success'),
(3, 1, 4, 1000000, 'Pending'),
(3, 5, 1, 1450000, 'Success'),
(3, 2, 2, 1300000, 'Success'),
(4, 3, 1, 1190000, 'Success'),
(4, 1, 1, 250000, 'Cancel'),
(4, 5, 2, 2900000, 'Success'),
(4, 2, 3, 1950000, 'Pending'),
(5, 4, 2, 10800000, 'Success'),
(5, 3, 1, 1190000, 'Success'),
(5, 1, 5, 1250000, 'Success'),
(5, 5, 1, 1450000, 'Pending');

create view view_customer_spending as 
select 
c.customer_id,
c.customer_name,
count(o.order_id) as total_orders,
coalesce (sum(o.total_amount),0)as total_spent
from customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name;
SELECT * FROM view_customer_spending;





