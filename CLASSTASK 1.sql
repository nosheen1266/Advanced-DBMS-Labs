CREATE DATABASE NOSHEEN;

USE NOSHEEN;

CREATE TABLE EMPLOYEE(
empid int,
empname varchar(100),
email varchar(100) UNIQUE,
primary key(empid)
);

INSERT INTO EMPLOYEE(empid, empname, email)
values(1,'ali','ALI88@email'),
(2,'nosheen','NIU@email'),
(3,'ayza','MFR@email'),
(4,'momina','MJI9@email'),
(5,'musfirah','FRT5@email');

select* from EMPLOYEE;

ALTER TABLE employee
add address varchar(100);

ALTER TABLE employee
drop column address;

truncate table EMPLOYEE;

EXEC sp_rename 'EMPLOYEE','employee';
EXEC sp_rename 'employee','EMPLOYEE';

INSERT INTO EMPLOYEE(empid, empname, email)
VALUES(6,'minahil','xyz@gmail'),
(7,'minahil','xUz@gmail'),
(8,'nouman','ZXY@gmail'),
(9,'ayaan','QWE@gmail'),
(10,'imtiaz','ER4@gmail'),
(11,'faiza','JU3@gmail'),
(12,'fatima','NJI3@gmail'),
(13,'lishi','MI9@gmail'),
(14,'maha','YU7@gmail'),
(15,'nawal','JY6@gmail'),
(16,'adan','MI0@gmail'),
(17,'abera','SY7@gmail'),
(18,'fareeha','NIU@gmail'),
(19,'ahmad','ALI@gmail'),
(20,'merub','GT6@gmail'),
(21,'abdulah','GTA5@gmail'),
(22,'umer','NER5@gmail'),
(23,'moeen','MJI8@gmail');

SELECT*from EMPLOYEE;

UPDATE EMPLOYEE 
set empname='zara' 
where empid=22;

SELECT*from EMPLOYEE;

delete from EMPLOYEE 
where empid=5;
SELECT*from EMPLOYEE;

UPDATE EMPLOYEE 
set empname='aman' 
where empid=6;

select* from EMPLOYEE;

INSERT INTO EMPLOYEE 
VALUES(5,'RAHA','A8C@MAIL');

DROP TABLE EMPLOYEE;
