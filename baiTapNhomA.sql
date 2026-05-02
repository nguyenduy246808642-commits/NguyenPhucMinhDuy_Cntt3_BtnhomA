create database rikkei_store;
use rikkei_store;

create table users(
  user_id varchar(5) primary key,
  full_name varchar(100),
  email varchar(100),
  phone varchar(15),
  address varchar(255)
);

create table categories(
  category_id varchar(5) primary key,
  category_name varchar(100)
);

create table products(
  product_id varchar(5) primary key,
  product_name varchar(100),
  price decimal(10,2),
  stock int,
  category_id varchar(5),
  foreign key (category_id) references categories(category_id)
);

create table orders(
  order_id varchar(5) primary key,
  user_id varchar(5),
  order_date date,
  status enum('pending','paid','cancelled'),
  total_money decimal(10,2),
  shipping_address varchar(255),
  foreign key (user_id) references users(user_id)
);

create table order_details(
  order_detail_id varchar(5) primary key,
  order_id varchar(5),
  product_id varchar(5),
  quantity int,
  price decimal(10,2),
  foreign key (order_id) references orders(order_id),
  foreign key (product_id) references products(product_id)
);

insert into users values
('u01','duy','a@gmail.com','111','vp'),
('u02','binh','b@gmail.com','222','hn'),
('u03','chi','c@gmail.com','333','hcm'),
('u04','dung','d@gmail.com','444','dn'),
('u05','hai','e@gmail.com','555','hp');

insert into categories values
('c01','electronics'),
('c02','fashion');

insert into products values
('p01','toy',1000,10,'c01'),
('p02','laptop',2000,5,'c01'),
('p03','shirt',50,20,'c02'),
('p04','pants',70,15,'c02'),
('p05','tablet',1500,7,'c01');

insert into orders values
('o01','u01','2026-01-01','paid',2000,'hn'),
('o02','u02','2026-01-02','paid',1000,'hn'),
('o03','u01','2026-01-03','pending',500,'hn'),
('o04','u03','2026-01-04','paid',1500,'hcm'),
('o05','u04','2026-01-05','cancelled',0,'dn');

insert into order_details values
('od1','o01','p01',2,1000),
('od2','o02','p01',1,1000),
('od3','o03','p03',10,50),
('od4','o04','p05',1,1500),
('od5','o04','p03',5,50);

-- 1
select o.order_id, o.order_date, u.full_name, o.total_money
from orders o
inner join users u 
on o.user_id = u.user_id;

-- 2
select * 
from products p
inner join categories c on p.category_id = c.category_id
where c.category_name = 'electronics';

-- 3
select user_id, full_name, email 
from users;

-- 4
select sum(total_money) 
from orders;

-- 5
select p.product_id, p.product_name, sum(od.quantity) total_quantity
from order_details od
inner join products p on od.product_id = p.product_id
group by p.product_id;

-- 6
select product_id
from order_details
group by product_id
order by sum(quantity) desc
limit 1;

-- 7
select o.order_id, u.full_name, o.total_money, sum(od.quantity) total_items
from orders o
inner join users u on o.user_id = u.user_id
inner join order_details od on o.order_id = od.order_id
group by o.order_id;

-- 8
select *
from products
where product_id not in (
  select product_id from order_details
);

-- 9
select u.user_id, u.full_name, count(o.order_id) total_orders
from users u
inner join orders o on u.user_id = o.user_id
group by u.user_id;

-- 10
select *
from products
where price > (select avg(price) from products);

-- 12
select *
from orders
order by total_money desc
limit 1;

-- 14
select product_id, sum(quantity) total_quantity
from order_details
group by product_id
order by total_quantity desc, product_id asc
limit 3;