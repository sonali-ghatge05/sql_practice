use college;
drop table student;
create table student (   --this creates the table
	rollno int primary key,
    name varchar(50),
    marks int not null,
    grade varchar(50),
    city varchar(50)
);

insert into student --how to insert in a table
(rollno, name, marks, grade, city)
values
(101, "anil", 78, "C", "Pune"),
(102, "bhumika", 93, "A", "Mumbai"),
(103, "chetan", 85, "B", "Mumbai"),
(104, "dhruv", 96, "A", "Delhi"),
(105, "emanuel", 12, "F", "Delhi"),
(106, "farah", 82, "B", "Banglore");

select name, marks from student; --for displaying table
select * from student;
select distinct city from student;
select * from student where marks>=80;
select * from student where city="Mumbai" and marks>=90;
select * from student where city="Mumbai" or marks>=90;
select * from student where marks between 80 and 90;
select * from student where city in ("Delhi", "Mumbai");
select * from student where city not in ("Delhi", "Mumbai");
select * from student limit 3;
select * from student where marks>80 limit 3;
select name from student order by name asc;
select * from student order by city asc;
select * from student order by marks desc limit 3;
select max(marks) from student;
select min(marks) from student;
select avg(marks) from student;
select count(rollno) from student;
select city, count(rollno), name from student group by city, name;
select city, avg(marks) from student group by city order by avg(marks) asc;
select city, count(rollno) from student group by city having max(marks) > 90;
