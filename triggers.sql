create database triggers;
use triggers;
show tables;
#before_insert table
create table customer(
	cust_id int,
    age int,
	name varchar(30)
);

delimiter //
create trigger age_verify
before insert on customer
for each row
if new.age < 0 then set new.age = 0;
end if; //

insert into customer
values 
(102,27,"James"),
(103,32,"Ben"),
(104, -40,"Joe");

select * from customer;
show tables;
show databases;
show tables;