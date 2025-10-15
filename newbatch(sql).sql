create database newcandidates;
use newcandidates;
create table nc(
id INT,
name varchar(20),
salary float,
total_balance decimal(10,2)
);
insert into nc(id,name,salary) values (1.3,'Damya Shukla',45000.365478);
select * from nc;
-- use grras_db;
-- -- USE OF WHERE
-- create table grras(
-- id int
-- ); 

use newcandidates;
create table grras2345(
student_id int,
student_name varchar(20),
course_module varchar(20),
fees_paid bool
);
insert into grras2345(student_id,student_name,course_module,fees_paid) values (101,'abcd1','DS',True),(102,'abcd2','DA',False),(103,'abcd3','AIML',False),(104,'abcd4','Python',True);
select * from grras2345;
select * from grras2345 where fees_paid=true;
select student_name,fees_paid from grras2345 where fees_paid=false;
create table employees2(
emp_id int primary key,
emp_dept varchar(30),
emp_salary decimal(10,4),
emp_performance bool,
emp_joining_date date
);
insert into employees2(emp_id,emp_dept,emp_salary,emp_performance,emp_joining_date) values (1,'HR',75000.36578,true,'2025-10-05'),(2,'IT',85000.00045,true,'2022-01-11'),(3,'Software',65000,false,'2025-05-13');
select * from employees2;
select * from employees2 where emp_dept='HR';
select * from employees2 where emp_salary>70000;
select * from employees2 where emp_salary<75000;
select * from employees2 where emp_salary<=88000;
select * from employees2 where emp_salary>=75000;
select * from employees2 where emp_dept='HR' and emp_salary>72000;
select * from employees2 where emp_dept='HR' or emp_salary>82000;
select * from employees2 where emp_salary>45000 and emp_salary<70000;
select * from employees2;
select * from employees2 where emp_salary>45000 or emp_salary<70000;
select * from grras2345;
select * from grras2345 where student_name like 'a%';
select * from grras2345 where student_name like '%1';
select * from grras2345 where student_name like '%cd%';
use newcandidates;
create table names(
name varchar(20)
);
insert into names(name) values ('Damya'),('Shreya'),('Nishka'),('Krisha'),('Priyanka'),('aesha'),('aarti');
select * from names;
select * from names where name like 'n%';
-- Sql is a case-insensitive database
select * from names where name like '%A';
select * from names where name like '__m%';
select * from names where name like 'A%';
select * from names where name like '%e%';
select * from names where name like '___e%';
select count(*) as 'count_values' from names;
create table product(
product_id int primary key,
product_name varchar(25),
product_qty int,
product_price float
);
insert into product(product_id,product_name,product_qty,product_price) values (1,'Laptop',4,65000.3564),(2,'Phone',8,75000.336),(3,'airpods',11,15000),(4,'mouse',30,4500),(5,'headphones',16,6500);
select * from product;
-- Aggregation functions
select sum(product_qty) as 'total_qty' from product;
select max(product_price) as 'maximum_price' from product;
select min(product_price) as 'minimum_price' from product;
select max(product_name) as 'max_name' from product;
select min(product_name) as 'min_name' from product;
select avg(product_price) as 'avg_price' from product;
select sum(product_price*product_qty) as 'total_sales' from product;
use newcandidates;
create table xyz(
id int primary key auto_increment,
age int
);
insert into xyz(age) values (22),(21),(23);
select * from xyz;

create table salary(
id int primary key auto_increment,
salary_distribution int
);
insert into salary(salary_distribution) values (55000),(78000),(45000),(98000),(40000),(78500);
select * from salary;
select * from salary order by salary_distribution;
select * from salary order by salary_distribution desc;
-- sql is a structured database type. [comment example]
use newcandidates;
select * from salary group by salary_distribution;
select sum(salary_distribution) from salary group by salary_distribution;
select salary_distribution,sum(salary_distribution) from salary group by salary_distribution having sum(salary_distribution)>75000;
create table e(
e_id int primary key auto_increment,
e_name varchar(25),
e_age int,
e_dept varchar(25),
e_salary int
);
insert into e(e_name,e_age,e_dept,e_salary) values ('a1',22,'HR',55000),('a2',20,'Software',78000),('a3',28,'IT',100000),('a4',25,'Management',55000),('a5',29,'HR',65000),('a6',28,'IT',75000),('a7',27,'IT',65500);
select * from e;
select e_age,e_dept,sum(e_salary) as 'grouped_salary 30% increment' from e group by e_age,e_dept,e_salary having sum(e_salary)>65000;
select e_age,e_dept,sum(e_salary) as 'grouped_salary 25% increment' from e group by e_age,e_dept,e_salary having sum(e_salary)<=65000;
select e_age,e_dept from e order by e_age;
select e_age,e_dept from e order by e_age desc;


-- Perform task on order by, group by, aggregation functions(sum,min,max,avg,count), where clause, and like wildcard using customer data.

#limit and offset

use newcandidates;
select * from e;
select * from e limit 2;
select * from e limit 2 offset 2;
select * from e limit 3 offset 1;
select * from e limit 4;
select * from e limit 4 offset 2;
-- In, Between and Distinct
select * from e where e_salary between 50000 and 70000;
select * from e where e_dept in('hr' ,'management');
select * from e where e_dept between 'HR' and 'IT';
select * from e;
select distinct(e_dept) from e;
select distinct(e_age) from e;
select * from e;
select distinct(e_dept) from e;
select distinct(e_age) from e;

-- Built-in functions
select length('hello world') as 'len_of_a_word';  #length
select abs(-9999); #absolute
select round(4589.9998888,2);  #rounding off the value
select ceil(4589.9998888);  #round up the value
select floor(4589.9998888); #round down the value
select trim("        hello                             "); #removes extra space
select concat("hello","*","world") as 'merged word';  #merge/join the words
select char('AB'); #BLOB=Binary Language Object
-- select count(*) from e;
select e_age,e_salary,sum(e_salary) from e group by e_age,e_salary having sum(e_salary)>75000;

-- TASKS (14/10/25)
-- -Limit and offset on any table
-- -Apply in,between and distinct on the same table
-- -Built-In functions
-- -Order by
-- -group by

use newcandidates;
create table dummy(
id int primary key auto_increment,
salary int 
);
-- Update is utilized to make changes in an existing table by 
-- using set.
insert into dummy(salary) values (55000),(65000),(80000);
select * from dummy;
update dummy set salary=85000 where id=1;
select * from dummy;
update dummy set salary=-500 where id=2;
select * from dummy;
create table dummy1(
id int,
sales int
);
insert into dummy1(id,sales) values (1,55000),(2,65000),(3,80000);
update dummy1 set sales=53000 where id=1;
-- ACID properties in SQL
set autocommit=0;
create table transactions(
t_id int primary key auto_increment,
t_amt int
);
insert into transactions(t_amt) values (7000),(6000),(8800),(4000);
start transaction;
update transactions set t_amt=6500 where t_id=2;
select * from transactions;
rollback;
select * from transactions;
update transactions set t_amt=800 where t_id=3;
select * from transactions;
rollback;
select * from transactions;
commit;
update transactions set t_amt=800 where t_id=3;
select * from transactions;
rollback;

TASK(15/10/25):
-- -Update query on any table
-- -ACID properties, write theory in your own words
-- -ACID properties practical (commit & rollback)
-- -Order by, group by
