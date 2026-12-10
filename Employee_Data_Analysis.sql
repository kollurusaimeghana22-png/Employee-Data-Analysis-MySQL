-- ===================================================
-- PROJECT:EMPLOYEE DATA ANALYSIS USING MYSQL
-- DATABASE:practice_db;
-- ===================================================

USE practice_db;
-- Part 1 — Department analysis
-- Q1. Calculate the total salary paid by each department.
SELECT departments.department_name,SUM(employees.salary) AS total_salary FROM employees
JOIN departments ON employees.department = departments.department_name GROUP BY departments.department_name;

-- Q2. Find the department with the highest total salary.
SELECT departments.department_name,SUM(employees.salary) AS total_salary FROM employees JOIN departments ON employees.department = departments.department_name GROUP BY departments.department_name
ORDER BY total_salary DESC LIMIT 1;

-- Q3. Calculate the number of employees in each department.
SELECT department,COUNT(*) AS employee_count FROM employees GROUP BY department;

-- Q4. Find the department with the highest employee count.
SELECT department,COUNT(*) AS employee_count FROM employees GROUP BY department ORDER BY employee_count DESC LIMIT 1;

-- Q5. Find employees earning more than the overall average salary.
SELECT employee_name, salary FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);

-- Q6. Find IT employees earning more than ₹30,000.
SELECT employee_name, department, salary FROM employees WHERE department = 'IT' AND salary > 30000;

-- Q7. Find departments whose average salary is greater than ₹30,000.
SELECT department,AVG(salary) AS average_salary FROM employees GROUP BY department HAVING AVG(salary) > 30000;

-- Q8. Find employees who don't have a matching department record.
SELECT employees.employee_name,employees.department FROM employees LEFT JOIN departments ON employees.department = departments.department_name
WHERE departments.department_name IS NULL;

-- Q9. Find departments that have no employees.
SELECT departments.department_name,employees.employee_name FROM employees RIGHT JOIN departments ON employees.department = departments.department_name
WHERE employees.employee_ID IS NULL;

-- Q10. Find employees whose salary is NULL.
SELECT employee_name, salary FROM employees WHERE salary IS NULL;

-- Q11. Replace NULL salary values with zero in the displayed result.
SELECT employee_name,IFNULL(salary, 0) AS salary FROM employees WHERE salary IS NULL;

-- Q12. Count employees earning more than ₹30,000.
SELECT COUNT(*) AS employee_count FROM employees WHERE salary > 30000;

-- Q13. Find the minimum salary in each department.
SELECT department,MIN(salary) AS minimum_salary FROM employees GROUP BY department;

-- Q14. Find the maximum salary in each department.
SELECT department,MAX(salary) AS maximum_salary FROM employees GROUP BY department;

-- Q15. Categorise employees based on their salary using CASE.
SELECT employee_name,salary,
       CASE
           WHEN salary IS NULL THEN 'Not Available'
           WHEN salary >= 35000 THEN 'HIGH'
           WHEN salary BETWEEN 25000 AND 34999 THEN 'MEDIUM'
           ELSE 'LOW'
       END AS salary_category FROM employees;
       
 -- Q16. Display all departments with their employee counts, including departments with zero employees
 SELECT departments.department_name,COUNT(employees.employee_ID) AS employee_count FROM employees RIGHT JOIN departments ON employees.department = departments.department_name
GROUP BY departments.department_name;

-- Q17. Find departments whose average salary is greater than the overall company average salary.
SELECT department,AVG(salary) AS average_salary
FROM employees GROUP BY department HAVING AVG(salary) > (SELECT AVG(salary) FROM employees);