SELECT * FROM me.emp;
select e.*
from me.emp e
join me.dept d 
on e.dept=d.deptno;


select ename
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select e.*,d.*
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select empno
from me.emp e
join me.dept d 
on e.dept=d.deptno
where dname=HR;

select e.*
from me.emp e
join me.dept d 
on e.dept=d.deptno
order by sal desc ;

select avg(sal)
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select count(*)
from me.emp e;

select max(sal)
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select min(sal)
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select sum(sal)
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select distinct dname
from me.emp e
join me.dept d 
on e.dept=d.deptno;

..........................................................................................................................
select ename,empno,sal
from me.emp e
join me.dept d
on e.dept=d.deptno
where sal>55000;

select ename  
from me.emp e
join me.dept d 
on e.dept=d.deptno
where ename like "j%";

select d.*  
from me.emp e 
join me.dept d 
on e.dept=d.deptno
where dname ="Sales" or "Research"; 

select e.*,d.*
from me.emp e
join me.dept d 
on e.dept=d.deptno
where sal between 5000 and 6000; 

select ename,sal
from me.emp e
join me.dept d 
on e.dept=d.deptno
where dname="Sales"
order by sal desc;

select avg(e.sal),dname
from me.emp e
join me.dept d 
on e.dept=d.deptno
where dname="Research";

select count(distinct dname)
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select ename,length(ename)
from me.emp e
join me.dept d
on e.dept=d.deptno;

select substring(ename,1,3)
from me.emp e
join me.dept d
on e.dept=d.deptno;

select concat(e.ename,'-',d.dname) as EmployeeInfo
from me.emp e
join me.dept d
on e.dept=d.deptno;
...........................................................................................................

select max(e.sal)
from me.emp e;

select * 
from me.emp
where sal =(select max(e.sal)
from me.emp e);

select e.*,d.*
from me.emp e
join me.dept d 
on e.dept=d.deptno;

select ename,sal
from me.emp
where sal>
(select avg(sal) 
from me.emp );


select ename,sal --23
from me.emp
where sal>
(select max(sal)
from me.dept d
join me.emp e
on d.deptno=e.dept
where dname="sales");

select e.*,d.*
from me.emp e
join me.dept d
on e.dept=d.deptno;

select sal,dname
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname !="Research";

select *
from me.emp e
join me.dept d
on e.dept=d.deptno
where sal in (select sal
			  from me.emp e
			  join me.dept d
			   on e.dept=d.deptno
			  where dname="Research")
and dname !="Research";

Select ename,sal 
from me.emp
where dept !=4 
and sal in
(
select sal
from me.dept d
join me.emp e
on d.deptno=e.dept
where dname="OPERATIONS");


select avg(sal)
from me.dept d
join me.emp e
on d.deptno=e.dept;

/*Q25: Retrieve names and salaries of employees within a range of +/- 1000 from the average salary of all employees*/

select ename,sal 
from me.emp
where sal between
(select avg(sal)-1000
from me.dept d
join me.emp e
on d.deptno=e.dept)
and 
(select avg(sal)+1000
from me.dept d
join me.emp e
on d.deptno=e.dept);

select avg(sal) 
from me.dept d
join me.emp e
on d.deptno=e.dept;

select ename,sal
from me.emp
where sal between 30964.285714-1000
 and 30964.285714+1000;

/*Q26: Count the number of employees in each department*/

select dept,count(*)
from me.emp e
group by dept;

select dname,count(*)
from me.emp e
join me.dept d 
on e.dept=d.deptno
group by dname;

/*Q27: Calculate the average salary in each department*/

select dept,avg(sal) 
from me.emp e
group by dept;

/*Q28: Retrieve departments with more than 2 employees and display the department name along with the count of employees*/

select dname,count(ename)
from me.emp e
join me.dept d
where e.dept=d.deptno
group by dname having count(dept)>2;

/*Q29: Insert a new employee record into the Employees table*/
insert into emp values(16,"JANE","HR",4,'1996-01-16 00:00:00', '34000.00', NULL, '1');  

/*Q30: Update salaries of all employees in the Marketing department by adding 5000*/
update me.emp 
set sal=sal+100
where dept=4;

/*.......................................................................................................................................*/

select * from me.emp;

select e.empno,concat(e.ename," IS THE MANAGER OF ",f.ename),e.mgr,f.empno,f.mgr 
from me.emp e
inner join me.emp f
on e.empno=f.mgr;


