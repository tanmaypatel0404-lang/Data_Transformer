
create database data_transformer;

use data_transformer;

create table customers (
    customerid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    registrationdate date
);

insert into customers values
(1, 'John', 'Doe', 'john.doe@gmail.com', '2022-03-15'),
(2, 'Jane', 'Smith', 'jane.smith@gmail.com', '2021-11-02');

create table orders (
    orderid int primary key,
    customerid int,
    orderdate date,
    totalamount decimal(10,2),
    foreign key (customerid) references customers(customerid)
);

insert into orders values
(101, 1, '2023-07-01', 150.50),
(102, 2, '2023-07-03', 200.75);

create table employees (
    employeeid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    department varchar(50),
    hiredate date,
    salary decimal(10,2)
);

insert into employees values
(1, 'Mark', 'Johnson', 'Sales', '2020-01-15', 50000.00),
(2, 'Susan', 'Lee', 'HR', '2021-03-20', 55000.00);

select *
from customers
inner join orders
on customers.customerid = orders.customerid;

select *
from customers
left join orders
on customers.customerid = orders.customerid;

select *
from customers
right join orders
on customers.customerid = orders.customerid;

select *
from customers
left join orders
on customers.customerid = orders.customerid
union
select *
from customers
right join orders
on customers.customerid = orders.customerid;

-- find customers who placed orders above average amount
select *
from customers
where customerid in (
    select customerid
    from orders
    where totalamount > (
        select avg(totalamount)
        from orders
    )
);

-- find employees with above average salary
select *
from employees
where salary > (
    select avg(salary)
    from employees
);

-- extract year and month from order date
select
orderid,
year(orderdate) as order_year,
month(orderdate) as order_month
from orders;

-- calculate difference between order date and current date
select
orderid,
orderdate,
datediff(curdate(), orderdate) as days_difference
from orders;

-- format order date
select
orderid,
date_format(orderdate, '%d-%m-%Y') as formatted_date
from orders;

-- concatenate first name and last name
select
concat(firstname, ' ', lastname) as fullname
from customers;

-- replace John with Jonathan

select
replace(firstname, 'John', 'Jonathan') as firstname
from customers;

-- convert first name to uppercase and last name to lowercase
select
upper(firstname) as firstname,
lower(lastname) as lastname
from employees;

-- remove extra spaces from email
select
trim(email) as email
from customers;

-- calculate running total of orders
select
orderid,
orderdate,
totalamount,
sum(totalamount) over (order by orderdate, orderid) as running_total
from orders;

-- rank orders based on total amount
select
orderid,
totalamount,
rank() over (order by totalamount desc) as order_rank
from orders;

-- assign discount based on total amount
select
orderid,
totalamount,
case
    when totalamount > 100 then '10% off'
    when totalamount > 50 then '5% off'
    else 'no discount'
end as discount
from orders;

-- categorize employee salaries
select
employeeid,
firstname,
salary,
case
    when salary > 50000 then 'high'
    when salary > 30000 then 'medium'
    else 'low'
end as salary_category
from employees;
