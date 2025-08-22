SELECT * FROM me.employee;
select  sum(salary) from me.employee;
select  avg(salary) from me.employee;
select  max(salary) from me.employee;
select  min(salary) from me.employee;
select  count(*) from me.employee;
select  dept_id,
		sum(salary)
from me.employee
group by dept_id;

SELECT * FROM me.employee;
select * from me.employee where emp_name like "%i%";
select* from me.employee where emp_no between 2 and 4;
SELECT salary,commission FROM me.employee;
SELECT * FROM me.employee where commission=600;
SELECT * FROM me.employee where emp_no in(2,4);
SELECT * FROM me.employee where salary>=2000;
SELECT * FROM me.employee where salary>=2000 and commission=600;
SELECT * FROM me.employee where emp_no>2 and not commission=600;
SELECT distinct dept_id FROM me.employee;

update me.employee
set emp_name="Lalit"
where emp_no=4;

delete from me.employee
where emp_name="RAJ";
SELECT * FROM me.employee 
order by dept_id;

select count(*) from me.employee;





