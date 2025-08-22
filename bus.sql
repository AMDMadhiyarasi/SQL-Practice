create table bus( bus_no int(50), bus_name varchar(100),seat_count int(50),
primary key(bus_no));
insert into bus values(1,'Thambaram',40);
insert into bus values(2,'Egmore',30);
insert into bus values(3,'Arakonam',35);
insert into bus values(4,'Porur',50);

drop table driver;
create table driver(driver_id int(50),driver_name varchar(100),expr int(10),bus_no int(10),
primary key(driver_id));
insert into driver values(10,'Taj',4,1);
insert into driver  values(20,'Ram',3,2);
insert into driver  values(30,'Ara',5,2);
insert into driver  values(40,'raj',5,1);