-- Phase I

create database company_db;
use company_db;
show databases;
select database();

-- Phase 2
create table employees(id int primary key,name varchar(50),age int,gender varchar(10),department varchar(30),salary decimal(10,2),city varchar(30),joining_date date default(current_date()));
desc employees;
alter table employees add column email varchar(50);
alter table employees add column phone_number varchar(50);
alter table employees modify column name varchar(100);
alter table employees modify column id int auto_increment;
rename table employees to staff;
rename table staff to employees;

-- Phase 3
insert into employees(name,age,gender,department,salary,city,joining_date) values ("Arun",24,"Male","IT",45000,"chennai","2023-01-15"),
("Bala",26,"Male","HR",35000,"Banglore","2022-05-10"),("Divya",23,"Female","IT",50000,"Chennai","2024-02-20"),("Karthik",29,"Male","Sales","30000","Hyderabad","2021-08-12"),
("Priya",25,"Female","HR",40000,"Chennai","2023-06-18"),("Rahul",28,"Male","Finance",55000,"Mumbai","2020-11-25"),("Sneha",22,"Female","IT",28000,"Banglore","2025-01-05"),("Vijay",31,"Male","Sales",60000,"Chennai","2019-03-14"),
("Nithya",27,"Female","Finance",48000,"Hyderabad","2022-09-30"),("Manoj",24,"Male","IT",32000,"Mumbai","2024-07-22");
insert into employees values (11,"Malaya",70,"Male","HR",100000,"Delhi","1999-01-01","malaya@company.com","9XXXXXXXXXXX");
insert into employees values (12,"Arjun",24,"Male","Finance",30000,"Chandigarh","2025-12-16","arjun@mail.com","36254237XX"),
(13,"Tina",24,"Female","Finance",30000,"Chandigarh","2025-11-17","tinidi_tina@mail.com","45367326XX");

-- Phase 4
set sql_safe_updates=0;
update employees set salary=48000 where name="Arun";
update employees set department="IT" where name="Bala";
update employees set salary=salary+5000 where department="IT";
update employees set city="Chennai" where department="Sales";
update employees set email="priya@mail.com" where name="Priya";
delete from employees where id=14;
delete from employees e where e.salary<30000;
set sql_safe_updates=1;

-- Phase 5
select * from employees;
select name,salary from employees;
select name,department,city from employees;
select distinct department  from employees;
select * from employees limit 5;
select e.name from employees e;

-- Phase 6
select * from employees where salary>40000;
select * from employees where age<25;
select * from employees where department="IT";
select * from employees where salary>30000 and age<28;
select *  from employees where not department="IT";
select * from employees where name like "A%";
select * from employees where name like "%a";
select * from employees where joining_date>"2023-01-01";

-- Phase 7
select count(*) as total from employees;
select sum(salary) as total_salary from employees;
select avg(salary) from employees;
select max(salary) from employees;
select min(salary) from employees;
select count(*) from employees where city="Chennai";

-- Phase 8
select department,count(*) as total from employees group by department;
select department,avg(salary) as average from employees group by department;
select department,sum(salary) as total from employees group by department;
select department,max(salary) as maximum from employees group by department;
select department,min(salary) as minimum from employees group by department;

-- Phase 9
select department from employees group by department having count(*)>2; 
select department from employees group by department having avg(salary)>40000;
select department from employees group by department having sum(salary)>80000;

-- Phase 10
select * from employees order by salary;
select * from employees order by salary desc;
select * from employees order by name;
select department,name,salary from employees order by department asc,salary desc;

-- Phase 10
select name from employees where salary>30000 order by salary desc;
select department,count(*) from employees group by department having count(*)>2;
select department,avg(salary) from employees where salary>30000 group by department having avg(salary)>40000;
select city,sum(salary) as salary from employees group by city having sum(salary)>80000 order by salary desc; 
select department,count(*) as count,avg(salary) as average,sum(salary) as total from employees where age>23 group by department having average>35000 order by average desc;
