use college_db;

select * from employees;
set sql_safe_updates=0; 
update employees set dept_name = "Medical" where dept_name is null ;

select dept_name,count(*) as total_employees from employees group by dept_name; -- having dept_name = "Engineering"

-- find employees count according to city
select city, count(*) as total_employees_count from employees group by city;

-- find average salary according to dept name
select dept_name, avg(salary) average_salary from employees group by dept_name;