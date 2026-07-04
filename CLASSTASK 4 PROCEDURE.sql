--BASICS SYNTAXX

CREATE PROCEDURE PROC_NAME
AS 
BEGIN 
--- STATEMENTSS
END


EXEC PROC_NAME


-- QUERIESSS

USE NOSHEEN

SELECT* FROM EMPLOYEES
---   VIEW TABLEE
CREATE PROCEDURE VIEW_TABLE
AS
BEGIN
SELECT* FROM EMPLOYEES
END

EXEC VIEW_TABLE
--- BY SINGLE PARAMETERS 
CREATE PROCEDURE GetEmployeeByID 
    @EMP_ID INT  
AS 
BEGIN 
 
    SELECT * FROM EMPLOYEE 
    WHERE empid = @EMP_ID; 
END;

exec GetEmployeeByID @EMP_ID = 102


create procedure withparameter
@EMP_NAME varchar(100)
as
begin
select*from EMPLOYEE where empname=@EMP_NAME
end;

exec withparameter @EMP_NAME='Ali';

---  WITH TWO PARAMETERS
create procedure withtwoparameters
 @Names varchar(100),
 @empid int
 as
 begin

 select * from EMPLOYEES where EMP_NAME = @Names or EMP_ID=@empid
 end

 exec withtwoparameters @Names = 'ali' ,@empid=103;


 --- INNER JOINSSS
CREATE PROCEDURE SPJOIN
@empid int
AS BEGIN
SELECT D.Dept_name, E.EMP_ID, E.EMP_NAME
FROM DEPARTMENT D
INNER JOIN EMPLOYEES E
ON D.Dept_ID = E.Dept_ID
WHERE EMP_ID = @empid
END

EXEC SPJOIN @empid=102

---INSTERTINGGGG
create procedure inserting
@name varchar(100),@empid int,@deptid int, @mid int
as 
begin
insert into EMPLOYEES
values(@empid,@name,@deptid,@mid)
end

exec inserting @name='fatima',@empid=110,@deptid=NULL,@mid=102

select* from EMPLOYEES

--UPDATEEEE

CREATE PROCEDURE UpdateEmployee
    @empid INT,      
    @name VARCHAR(100),
    @deptid INT, 
    @mid INT
AS 
BEGIN
    UPDATE EMPLOYEES
    SET EMP_NAME = @name,
        Dept_ID = @deptid,
        M_ID = @mid
    WHERE EMP_ID = @empid
END;

EXEC UpdateEmployee
    @name = 'ASAD ', 
    @mid = 201, 
    @deptid = NULL, 
    @empid=102

SELECT*FROM EMPLOYEES;

-- DELETEEEE
CREATE PROCEDURE deleteEmployee
    @empid INT
   
AS 
BEGIN
    delete EMPLOYEES
  
    WHERE EMP_ID = @empid
END;

exec deleteEmployee @empid=101

SELECT*FROM EMPLOYEES;

--FULL JOINNNNN
CREATE PROCEDURE SPfullJOIN
@empid int
AS BEGIN
SELECT D.Dept_name, E.EMP_ID, E.EMP_NAME
FROM DEPARTMENT D
FULL JOIN EMPLOYEES E
ON D.Dept_ID = E.Dept_ID
WHERE EMP_ID = @empid
END

EXEC SPfullJOIN @empid=105

--LEFT JOINNNN
CREATE PROCEDURE SpleftJOIN
@empid int
AS BEGIN
SELECT D.Dept_name, E.EMP_ID, E.EMP_NAME
FROM DEPARTMENT D
FULL JOIN EMPLOYEES E
ON D.Dept_ID = E.Dept_ID
WHERE EMP_ID = @empid
END

EXEC SPleftJOIN @empid=107


--RIGHTTT JOINNNN

CREATE PROCEDURE SPrightJOIN
@empid int
AS BEGIN
SELECT D.Dept_name, E.EMP_ID, E.EMP_NAME
FROM DEPARTMENT D
FULL JOIN EMPLOYEES E
ON D.Dept_ID = E.Dept_ID
WHERE EMP_ID = @empid
END

EXEC SPrightJOIN @empid=102

select* from EMPLOYEES


  --PROCEDURE OF SELF JOIN
CREATE PROCEDURE SELFJOIN 
AS 
BEGIN

SELECT E.EMP_NAME , M.EMP_NAME 
FROM EMPLOYEES E
JOIN EMPLOYEES M
ON M.M_ID=E.EMP_ID
END

EXEC SELFJOIN

--CROSS JOIN
CREATE PROCEDURE CROSSJOIN
AS 
BEGIN
SELECT E.EMP_NAME,E.EMP_ID,D.Dept_name
from DEPARTMENT D
CROSS JOIN EMPLOYEES E;
END

EXEC CROSSJOIN

