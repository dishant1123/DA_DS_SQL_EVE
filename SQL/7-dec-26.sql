use  scott;
/*
is not null 
is null

-- ex :1  salary  sort asc to  desc 
-- ex :2  salary  desc to asc 
-- ex :3 using column number 

 -- is null : print  null value  : using commission_pct column 

*/
select * from  employees;

SELECT first_name, salary,
ISNULL(commission_pct) AS Checkcom_pct
from employees
where isnull(commission_pct) =0;

