/* 
having : 
select   .... from ....employees  ....where  .....group by ...... having   .....order by .....limit .

extra que  in HW : 
10. Find departments where the difference between maximum and minimum salary is greater than 20,000.
14. Find departments where total salary is greater than the average total salary of all departments.
15. Find departments where the number of employees is greater than the average number of employees per department.
*/ 
use scott;
select * from employees ;

-- 1. Display departments having more than 2 employees.
select department_id ,count(*) as dept_wise_count
from employees  
group by  department_id
having count(*) > 2 ;

-- 2. Find departments where the average salary is greater than 5000.
select department_id ,avg(salary) as avg_salary  
from employees 
group by department_id 
having avg(salary) >5000;

-- 3. Display departments having a total salary greater than 100,000. ---->same as 2 . 

-- 5. Display departments where the minimum salary is greater than 15,000.
select department_id ,min(salary) as min_salary  
from employees 
group by department_id 
having min(salary) >15000;

-- 6. Find departments having an average salary between 40,00 and 60,00.

select department_id ,avg(salary) as avg_salary  
from employees 
group by department_id 
having avg(salary)  between  4000 and 6000;

-- 9. Display departments having at least 2 employees and average salary greater than 4000. 

select department_id ,count(*) as depart_wise_count ,avg(salary) as avg_salary
from employees 
group by department_id
having avg(salary) > 4000 and count(*) >=2;


-- HW : 
/* 
1 DISPLAY DEPARTMENT_ID WISE AVERAGE SALARY, DISPLAY THOSE ROWS WHICH HAS AVERAGE SALARY HIGHER THAN 10000

2 DISPLAY JOB_ID WISE NO. OF EMPLOYEES, DISPLAY THOSE ROWS WHICH HAS NO. OF EMPLOYEES UPTO 3
3 DISPLAY MANAGER_ID WISE TOTAL OF SALARY, DISPLAY ONLY THOSE ROWS WHICH HAS TOTAL OF SALARY HIGHER THAN 2000
4 DISPLAY DEPARTMENT WISE HIGHEST SALARY, DISPLAY ONLY THOSE ROWS WHICH HAS HIGHEST SALARY HIGHER THAN 10000
5 DISPLAY JOB WISE AVERAGE SALARY, DISPLAY ONLY THOSE ROWS WHICH HAS AVERAGE SALARY IN THE RANGE OF 8000 TO 12000
6 DISPLAY MANAGER WISE LOWEST SALARY , HIGHEST SALARY, DISPLAY ONLY THOSE ROWS WHICH HAS AVERAGE SALARY IN THE RANGE OF 6000 AND 9000
7 DISPLAY DEPARTMENT WISE , JOB WISE LOWEST SALARY , HIGHEST SALARY, DISPLAY ONLY THOSE ROWS WHICH HAS LOWEST SALARY LESS THAN 10000 OR HIGHEST SALARY HIGHER THAN 10000
8 DISPLAY HIRE YEAR WISE LOWEST SALARY, AVERAGE SALARY , HIGHEST SALARY DISPLAY ONLY THOSE ROWS WHICH HAS NO. OF EMPLOYEES HIRED 2 OR MORE IN YEAR
9 DISPLAY MANAGER_ID , COUNT OF EMPLOYEES REPORTING TO MGR, DISPLAY ONLY THOSE MGR INFO. TO WHOM 3 OR MORE EMPLOYEES REPORTING
10 DISPLAY JOB_ID , AVERAGE SALARY. DISPLAY ONLY THOSE JOB_ID WHOSE LOWEST SALARY IS BELOW 10000.
11 DISPLAY DEPARTMENT_ID , LOWEST SALARY , HIGHEST SALARY. DISPLAY ONLY THOSE DEPARTMENT_ID WHOSE LOWEST SALARY IS ABOVE 10000.
12 DISPLAY HIRE QUARTER WISE , NO. OF EMPLOYEES HIRED. DISPLAY ONLY QUARTER 2 AND 4 INFO.
13 DISPLAY HIRE MONTH WISE, HIGHEST SALARY , LOWEST SALARY , DIFFERENCE OF HIGHEST AND LOWEST SALARY. DISPLAY ONLY THOSE WHERE DIFFERENCE IS HIGHER THAN 4000.
14 SOLVE ABOVE QUESTION IN WHICH JOB_ID MUST BE DISPLAYED AS HEADING AND COUNT MUST BE DISPLAYED BELOW EACH JOB_ID

*/ 






