create database college_db;

use college_db;

CREATE TABLE employees (
  emp_id      INT           PRIMARY KEY AUTO_INCREMENT,
  first_name  VARCHAR(50)   NOT NULL,
  last_name   VARCHAR(50)   NOT NULL,
  age         INT           CHECK (age >= 18),
  salary      DECIMAL(10,2) NOT NULL,
  city        VARCHAR(50)   DEFAULT 'Mumbai'
);

show tables;
describe employees;
select * from employees;

alter table employees add column dept_name varchar(50);
alter table employees add column mobile_number varchar(15);
alter table employees add column email varchar(50);

INSERT INTO employees (first_name, last_name, dept_name, age, salary, city, email, mobile_number)
VALUES
  ('Rahul',   'Sharma',  'Engineering',  28, 75000.00, 'Mumbai',    'rahul@mail.com',   '9876543210'),
  ('Priya',   'Mehta',   'HR',           25, 45000.00, 'Delhi',     'priya@mail.com',   '9876543211'),
  ('Arjun',   'Verma',   'Engineering',  30, 90000.00, 'Bangalore', 'arjun@mail.com',   '9876543212'),
  ('Sneha',   'Patil',   'Finance',      27, 60000.00, 'Pune',      'sneha@mail.com',   '9876543213'),
  ('Rohit',   'Sharma',  'Marketing',    32, 55000.00, 'Mumbai',    'rohit@mail.com',   '9876543214'),
  ('Anjali',  'Singh',   'HR',           26, 48000.00, 'Delhi',     'anjali@mail.com',  '9876543215'),
  ('Vikram',  'Nair',    'Engineering',  35, 95000.00, 'Bangalore', 'vikram@mail.com',  '9876543216'),
  ('Pooja',   'Joshi',   'Finance',      29, 62000.00, 'Pune',      'pooja@mail.com',   '9876543217'),
  ('Karan',   'Gupta',   'Marketing',    31, 58000.00, 'Chennai',   'karan@mail.com',   '9876543218'),
  ('Divya',   'Reddy',   'Engineering',  24, 70000.00, 'Hyderabad', 'divya@mail.com',   '9876543219');
  
  -- filtering the data and finding it
  select * from employees where city = 'Bangalore';
  select * from employees where city != 'Mumbai';
  select * from employees where age > 25;
  select * from employees where salary >= 75000;
  
 SET SQL_SAFE_UPDATES=0;
 -- making specific values null in table
  update employees set dept_name = null where dept_name = 'HR';
  -- finding null value row
  select * from employees where dept_name is null;
  
  select * from employees limit 3; -- findind top 3
  
  -- finding rows with two conditons
  select * from employees where dept_name='Engineering' and city ='Mumbai';
   select * from employees where dept_name='Finance' or age > 25;
   
   -- logical operator
   select * from employees where city in ('Pune', 'Mumbai');
   select * from employees where city not in ('Mumbai', 'Delhi', 'Pune', 'Hyderabad');
   select * from employees where city not in ('Bangalore','Chennai','Hyderabad');
   select * from employees where age between 25 and 30;
   
   -- like operator
   select * from employees where first_name like 'A%';
   select * from employees where email like '%@mail.com';
   
   -- sorting
   select * from employees order by salary ;  -- it will show salary in ascending order
   select * from employees order by salary desc; -- it will show salary in descending order
   select * from employees order by salary desc limit 3;  -- top three
   select * from employees order by salary desc limit 1 offset 1; -- it will show second highest
   
   
   select first_name, salary,
   case
	when salary>=75000 then "High employee"
    when salary>=50000 then "Mid employee"
    else "Normal employee" end 
    as Employee_type
   from employees;