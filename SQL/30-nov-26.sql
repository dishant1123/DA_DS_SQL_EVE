/*
1. =    ---> where department ='IT'
2. > , < , >= <= ,<> (not equal to) ---> salary col 
3. AND operator  : IT work and  salary above 50000
4. OR   : work  in hr or IT.
5. not  : not in ahmedabad
6.between : salary between 30000-50000
7. IN ,  NOT IN : IN("IT","HR")
8. like : person name  start with p ----> like p%
9. concatenation operator : use  concat()

*/

use  clg;

select * from student;

-- 1. display name and salary  and  person who  work in IT department. 

select  name ,salary 
from student 
where department_name ='IT'; 

select name ,salary, salary *12 as annual_salary
from  student ;

-- 2. display only  those employees who's salary  is  greater than 40000. 
select * from  student 
where salary  > 40000;

select * from  student 
where salary   < 50000;

select * from  student 
where salary  <> 40000;   -- <> not  equal to   

-- 3. display employee name  and salary who worked in  IT  and  salary above 50000 . 
select name ,salary  
from student 
where salary > 50000 
and  department_name ='IT';

-- 4. display employee name  and salary who worked in  HR  or salary  > 40000.alter
select name ,salary  
from student 
where salary  > 40000 
or department_name ='HR'; 

-- 5 .display  only those  employees who not  worked in Finance. 
select name ,salary ,department_name 
from student 
where department_name <>'Finance';  

-- 6. display only those  employees name and  salary who salary  range between 30000-60000. 

select name ,salary ,department_name 
from student 
where salary  between 30000 and 60000; 

-- 7. display  only those  employees name who  live in ahmedabad and mumbai . 
select name ,salary ,department_name ,city
from student 
where city in ('Ahmedabad' ,'mumbai');

-- 8. display  only those  employees name who  live not in ahmedabad and mumbai .  
select name ,salary ,department_name ,city
from student 
where city not in ('Ahmedabad' ,'mumbai');

-- 9.  display only  those employees name who name  start with 'p'.
-- note : if  you want  to starting  then  percent  sign are  at the 'end'  and last  then percent  sign are at begining.   
 select name ,salary ,department_name ,city
from student 
where name like 'r%';

-- 10.concate the  name and department_name  -------> like   ------> ram IT

select name , department_name ,
concat(name," ",department_name) as combine_name_depart
from student; 

-- HW : 
/*
1 DISPLAY THOSE WHO REPORTS TO MANAGER_ID 100 , 124 OR 149
2 DISPLAY OTHER THAN THOSE WHO WORKS IN DEPARTMENT 90,110,10
3 DISPLAY ALL OTHER THAN THOSE WHO REPORTS TO 124 , 149 AND 100.
4 DISPLAY FIRST_NAME AND JOB_ID WHO WORKS AS ANY OF ST_CLERK , AD_VP , SA_REP
5 DISPLAY LAST_NAME , DEPARTMENT_ID , JOB_ID WHO WORKS IN AND AS 50,ST_CLERK , 80,SA_REP.
6 DISPLAY ALL OTHER THAN THOSE WHO WORKS IN DEPARTMENT_ID , MANAGER_ID 60,103  80,149   110,101
7 DISPLAY LAST_NAME , DEPARTMENT_ID , JOB_ID , MANAGER_ID WHO WORKS WITH : 50,ST_CLERK,124    60,IT_PROG,103
8 DISPLAY THOSE WHOSE (DEPARTMENT_ID,MANAGER_ID,JOB_ID) ARE 50,124,ST_CLERK   60,103,IT_PROG    90,100,AD_VP
9 DISPLAY THOSE WHOSE FIRST_NAME CONTAINS o
10 DISPLAY THOSE WHO WERE HIRED IN YEAR 98  
11 DISPLAY THOSE WHO WERE HIRED IN ANY OF THE JAN , JUN OR JUL MONTHS

use scott;
select * from employees; 

step   :1  open mysql  ----> file  -----> select option  ----> open  sql scipt  
step   :2  select all  code  and  run it   
step   :3  use scott;
			select * from employees; 


*/





  
