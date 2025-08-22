create table student( student_id int PRIMARY KEY,
first_name varchar(50),
last_name varchar(50),
d_o_b date);

insert into student values(1,"Alice","Brown",'2000-05-21');
insert into student values(2,"Bob","Smith",'1999-03-14');
insert into student values(3,"Charlie","Johnson",'2001-11-30');
insert into student values(4,"Diana","Garcia",'2000-07-19');
insert into student values(5,"Evan","Miller",'1998-01-10');
insert into student values(6,"Jane","Eyre",'2004-02-11');


create table course(course_id int PRIMARY KEY,
course_name varchar(100),
teacher_id int);

insert into course values(101,"Math 101",1);
insert into course values(102,"History 102",2);
insert into course values(103,"Physics 103",3);
insert into course values(104,"English 104",4);
insert into course values(105,"Chemistry 105",null);


create table teacher(tearcher_id INT PRIMARY KEY,
first_name varchar(50),
last_name varchar(50));

insert into teacher values(1,'Prof.John','Doe');
insert into teacher values(2,'Prof.Emily','White');
insert into teacher values(3,'Prof.Michael','Green');
insert into teacher values(4,'Prof.Sarah','Black');


create table enrollment(enrollment_id int Primary key,
student_id int,
course_id int,
enrollment_date DATE);

insert into enrollment values(1,1,101,'2023-01-15');
insert into enrollment values(2,2,102,'2023-02-10');
insert into enrollment values(3,3,103,'2023-03-05');
insert into enrollment values(4,1,104,'2023-01-20');
insert into enrollment values(5,4,101,'2023-02-15');
insert into enrollment values(6,5,102,'2023-03-01');