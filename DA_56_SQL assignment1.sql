create database Employee;
use Employee;
-- Create commands
create table Departments (
department_id int primary key auto_increment,
department_name varchar(100));

create table location (
location_id int primary key auto_increment,
location varchar(30));

create table employees (
employee_id int primary key auto_increment,
employee_name varchar(50), 
gender enum('M','F'),
age int,
hire_date date,
designation varchar(100),
department_id int, 
foreign key (department_id) references Departments(department_id),	
location_id int,
foreign key (location_id) references location(location_id),
salary decimal(10,2));

-- Alter commands
alter table employees add email varchar(50);
alter table employees modify designation varchar(200);
alter table employees drop column age;
alter table employees rename column hire_date to date_of_joining;

-- Rename command 
rename table Departments to Departments_info;
rename table location to locations;

-- truncate command
truncate table employees;
select* from employees;

drop table employees;
drop database employee;


create database Employee;
use Employee;

create table Departments (
department_id int primary key unique,
department_name varchar(100) unique not null);

create table location (
location_id int primary key unique auto_increment,
location varchar(30) unique not null);

create table employees (
employee_id int primary key unique,
employee_name varchar(50) not null, 
gender enum('M','F'),
age int check(age>=18),
hire_date date default(current_date),
designation varchar(100),
department_id int, 
foreign key (department_id) references Departments(department_id),	
location_id int,
foreign key (location_id) references location(location_id),
salary decimal(10,2));






