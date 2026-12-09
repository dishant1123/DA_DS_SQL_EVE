-- ifnull() :  check the value  null  or  not 
use scott;
select * from  employees ;

select  first_name ,salary  ,
ifnull(commission_pct,0) as com_rate, 
salary  * ifnull(COMMISSION_PCT,0) as com_amt ,
salary + salary  * ifnull(COMMISSION_PCT,0) as total_salary_including_comm 
from employees;

-- total salary  find  :  salary  + commission_amt  -----> 24000 + 0 =24000  ---->10500 + 2100 ---->12600

-- 7.COUNT THOSE WHO WORKS IN DEPARTMENT 50

select * from  employees;

select count(*)  
from  employees 
where  department_id =50 ;

select count(*)
from  employees 
where  manager_id =124 ;

select department_id  from employees;

-- distinct   --- remove  the  duplicate  value  
select distinct(department_id) 
from  employees ;

 -- case when  : 
 /* 
	CASE 
		WHEN condition1 THEN result1
		WHEN condition2 THEN result2
		ELSE default_result -- Optional; returns NULL if omitted
END 
	if department_id =20 :
		print(salary +2000)
	elif department_id =50 :
		print(salary +1500)
	elif department_id =80 :
		print(salary +1000)
	else :
		print(salary + 500)
 */ 
 
 -- 2. INCREMENT IS BASED ON DEPARTMENT_ID : 20 +2000 , 50 +1500 , 80 +1000 , REMAINING +500 ---->case when 

select first_name , salary ,department_id ,
case 
	when department_id =20 then salary + 2000 
	when department_id =50 then salary +1500
    when department_id =80 then salary +1000 
    else salary +500 
end as inc_salary
from employees;

select first_name , salary ,department_id ,
case DEPARTMENT_ID when  20 then salary +2000
						 when 50 then salary +1500 
						 when 80 then salary +1000
						else salary +500	
		
end as inc_salary;

-- 3. MANAGER_ID : 100 40% , 124 +1500 , 149 20% , REMAINING 12.5%

select first_name , salary ,manager_id ,
case manager_ID when  100 then salary + (salary * 0.40)
						 when 124 then salary + 1500 
						 when 149 then salary + (salary * 0.20)
						else salary + (salary * 0.125)	
		
end as inc_salary

from employees;

-- 4. BASED SALARY RANGE : 0-6000 40% , 6001-9000 30% , 9001-13000 20% , REMAINING 10%
-- hint  between 	
-- 5. HW :JOB_ID : IT_PROG MK_MAN +2000 , SA_REP MK_REP AD_ASST +1500 , ST_CLERK AD_VP +1000 , REMAINING +500

/* 
ORDER BY :
1 DISPLAY ALL INFO. OF EMPLOYEES TABLE SORT ROWS ON SALARY COLUMN

2 DISPLAY ALL INFO. OF EMPLOYEES TABLE SORT ON HIRE_DATE COLUMN USING COLUMN POSITION

3 DISPLAY DEPARTMENT_ID , FIRST_NAME SORT ON DEPARTMENT_ID COLUMN (USE COLUMN ALIAS IN ORDER BY CLAUSE)

4 DISPLAY FIRST_NAME , SALARY , SORT ROWS ON DESCENDING ORDER OF SALARY COLUMN

5 DISPLAY LAST_NAME , COMMISSION_PCT IN ASCENDING ORDER OF SECOND COLUMN (USE ASC KEY WORD)

6 DISPLAY FIRST_NAME , COMMISSION_PCT IN DESCENDING ORDER OF SECOND COLUMN (KEEP ALL NULLS AT THE BOTTOM)
  (USE IS NULL)
  
CASE WHEN  :

1.Display FIRST_NAME, SALARY, and create SALARY_GRADE:

Salary ≥ 15,000 → 'HIGH'
Salary 10,000–14,999 → 'MEDIUM'
Salary 5,000–9,999 → 'LOW'
Below 5,000 → 'VERY LOW'

2.Display FIRST_NAME, DEPARTMENT_ID, SALARY, and calculate BONUS:

Department 20 → Salary + 2,000
Department 50 → Salary + 1,500
Department 80 → Salary + 1,000
Remaining departments → Salary + 500

3.Employee Experience Level
Display FIRST_NAME, HIRE_DATE, and EXPERIENCE_LEVEL:

Hired before 2000 → 'Senior'
Hired between 2000 and 2005 → 'Mid Level'
Hired after 2005 → 'Junior'

Hint: Use YEAR(HIRE_DATE) 

4. Salary Increment Percentage
Display FIRST_NAME, SALARY, and NEW_SALARY:

Salary ≤ 6,000 → increase by 40%
Salary 6,001–9,000 → increase by 30%
Salary 9,001–13,000 → increase by 20%
Above 13,000 → increase by 10%

Bonus challenge: Also display the INCREMENT_AMOUNT separately.

*/
 




