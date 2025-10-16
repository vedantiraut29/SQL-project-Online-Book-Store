create table books(
book_id serial primary key,
title varchar(100),
author varchar(100),
genre varchar(50),
published_year int,
price numeric(10,2),
stock int
);
create table customers(
customer_id serial primary key,
name varchar(100),
email varchar(100),
phone varchar(15),
city varchar(50),
country varchar(150)
);
create table orders(
order_id serial primary key,
customer_id int references customers(customer_id),
book_id int references books(book_id),
order_date date,
quantity int,
total_amount numeric(10,2)
);
--import csv files
select * from books;
select * from customers;
select * from orders;

--1.retrieve all books in fiction genre:
select book_id,title,genre from books
where genre='Fiction';

--2.find books published after year 1950
select * from books
where published_year>1950;

--3.list all customers from canada
select * from  customers
where country='Canada';

--4.show orders placed on nov 2023:
select * from orders
where order_date between '2023-11-01'and '2023-11-30';

--5.retrieve total stock of books avliable
select sum(stock)as total_stocks
from books;

--6.find all details of most expensive book:
select * from books order by price desc limit 1;
 
 --7.show all customers who ordered more than 1 quantity of book
 select * from orders
 where quantity>1;

 --8.retrieve all orders where total amount exceeds $20:
 select * from orders
 where total_amount>20;

 --9.list all the genre avliable in books table:
 select  distinct genre from books;

 --10.find book with lowest stock:
 select * from books order by stock asc limit 1;

 --11.calculate total revenue generated from all orders:
 select sum(total_amount)as revenue_amount from orders;
 
 --Advanced questions
 --1.retreive total no. of books sold from each genre:
 select b.genre,sum(o.quantity)as total_book_sold
 from orders o
 join
 books b
 on o.book_id=b.book_id
 group by b.genre;

 --2.find average price of books in 'fantasy' genre
 select avg(price)as avg_price from books
 where genre='Fantasy';

--3.list customers who have placed at least 2 orders:
select customer_id,count(order_id)as order_count from orders
group by customer_id
having count(order_id)>=2;
--if we have to see the result with customer's name then
select o.customer_id,c.name,count(o.order_id)as order_count
from orders o
join
customers c
on o.customer_id=c.customer_id
group by  o.customer_id,c.name
having count(order_id)>=2;

--4.find most frequently ordered book:
select book_id,count(order_id)as order_count from orders
group by book_id
order by order_count desc limit 1;
--if we want to see result with book name then:
select o.book_id,b.title,count(o.order_id)as order_count
from orders o
join
books b
on o.book_id=b.book_id
group by o.book_id,b.title
order by order_count desc limit 1;


--5.show top3 most expensive book of fantasy genre:
select * from books
where genre='Fantasy'
order by price desc limit 3;

--6.retreive total_quantity of books sold by each author:
select b.author,sum(o.quantity)as total_book_sold 
from orders o
join 
books b
on o.book_id=b.book_id
group by b.author;

--7.list cities where customers who spent over $30 are located:
select  distinct c.city,o.total_amount 
from orders o
join
customers c
on o.customer_id=c.customer_id
where o.total_amount>30;

--8.find customers who spent most on orders:
select c.customer_id, c.name,sum(o.total_amount)as total_spent
from orders o
join
customers c
on o.customer_id=c.customer_id
group by c.customer_id,c.name
order by total_spent desc limit 1;

--9.calculate stock remaining after fulfilling all orders:
select b.book_id,b.title,b.stock,
b.stock-coalesce(sum(o.quantity),0) as remaining_quantity
from books b
left join 
orders o
on b.book_id=o.book_id
group by b.book_id;


