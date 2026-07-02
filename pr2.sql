use xyz;

create table student_info(
	id int primary key not null,
    name varchar(50),
    age int not null,
    course varchar(50)
);

insert into student_info 
(id, name, age, course)
values
(101, "Thomas", 20, "computer science"),
(102, "Shean", 22, "commerce"),
(103, "Emma", 21, "arts");

select * from student_info;

create table books(
	book_id int primary key not null,
    title varchar(50),
    author varchar(50),
    price int
);

insert into books
(book_id, title, author, price)
values
(101, "Lallan sweets", "Shrishti Choudhary", 500),
(300, "Bhagvat Gita", "Krishna", 1000),
(478, "Two states", "Chetan Bhagat", 650),
(373, "Imaortals", "Sonali", 873);

select * from books where price > 300;
select * from books where author="Chetan Bhagat";

