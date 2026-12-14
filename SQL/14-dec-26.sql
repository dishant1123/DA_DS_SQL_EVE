use scott;  

select  *  from employees; 
/* 
*  -----> astics 
create  database database_name  ----- > use database_name 

create  table   query  : 
   
create table table_name   
	id  int primary  key  
    name varchar (20) 
    salary  int  ; 
    
insert into  clg values  
(1,"mohit",25000), 
(2,"rohit",35000), 
(3,"yaksh",45000); 

select * from  clg; 

-----> update  id =3 with salary  90000 
update clg  set 
salary =90000
where id =3 ;  

-----> delete  id =2  
delete clg  
where id =2 ; 

drop clg where id =2 ; 

----> where : condition  
----> order by   : sort asc  desc 
----> case when   : condition    like  if else   
----> limit  
select first_name , salary ,department_id ,
case DEPARTMENT_ID when  20 then salary +2000
						 when 50 then salary +1500 
						 when 80 then salary +1000
						else salary +500	
		
end as inc_salary;
display only department_id =20 , salary desc and  print first  3 rows 
*/ 

-- select .... from   ....  employees  ...where      ....order by    .....limit  
-- group by  : 

-- que 1 . department_id  wise count the number of employees  
select department_id ,count(*) as department_wise_count 
from employees 
group by department_id; 

-- que 2. department  wise total salary  
 select department_id , sum(salary) as department_total_salary
 from  employees 
group by department_id; 

--  que 3. job_id wise  salary  
select job_id , sum(salary) as department_total_salary
 from  employees 
group by job_id; 

-- 2 DISPLAY JOB_WISE LOWEST AND HIGHEST SALARY
select job_id , min(salary) as min_total_salary,
max(salary) as max_total_salary
from  employees 
group by job_id; 

-- 3 DISPLAY MANAGER_ID WISE AVERAGE SALARY
select manager_id , avg(salary) as manager_id_avg_salary
 from  employees 
group by manager_id; 

-- 4 DISPLAY DEPARTMENT_ID AND JOB_ID WISE NO. OF EMPLOYEES
select department_id , job_id , count(*) as job_department_count_emp 
from employees 
group by department_id,job_id;

-- 5. DISPLAY HIRE YEAR WISE NO. OF EMPLOYEES 
select year(hire_date) as year_wise, count(*)  as count_yr_wise
from  employees 
group by year_wise ; 

/*

6 DISPLAY QUARTER WISE TOTAL OF SALARY

7 DISPLAY DEPARTMENT_ID WISE, JOB_ID WISE LOWEST AND HIGHEST SALARY


8 DISPLAY MANAGER_ID WISE , JOB_ID WISE AVERAGE SALARY AND TOTAL OF SALARY

9 DISPLAY DEPARTMENT_ID WISE , MANAGER_ID WISE COUNT OF EMPLOYEES


10 DISPLAY DEPARTMENT_ID WISE , JOB_ID WISE , MANAGER_ID WISE LOWEST SALARY, AVERAGE SALARY AND HIGHEST SALARY


11 DISPLAY ONLY DATE WISE (IGNORE MONTH AND YEAR) HIGHEST AND LOWEST SALARY


12 DISPLAY DAY WISE (MON,TUE...) AVERAGE SALARY


13 DISPLAY MONTH WISE (IGNORE DATE AND YEAR) TOTAL SALARY


14 DISPLAY MONTH WISE (IGNORE DATE AND YEAR) TOTAL SALARY, SORT ROWS ON MONTH NUBMER.


15 DISPLAY DAY WISE (MON,TUE...) AVERAGE SALARY, SORT ROWS ON DAY NUMBER OF WEEK.
Ans.

*/ 
 
