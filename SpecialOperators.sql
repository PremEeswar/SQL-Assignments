create database specialOperators;
show databases;
use specialOperators;
create table employees( emp_id int,emp_name varchar(30),dept_name varchar(20),salary int,manage_id int,city varchar(20));
desc table employees;
INSERT INTO employees VALUES (101,'Ravi','IT',75000,NULL,'Hyderabad'),
							 (102,'Priya','HR',48000,101,'Chennai'), 
							 (103,'Arun','IT',62000,101,'Bangalore'), 
						     (104,'Sita','Sales',39000,102,'Hyderabad'),
							 (105,'Kiran','Sales',45000,102,'Pune'),
							 (106,'Meena','HR',55000,101,NULL),
							 (107,'Rahul','IT',30000,103,'Chennai'), 
							 (108,'Anjali','Finance',68000,NULL,'Mumbai');
select * from employees;
select * from employees where salary between 40000 and 60000;
select * from employees where salary not between 40000 and 60000;
select * from employees where city in ('Hyderabad', 'chennai');
select * from employees where dept_name not in('IT', 'HR');
select * from employees where emp_name like 'a%';
select * from employees where emp_name like '%a';
select * from employees where emp_name like'_i%';
select * from employees where emp_name like'_____';
select * from employees where manage_id is null;
select * from employees where city is not null;
SELECT emp_name FROM employees m
WHERE EXISTS (
    SELECT 1 FROM employees e
    WHERE e.manage_id = m.emp_id
);
SELECT emp_name FROM employees m
WHERE NOT EXISTS (
    SELECT 1 FROM employees e
    WHERE e.manage_id = m.emp_id
);
SELECT emp_name FROM employees
WHERE salary > ANY (
    SELECT salary FROM employees
    WHERE dept_name = 'Sales'
);
SELECT emp_name FROM employees
WHERE salary > ALL (
    SELECT salary FROM employees
    WHERE dept_name = 'HR'
);

