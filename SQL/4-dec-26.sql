/*
-- print employees name  who's  hire in  jan , june ,july 
-- print first  5  rows only  function  ----> limit  

-- print only those  employees who  work in IT_PROG and Salary  is greater than  6000 print  only 3 rows.

order by  
limit  
is not null 
is null

-- ex :1  salary  sort asc to  desc 
-- ex :2  salary  desc to asc 
-- ex :3 using column number 

 -- is null : print  null value  : using commission_pct column 
 
*/

use  scott;
select *  from  employees ; 

-- print employees name  who's  hire in  jan , june ,july  

select first_name ,salary ,hire_date
from  employees
where month(hire_date) in (1,6,7);

-- first  5 row  display    : limit  function : ---> use to  display top rowise. 
select first_name , salary  
from  employees limit 5;

-- print only those  employees who  work in ST_CLERK and Salary  is greater than  600 print  only 3 rows.
select first_name, job_id ,salary
from employees 
where job_id ='ST_CLERK' and  salary >600  
order by salary desc
limit 3;

-- sort : order by  asc  desc 

select first_name ,salary  
from  employees 
order by  salary asc
limit 5;

select first_name ,salary  
from  employees 
order by  salary desc
limit 5;

select first_name ,salary  
from  employees 
order by  2 desc
limit 5;

select * from employees 
order by 8 asc;

-- as 6_mon_salary  -----> its  shown  as column alias. 
select salary , salary *6 as 6_mon_salary 
from employees;





