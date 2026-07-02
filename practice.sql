create database XYZ;
use XYZ;
create table employee(
	id int primary key,
    name varchar(50),
    salary bigint(100)
);
insert into employee
(id, name, salary)
values
(1, "Adam", 40000),
(2, "Bob", 30000),
(3, "Casey", 25000);
select * from employee;

drop database XYZ;