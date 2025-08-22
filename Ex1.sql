CREATE TABLE emp (
empno INT PRIMARY KEY,
ename VARCHAR(10),
job VARCHAR(9),
mgr INT NULL,
hiredate DATETIME,
sal NUMERIC(7,2),
comm NUMERIC(7,2) NULL,
dept INT);


insert into emp values
    (1,'JOHNSON','ADMIN',6,cast('1990-12-17 00:00:00' as datetime),18000,NULL,4);
insert into emp values
    (2,'HARDING','MANAGER',9,cast('1998-02-02 00:00:00' as datetime),52000,300,3);
insert into emp values
    (3,'TAFT','SALES I',2,cast('1996-01-02 00:00:00' as datetime),25000,500,3);
insert into emp values
    (4,'HOOVER','SALES I',2,cast('1990-04-02 00:00:00' as datetime),27000,NULL,3);
insert into emp values
    (5,'LINCOLN','TECH',6,cast('1994-06-23 00:00:00' as datetime),22500,1400,4);
insert into emp values
    (6,'GARFIELD','MANAGER',9,cast('1993-05-01 00:00:00' as datetime),54000,NULL,4);
insert into emp values
    (7,'POLK','TECH',6,cast('1997-09-22 00:00:00' as datetime) ,25000,NULL,4);
insert into emp values
    (8,'GRANT','ENGINEER',10,cast('1997-03-30 00:00:00' as datetime),32000,NULL,2);
insert into emp values
    (9,'JACKSON','CEO',NULL,cast('1990-01-01 00:00:00' as datetime),5000,NULL,4);
insert into emp values
    (10,'FILLMORE','MANAGER',9,cast('1994-08-09 00:00:00'as datetime),56000,NULL,2);
insert into emp values
    (11,'ADAMS','ENGINEER',10,cast('1996-03-15 00:00:00' as datetime),34000,NULL,2);
insert into emp values
    (12,'WASHINGTON','ADMIN',6,cast('1998-04-16 00:00:00' as datetime),18000,NULL,4);
insert into emp values
    (13,'MONROE','ENGINEER',10,cast('2000-12-03 00:00:00' as datetime),30000,NULL,2);
insert into emp values
    (14,'ROOSEVELT','CPA',9,cast('1995-10-12 00:00:00' as datetime),35000,NULL,1);
insert into emp values
    (15,'Johnson','DEVELOPER',9,cast('1993-08-22 00:00:00' as datetime),85000,NULL,null);
    
CREATE TABLE dept (
deptno INT NOT NULL,
dname VARCHAR(14),
loc VARCHAR(13));

insert into dept values (1,'ACCOUNTING','ST LOUIS');
insert into dept values (2,'RESEARCH','NEW YORK');
insert into dept values (3,'SALES','ATLANTA');
insert into dept values (4, 'OPERATIONS','SEATTLE');
insert into dept values (5,'IT','DETROIT');