select e.empno,concat(e.ename," IS THE MANAGER OF ",f.ename),e.mgr,f.empno,f.mgr
from me.emp e
inner join me.emp f
on e.empno=f.mgr
where e.mgr is null;

select max(sal)
from me.emp e
where sal<
(select max(sal) 
from me.emp e);

/*Find the average salary of employees in each department*/


select dname,avg(sal)
from me.emp e
join me.dept d
on e.dept=d.deptno
group by dname;

/*Count the number of employees in each department*/

select dname,count(*)
from me.emp e
join me.dept d
on e.dept=d.deptno
group by dname;


SELECT * FROM me.emp;

/*Find all employees who do not belong to any department*/

select empno
from me.emp e
where dept is null;

/*List employees who are in the same department as employee with emp_no = 6*/

select *
from me.emp
where dept=
(select dept
from  me.emp e
where empno=6);

select * from me.emp;

/*List all employees who are not managers*/

select *
from me.emp
where mgr is not null;

/* Increase the salary of all employees by 10% in emp table*/
update me.emp
set sal=sal+0.01;

/*Select employees whose salary is not provided NULL values*/

select ename,sal
from me.emp
where sal is null;


select * 
from me.emp
where empno =(
select empno
from me.emp
where mgr is null);


select dname,count(empno)
from me.emp e
join me.dept d
on e.dept=d.deptno
group by dname;

select * from dept;
select* from emp;

/*Get the department-wise employee count, including departments with no employees*/

/*select dname,count(empno)
from me.emp e
left join me.dept d
on e.dept=d.deptno
group by dname;*/


select dname,count(empno)
from me.emp e
right join me.dept d
on e.dept=d.deptno
group by dname;

.......................................................................................................................
REDO-ING 

1.
select * from me.emp;
select e.*
from me.emp e;
select e.*
from me.emp e
join me.dept d
on e.dept=d.deptno;


2.
select ename
from me.emp;
select ename
from me.emp e
join me.dept d
on e.dept=d.deptno;

3.
select e.*,d.*
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname="Sales";

4.
select e.*
from me.emp e
join me.dept d
on e.dept=d.deptno
order by sal desc;

5.
select avg(sal)
from me.emp;
6.
select count(*)
from me.emp;
7
select max(sal)
from me.emp;
8.
select min(sal)
from me.emp;
9.
select sum(sal)
from me.emp;
10
select distinct dname
from me.emp e
join me.dept d
on e.dept=d.deptno;

>>>>>>>>>>>>>>>>>>>

11
select e.*
from me.emp e
where sal>55000;

select empno,ename,sal
from me.emp e
join me.dept d
on e.dept=d.deptno
where sal>55000;

12
select ename
from me.emp e
where ename like "j%";

13
select e.*,d.*
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname = "Sales" or "Research";

14
select e.*
from me.emp e
join me.dept d
on e.dept=d.deptno
where sal between 50000 and 60000;

15
select ename,sal
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname="Research"
order by sal desc
limit 3;

16
select avg(sal)
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname="Operations";

select avg(e.sal),dname
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname="Operations";

17
select count(distinct dname)
from me.dept d;

18
select ename,length(ename)
from me.emp e
join me.dept d
on e.dept=d.deptno;

19
select ename,substring(ename,1,3)
from me.emp e
join me.dept d
on e.dept=d.deptno;

20
select ename,concat(ename ," - ",dname) as EmployeeInfo
from me.emp e
join me.dept d
on e.dept=d.deptno; 
>>>>>>>>>>>>>>>>>>>>
select * from me.emp;

21
select max(e.sal)
from me.emp e
join me.dept d
on e.dept=d.deptno;

22
select ename,sal
from me.emp e
where sal > (select avg(sal)
from me.emp e);

23
select ename
from me.emp e
where sal>
(select max(sal)
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname="Sales");

24
select min(sal)
from me.emp e
join me.dept d
on e.dept=d.deptno
where dname="Operations";

25
select ename,sal
from me.emp e
where sal between 
(select avg(sal)-1000
from me.emp e
join me.dept d
on e.dept=d.deptno)
and
(select avg(sal)+1000
from me.emp e
join me.dept d
on e.dept=d.deptno);

select avg(sal)
from me.emp e
join me.dept d
on e.dept=d.deptno;

 select sal,ename
 from me.emp 
 where sal between 30166.666667+1000 and 30166.666667-1000;
 
select ename,sal
from me.emp
where sal between 30964.285714-1000
 and 30964.285714+1000;


