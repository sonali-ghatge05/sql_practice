create table student (
    rollno int primary key,
    name varchar(50),
    marks int not null,
    grade varchar(50),
    city varchar(50)
);

insert into student (rollno, name, marks, grade, city) values
(101, 'Anil', 78, 'C', 'Pune'),
(102, 'Bhumika', 93, 'A', 'Mumbai'),
(103, 'Chetan', 85, 'B', 'Mumbai'),
(104, 'Dhruv', 96, 'A', 'Delhi'),
(105, 'Emanuel', 12, 'F', 'Delhi'),
(106, 'Farah', 82, 'B', 'Bangalore'),
(107, 'Gauri', 88, 'B', 'Mumbai'),
(108, 'Harsh', 91, 'A', 'Pune');

create table courses (
    course_id int primary key,
    course_name varchar(50),
    rollno int
);

insert into courses (course_id, course_name, rollno) values
(201, 'Computer Science', 101),
(202, 'Data Analytics', 102),
(203, 'Artificial Intelligence', 103),
(204, 'Cyber Security', 104),
(205, 'Mathematics', 106),
(206, 'Computer Science', 107),  -- Gauri also in CS
(207, 'Data Analytics', 108),    -- Harsh also in DA
(208, 'Philosophy', null);       -- No student enrolled


select a.name, b.course_name
from student as a
inner join courses as b
on a.rollno = b.rollno;

select a.name, b.course_name
from student as a
left join courses as b
on a.rollno = b.rollno; 

select a.name, b.course_name
from student as a
right join courses as b
on a.rollno = b.rollno; 

select  b.course_name, count(a.name) as total_students
from student as a
inner join courses as b
on a.rollno = b.rollno
group by b.course_name;

select  b.course_name, avg(a.marks) as total_marks
from student as a
inner join courses as b
on a.rollno = b.rollno
group by b.course_name;

select a.city, b.course_name
from student as a
inner join courses as b
on a.rollno = b.rollno
where a.city="Mumbai";

select max(a.marks) as maximun_marks, b.course_name
from student as a
inner join courses as b
on a.rollno = b.rollno
group by b.course_name;

select b.course_name
from student as a
right join courses as b
on a.rollno = b.rollno
where a.rollno is null;
