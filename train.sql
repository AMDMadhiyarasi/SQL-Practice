create table me.train(train_id int(100) not null,
train_name varchar(100),
start_city varchar(100),
end_city varchar(100),
primary key(train_id));

insert into me.train values(1001,'Podhigai','chennai','Sengottai');
insert into me.train values(1002,'Vaigai','chennai','Madurai');
insert into me.train values(1003,'Covai Express','chennai','Kovai');
insert into me.train values(1004,'Cholan','chennai','Tanjore');
insert into me.train values(1005,'Nellai','chennai','Nellai');