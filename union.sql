select *
from me.emp
where dept in(4,3)
union 
select *
from me.emp
where dept in(1,2,3);

select *
from me.emp
where dept in(4,3)
union all
select *
from me.emp
where dept in(1,2,3);

select *
from me.emp
where dept in(4,3)
intersect
select *
from me.emp
where dept in(1,2,3);

select * avg

