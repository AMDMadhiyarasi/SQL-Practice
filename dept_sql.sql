SELECT * FROM me.dept;

select * from employee;

update me.employee
set dept_id=10
where emp_no=1;

update me.employee
set dept_id=11
where emp_no=2;

update me.employee
set dept_id=12
where emp_no=3;

update me.employee
set dept_id=12
where emp_no=4;

select d.*
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id;

select e.*
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id;

select d.*,e.*
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id;

select e.emp_name,e.salary,d.dept_loc
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id;

select sum(e.salary),d.dept_name
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id
where d.dept_name="Admin";

select sum(e.salary),d.dept_name
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id
where d.dept_id=10;

select sum(e.salary +e.commission ),d.dept_name
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id
where d.dept_name="Admin";

select sum(e.salary),sum(e.commission ),d.dept_name
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id
where d.dept_name="Admin";

select sum(e.salary)+sum(e.commission ),d.dept_name
from me.employee e
join me.dept d 
on e.dept_id=d.dept_id
where d.dept_name="Admin";

select * from me.employee
where dept_id in ( select dept_id from me.dept
					where dept_loc="Madurai");