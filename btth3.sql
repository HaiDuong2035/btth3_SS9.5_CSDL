create database btth3;
use btth3;
create table customers (
	id int primary key auto_increment,
    full_name varchar(100) not null,
    phone varchar(12) not null,
    address varchar(200) not null,
    customer_type enum('Normal', 'VIP')
);
create table products (
	id int primary key auto_increment,
    product_name varchar(100) not null,
    category varchar(100) not null,
    price decimal(10, 2) not null check(price >= 0),
    stock int not null check(stock >= 0)
);
create table orders (
	id int primary key auto_increment,
    customer_id int,
    foreign key (customer_id) references customers (id),
    order_date date default(current_date()),
    status enum('completed', 'cancelled')
);
create table order_details (
	id int primary key auto_increment,
    order_id int,
    foreign key (order_id) references orders (id),
    product_id int,
    foreign key (product_id) references products (id),
    quantity int not null check(quantity > 0),
    total_price decimal(10, 2) not null check(total_price >= 0),
    unique (order_id, product_id)
);
insert customers (full_name, phone, address, customer_type) values
('Nguyen Van A', '0111111111', 'Hanoi', 'Normal'),
('Vu Hoang B', '0222222222', 'Hanoi', 'Normal'),
('Nguyen Thi C', '0333333333', 'Ho Chi Minh', 'Normal'),
('Nguyen Duc D', '0444444444', 'Ho Chi Minh', 'VIP'),
('Hoang Thi E', '0555555555', 'Hanoi', 'VIP'),
('Tran Van F', '0666666666', 'Ho Chi Minh', 'Normal'),
('Nguyen Thi G', '0777777777', 'Ho Chi Minh', 'Normal');
insert products (product_name, category, price, stock) values
('Cola', 'Nuoc giai khat', 10000, 9),
('Dorito', 'Snack', 30000, 8),
('Oishi', 'Snack', 5000, 7),
('Pesi', 'Nuoc giai khat', 10000, 6),
('Flesh Potato', 'Snack', 20000, 5),
('Mirida', 'Nuoc giai khat', 10000, 4),
('Hao Hao', 'Mi an lien', 3000, 3),
('Omachi', 'Mi an lien', 5000, 2),
('Monster', 'Nuoc giai khat', 30000, 1),
('3 Mien', 'Mi an lien', 4000, 0);
insert orders (customer_id, order_date, status) value
(1, '2000-01-01', 'cancelled'),
(2, '2000-01-02', 'completed'),
(3, '2000-01-03', 'completed'),
(4, '2000-01-04', 'completed'),
(5, '2000-01-05', 'completed');
insert order_details (order_id, product_id, quantity, total_price) values
(1, 1, 1, 10000),
(1, 2, 2, 60000),
(1, 3, 3, 15000),
(2, 2, 1, 30000),
(2, 1, 2, 20000),
(2, 4, 3, 30000),
(3, 1, 1, 10000),
(3, 5, 2, 40000),
(3, 6, 3, 30000),
(4, 1, 1, 10000),
(4, 7, 2, 6000),
(5, 8, 1, 5000);

select sum(total_price) as total_price
from order_details
where order_id in (
	select id
    from orders
    where status = 'completed'
);

select category, count(id), avg(price)
from products
group by category;

select c.full_name, sum(od.total_price)
from order_details od
inner join orders o on o.id = od.order_id
inner join customers c on c.id = o.customer_id
where o.status = 'completed'
group by c.id
having sum(od.total_price) >= 500000;