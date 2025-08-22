SELECT * FROM me.student;

/*1.To get a list of students along with the courses they are enrolled in*/

select student_id,course_id
from me.enrollment;

/*2.To list all students, including those who are not enrolled in any courses*/

select e.student_id,e.course_id,c.course_name,s.first_name
from me.enrollment e
join course c
on e.course_id=c.course_id 
join student s
on e.student_id=s.student_id;

/*3. To list all courses, including those with no students enrolled*/

select c.course_id,e.enrollment_id,s.student_id
from me.course c
left join enrollment e
on c.course_id=e.course_id
left join student s
on s.student_id=e.student_id;

/* 4. To list all students and courses, showing relationships where possible and nulls where there is no match*/

select s.student_id,s.first_name,e.enrollment_id,c.course_id,c.course_name
from me.student s
left join enrollment e
on s.student_id=e.student_id
left join course c
on e.course_id=c.course_id;

select s.student_id,c.course_id,c.course_name 
from me.student s
left join enrollment e
on s.student_id=e.student_id
left join course c
on c.course_id=e.course_id;


select s.student_id,e.course_id
from me.student s
left join enrollment e
on s.student_id=e.student_id

union all 

select c.course_id,c.course_name 
from me.course c
right join me.enrollment e
on c.course_id=e.course_id;

select s.student_id,c.course_id,c.course_name 
from me.student s
left join enrollment e
on s.student_id=e.student_id
left join course c
on c.course_id=e.course_id
union 
select s.student_id,c.course_id,c.course_name 
from me.student s
right join enrollment e
on s.student_id=e.student_id
right join course c
on c.course_id=e.course_id;

...............................................................................................

select course_name,length(course_name)
from course c;

select upper(last_name)
from me.student
where student_id=6;
select lower(last_name)
from me.student;

select substr(course_name,1,4) as course_name
from me.course;

select Ltrim(" hi");
select Rtrim("hi ");

select replace("Eyre","E",'I') as last_name
where student_id=6;

select charindex('r','Eyre'); --3

select left("Jacquelline",3);
select right("Jacquelline",3);

select concat(first_name,last_name) as name
from student;

........................................................................................................................................

select abs(-90.55) as num;
select round(77.4444,2);

select ceiling(25.75) as num;
select floor(34.9) as num;

select power(2,3);
select sqrt(144);
select sqrt(14);

........................................................................................................................................

select current_date();
select current_timestamp();

select datepart(date,2004-11-06);
select extract(month from "2004-11-06");
select extract(day from "2004-11-06");

select datediff(month,'2024-09-12','2023-10-12');

select date_format("1995-07-12","%Y");
select date_format("1995-07-12","%d");
select date_format("1995-07-12","%e");
select date_format("1995-07-12","%m");

select date_add(month,02,'2024-09-12');

select length(cast("1995-07-12" as datetime));
select cast(hire

