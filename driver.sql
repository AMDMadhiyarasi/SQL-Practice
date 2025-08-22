SELECT * FROM me.driver;
SELECT * FROM me.bus;

select d.*,b.*
from me.driver d
join me.bus b
on d.bus_no=b.bus_no;

select d.*
from driver d
join bus b
on d.bus_no=b.bus_no;

select b.*
from driver d
join bus b
on d.bus_no=b.bus_no;

update driver d
set driver_name="Mani"
where driver_id=20;


select b.seat_count,d.driver_id
from me.driver d
join me.bus b
on d.bus_no=b.bus_no;

select max(b.seat_count),count(*)
from me.driver d
join me.bus b
on d.bus_no=b.bus_no;


SELECT * FROM me.bus
where bus_no in (SELECT bus_no FROM me.driver
where driver_name like "%a%");

SELECT bus_no FROM me.driver
where driver_name like "%a%";


select d.*,b.*
from driver d
inner join bus b
on d.bus_no=b.bus_no;
