use NOSHEEN;

--string functions

SELECT* FROM EMPLOYEE;
SELECT SUBSTRING(empname,1,5) from EMPLOYEE AS SUBNAME;
SELECT SUBSTRING('NOSHEEN FATIMA',4,3);
SELECT TRIM('    NOSHEEN FATIMAA  ');
SELECT TRIM(LEADING '       'FROM'    NOSHEEN FATIMAA  ');
SELECT TRIM(TRAILING '       'FROM'    NOSHEEN FATIMAA  ');
SELECT UPPER(empname) from EMPLOYEE AS UPPERR;

SELECT LOWER(empname) from EMPLOYEE AS LOWERR;

SELECT LEN(email) from EMPLOYEE AS LENGTHH WHERE empid=3;

SELECT LEN(email) from EMPLOYEE AS LENGTHH;

-- numeric operation 

select abs(-10.6) as absolute;

select round(135.99654,3) as rounded;

select ceiling(13.5) as uperr;

select floor(12.7) as lowerr;

--date and time date (yyyy-mm-dd)  time (hh:mm:ss)

select getdate() ;

select datediff(day,'2006-02-06',getdate()) as differencee;

select dateadd(day,33,getdate()) as new;

select format(getdate(),'dd-MM-yyyy') as formated;

--CONVERSION FUNCTION

SELECT CAST('1234' AS INT);
SELECT CAST(12.3 AS INT);
SELECT CAST(2244 AS FLOAT);
SELECT CAST(GETDATE() AS VARCHAR);

SELECT CONVERT(VARCHAR, GETDATE(),112);
SELECT CONVERT(VARCHAR, GETDATE(),108);
SELECT CONVERT(VARCHAR, GETDATE(),120);

--LOGICAL FUNCTIONS

SELECT 
	 CASE
		WHEN empid >=15 then 'a'
		WHEN empid <=10 then 'b'
		else 'f'
	end
from EMPLOYEE;

SELECT * FROM EMPLOYEE;

SELECT NULLIF(20,20) AS NULLL;
SELECT NULLIF(50,20) AS NULLL;

--CONCATE MULTIPLYY
SELECT CONCAT(empname,email) from EMPLOYEE AS COMBINATION

