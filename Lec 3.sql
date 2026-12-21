create database It_Vedant;

use It_Vedant;

-- creating parent table
create table courses (
course_id int primary key auto_increment,
course_name varchar(50) not null,
duration varchar(50) not null,
fees decimal(10,2) not null
);
select * from courses ;
describe courses;
insert into courses (
course_name, duration, fees)
values ("DSDA", "6 month", 90000.00),
("Full stack", "8 month",100000.00);

delete from courses 
where course_id in (1,3,4,5);

truncate courses;


create table students (
student_id int primary key auto_increment,
student_name varchar(50) not null,
email varchar(50) unique not null,
mobile varchar(50) not null,
city varchar(50) not null,
course_id int not null
)
