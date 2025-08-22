select * from me.train;
select * from me.train where train_name like '%an';
select train_id,train_name from me.train;
select * from me.train where train_id between 1001 and 1004;
select * from me.train where train_id=1003;
select * from me.train where start_city='Chennai' and end_city not in ('Madurai','kovai');
select * from me.train where train_id in (1001,1004);
select * from me.train where train_name='vaigai';
select * from me.train where train_id > 1001;
select * from me.train where train_id < 1004;
select * from me.train where train_id > 1001;
select start_city from me.train;
select distinct start_city from me.train;

update me.train
set train_name='Cheran Express'
where train_id=1003;

delete from me.train
where train_name='Nellai';

select  * from me.train
order by end_city;
select  * from me.train
order by train_id,end_city;
select * from me.train
where train_id not in (1004,1005);
