-- Non-manager employees: total salary by department
SELECT department_id, SUM(salary) AS total_salary
FROM employees
WHERE employee_id IN (
 SELECT employee_id FROM employees
 MINUS
 SELECT manager_id FROM employees WHERE manager_id IS NOT NULL
)
GROUP BY department_id;

-- Employees and the highest-paid employee(s) in their department
SELECT e.first_name || ' ' || e.last_name AS employee_name,
 d.department_name, h.first_name || ' ' || h.last_name AS highest_paid
FROM employees e JOIN departments d ON d.department_id=e.department_id
JOIN employees h ON h.department_id=e.department_id
WHERE h.salary=(SELECT MAX(x.salary) FROM employees x
 WHERE x.department_id=e.department_id);

-- Job positions held by employees earning above company average
SELECT department_id, COUNT(DISTINCT job_id) AS job_count
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
GROUP BY department_id;

-- Historical employees absent from current employee records
SELECT employee_id FROM job_history
MINUS
SELECT employee_id FROM employees;

-- Salary statistics: run DDL only in a disposable practice schema
CREATE TABLE salary_statistics AS
SELECT department_id, MAX(salary) AS max_salary,
 MIN(salary) AS min_salary, AVG(salary) AS avg_salary
FROM employees GROUP BY department_id;

ALTER TABLE salary_statistics MODIFY avg_salary NUMBER(10,2);
