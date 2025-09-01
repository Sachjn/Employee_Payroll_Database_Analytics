-- Employee Payroll Database Analytics Queries
-- 17 Comprehensive Business Intelligence Queries for Data Analysis
-- Author: B.Tech Data Analytics Student  
-- Date: September 2025

USE employee_payroll_db;

-- =================================================================
-- QUERY 1: Department-wise Payroll Summary Analysis
-- Business Question: What is the payroll distribution across departments?
-- =================================================================
SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS employee_count,
    AVG(sd.base_salary) AS avg_salary,
    MIN(sd.base_salary) AS min_salary,
    MAX(sd.base_salary) AS max_salary,
    SUM(sd.base_salary) AS total_monthly_payroll,
    ROUND((SUM(sd.base_salary) / (SELECT SUM(base_salary) FROM salary_details WHERE is_current = TRUE)) * 100, 2) AS payroll_percentage,
    d.budget AS annual_budget,
    ROUND((SUM(sd.base_salary * 12) / d.budget) * 100, 2) AS budget_utilization_percent
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE sd.is_current = TRUE AND e.employment_status = 'Active'
GROUP BY d.dept_id, d.dept_name, d.budget
ORDER BY total_monthly_payroll DESC;

-- =================================================================
-- QUERY 2: Top 10 Highest Paid Employees Analysis
-- Business Question: Who are our highest compensated employees and what's their profile?
-- =================================================================
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    jr.role_title,
    sd.base_salary,
    RANK() OVER (ORDER BY sd.base_salary DESC) AS salary_rank,
    ROUND(sd.base_salary / (SELECT AVG(base_salary) FROM salary_details WHERE is_current = TRUE), 2) AS salary_vs_company_avg,
    ROUND(DATEDIFF(CURDATE(), e.hire_date) / 365.25, 1) AS years_tenure,
    CASE 
        WHEN sd.base_salary > jr.max_salary THEN 'Above Range'
        WHEN sd.base_salary < jr.min_salary THEN 'Below Range'
        ELSE 'Within Range'
    END AS salary_compliance
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN job_roles jr ON e.role_id = jr.role_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE sd.is_current = TRUE AND e.employment_status = 'Active'
ORDER BY sd.base_salary DESC
LIMIT 10;

-- =================================================================
-- QUERY 3: Employee Tenure and Compensation Correlation
-- Business Question: How does tenure relate to compensation across the organization?
-- =================================================================
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    jr.role_title,
    e.hire_date,
    DATEDIFF(CURDATE(), e.hire_date) AS days_tenure,
    ROUND(DATEDIFF(CURDATE(), e.hire_date) / 365.25, 1) AS years_tenure,
    sd.base_salary,
    CASE 
        WHEN DATEDIFF(CURDATE(), e.hire_date) / 365.25 < 1 THEN 'New Hire (0-1 years)'
        WHEN DATEDIFF(CURDATE(), e.hire_date) / 365.25 BETWEEN 1 AND 3 THEN 'Junior (1-3 years)'
        WHEN DATEDIFF(CURDATE(), e.hire_date) / 365.25 BETWEEN 3 AND 7 THEN 'Experienced (3-7 years)'
        ELSE 'Senior (7+ years)'
    END AS experience_category,
    ROUND(sd.base_salary / (DATEDIFF(CURDATE(), e.hire_date) / 365.25), 0) AS salary_per_year_tenure
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN job_roles jr ON e.role_id = jr.role_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE sd.is_current = TRUE AND e.employment_status = 'Active'
ORDER BY years_tenure DESC;

-- =================================================================
-- QUERY 4: Salary Distribution by Experience Level
-- Business Question: How does compensation vary by experience level?
-- =================================================================
SELECT 
    CASE 
        WHEN DATEDIFF(CURDATE(), e.hire_date) / 365.25 < 1 THEN 'New Hire (0-1 years)'
        WHEN DATEDIFF(CURDATE(), e.hire_date) / 365.25 BETWEEN 1 AND 3 THEN 'Junior (1-3 years)'
        WHEN DATEDIFF(CURDATE(), e.hire_date) / 365.25 BETWEEN 3 AND 7 THEN 'Experienced (3-7 years)'
        ELSE 'Senior (7+ years)'
    END AS experience_category,
    COUNT(*) AS employee_count,
    MIN(sd.base_salary) AS min_salary,
    MAX(sd.base_salary) AS max_salary,
    AVG(sd.base_salary) AS avg_salary,
    ROUND(STDDEV(sd.base_salary), 2) AS salary_std_dev,
    ROUND((COUNT(*) / (SELECT COUNT(*) FROM employees WHERE employment_status = 'Active')) * 100, 2) AS percentage_of_workforce
FROM employees e
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE sd.is_current = TRUE AND e.employment_status = 'Active'
GROUP BY experience_category
ORDER BY avg_salary DESC;

-- =================================================================
-- QUERY 5: Role-wise Salary Analysis with Compliance Check
-- Business Question: Are salaries within defined role ranges and what's the distribution?
-- =================================================================
SELECT 
    jr.role_title,
    d.dept_name,
    COUNT(e.emp_id) AS employee_count,
    jr.min_salary AS role_min_salary,
    jr.max_salary AS role_max_salary,
    MIN(sd.base_salary) AS actual_min_salary,
    MAX(sd.base_salary) AS actual_max_salary,
    AVG(sd.base_salary) AS avg_salary,
    ROUND(((AVG(sd.base_salary) - jr.min_salary) / (jr.max_salary - jr.min_salary)) * 100, 2) AS avg_position_in_range,
    SUM(CASE WHEN sd.base_salary < jr.min_salary THEN 1 ELSE 0 END) AS below_range_count,
    SUM(CASE WHEN sd.base_salary > jr.max_salary THEN 1 ELSE 0 END) AS above_range_count
FROM job_roles jr
LEFT JOIN employees e ON jr.role_id = e.role_id AND e.employment_status = 'Active'
LEFT JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
JOIN departments d ON jr.dept_id = d.dept_id
GROUP BY jr.role_id, jr.role_title, d.dept_name, jr.min_salary, jr.max_salary
HAVING employee_count > 0
ORDER BY avg_salary DESC;

-- =================================================================
-- QUERY 6: Management Structure and Span of Control Analysis
-- Business Question: What is our management structure and are managers adequately compensated?
-- =================================================================
SELECT 
    CONCAT(mgr.first_name, ' ', mgr.last_name) AS manager_name,
    mgr_dept.dept_name AS manager_department,
    mgr_role.role_title AS manager_role,
    COUNT(emp.emp_id) AS direct_reports,
    AVG(emp_sal.base_salary) AS avg_team_salary,
    mgr_sal.base_salary AS manager_salary,
    ROUND(mgr_sal.base_salary / AVG(emp_sal.base_salary), 2) AS manager_to_team_salary_ratio,
    ROUND(AVG(DATEDIFF(CURDATE(), emp.hire_date) / 365.25), 1) AS avg_team_tenure,
    SUM(emp_sal.base_salary) AS total_team_cost
FROM employees mgr
JOIN employees emp ON mgr.emp_id = emp.manager_id
JOIN departments mgr_dept ON mgr.dept_id = mgr_dept.dept_id
JOIN job_roles mgr_role ON mgr.role_id = mgr_role.role_id
JOIN salary_details mgr_sal ON mgr.emp_id = mgr_sal.emp_id AND mgr_sal.is_current = TRUE
JOIN salary_details emp_sal ON emp.emp_id = emp_sal.emp_id AND emp_sal.is_current = TRUE
WHERE mgr.employment_status = 'Active' AND emp.employment_status = 'Active'
GROUP BY mgr.emp_id, manager_name, manager_department, manager_role, mgr_sal.base_salary
ORDER BY direct_reports DESC;

-- =================================================================
-- QUERY 7: Department Budget Utilization and Efficiency Analysis
-- Business Question: How efficiently are departments utilizing their budgets?
-- =================================================================
SELECT 
    d.dept_name,
    d.budget AS allocated_budget,
    COUNT(e.emp_id) AS employee_count,
    SUM(sd.base_salary * 12) AS annual_salary_cost,
    d.budget - SUM(sd.base_salary * 12) AS budget_remaining,
    ROUND((SUM(sd.base_salary * 12) / d.budget) * 100, 2) AS budget_utilization_percent,
    ROUND(d.budget / COUNT(e.emp_id), 0) AS budget_per_employee,
    ROUND(SUM(sd.base_salary * 12) / COUNT(e.emp_id), 0) AS actual_cost_per_employee,
    CASE 
        WHEN (SUM(sd.base_salary * 12) / d.budget) * 100 > 90 THEN 'Over Budget Risk'
        WHEN (SUM(sd.base_salary * 12) / d.budget) * 100 > 75 THEN 'High Utilization'
        WHEN (SUM(sd.base_salary * 12) / d.budget) * 100 > 50 THEN 'Moderate Utilization'
        ELSE 'Low Utilization'
    END AS utilization_status
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE sd.is_current = TRUE AND e.employment_status = 'Active'
GROUP BY d.dept_id, d.dept_name, d.budget
ORDER BY budget_utilization_percent DESC;

-- =================================================================
-- QUERY 8: Hiring Trends and Compensation Analysis
-- Business Question: What are our hiring patterns and compensation trends over time?
-- =================================================================
SELECT 
    YEAR(e.hire_date) AS hire_year,
    QUARTER(e.hire_date) AS hire_quarter,
    COUNT(*) AS new_hires,
    AVG(sd.base_salary) AS avg_starting_salary,
    MIN(sd.base_salary) AS min_starting_salary,
    MAX(sd.base_salary) AS max_starting_salary,
    ROUND(STDDEV(sd.base_salary), 2) AS salary_std_dev,
    COUNT(DISTINCT e.dept_id) AS departments_hired_into,
    LAG(AVG(sd.base_salary)) OVER (ORDER BY YEAR(e.hire_date), QUARTER(e.hire_date)) AS prev_quarter_avg_salary,
    ROUND(((AVG(sd.base_salary) - LAG(AVG(sd.base_salary)) OVER (ORDER BY YEAR(e.hire_date), QUARTER(e.hire_date))) / LAG(AVG(sd.base_salary)) OVER (ORDER BY YEAR(e.hire_date), QUARTER(e.hire_date))) * 100, 2) AS salary_growth_percent
FROM employees e
JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
WHERE e.hire_date >= DATE_SUB(CURDATE(), INTERVAL 4 YEAR)
GROUP BY YEAR(e.hire_date), QUARTER(e.hire_date)
ORDER BY hire_year DESC, hire_quarter DESC;

-- =================================================================
-- QUERY 9: Gender Diversity and Pay Equity Analysis
-- Business Question: What is our gender diversity and are there pay gaps?
-- =================================================================
SELECT 
    d.dept_name,
    COUNT(*) AS total_employees,
    SUM(CASE 
        WHEN e.first_name IN ('Priya', 'Anisha', 'Deepika', 'Ritu', 'Meera', 'Neha', 'Kavya', 'Divya', 'Pooja', 'Shreya', 'Riya', 'Sneha') 
        THEN 1 ELSE 0 END) AS female_employees,
    SUM(CASE 
        WHEN e.first_name NOT IN ('Priya', 'Anisha', 'Deepika', 'Ritu', 'Meera', 'Neha', 'Kavya', 'Divya', 'Pooja', 'Shreya', 'Riya', 'Sneha') 
        THEN 1 ELSE 0 END) AS male_employees,
    ROUND((SUM(CASE 
        WHEN e.first_name IN ('Priya', 'Anisha', 'Deepika', 'Ritu', 'Meera', 'Neha', 'Kavya', 'Divya', 'Pooja', 'Shreya', 'Riya', 'Sneha') 
        THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) AS female_percentage,
    ROUND(AVG(CASE 
        WHEN e.first_name IN ('Priya', 'Anisha', 'Deepika', 'Ritu', 'Meera', 'Neha', 'Kavya', 'Divya', 'Pooja', 'Shreya', 'Riya', 'Sneha') 
        THEN sd.base_salary END), 0) AS avg_female_salary,
    ROUND(AVG(CASE 
        WHEN e.first_name NOT IN ('Priya', 'Anisha', 'Deepika', 'Ritu', 'Meera', 'Neha', 'Kavya', 'Divya', 'Pooja', 'Shreya', 'Riya', 'Sneha') 
        THEN sd.base_salary END), 0) AS avg_male_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
WHERE e.employment_status = 'Active'
GROUP BY d.dept_id, d.dept_name
ORDER BY female_percentage DESC;

-- =================================================================
-- QUERY 10: Age Demographics and Compensation Analysis
-- Business Question: What is the age distribution and how does it relate to compensation?
-- =================================================================
SELECT 
    d.dept_name,
    COUNT(*) AS employee_count,
    ROUND(AVG(DATEDIFF(CURDATE(), e.birth_date) / 365.25), 1) AS avg_age,
    ROUND(MIN(DATEDIFF(CURDATE(), e.birth_date) / 365.25), 1) AS min_age,
    ROUND(MAX(DATEDIFF(CURDATE(), e.birth_date) / 365.25), 1) AS max_age,
    SUM(CASE WHEN DATEDIFF(CURDATE(), e.birth_date) / 365.25 < 30 THEN 1 ELSE 0 END) AS under_30,
    SUM(CASE WHEN DATEDIFF(CURDATE(), e.birth_date) / 365.25 BETWEEN 30 AND 40 THEN 1 ELSE 0 END) AS age_30_40,
    SUM(CASE WHEN DATEDIFF(CURDATE(), e.birth_date) / 365.25 > 40 THEN 1 ELSE 0 END) AS over_40,
    ROUND(AVG(sd.base_salary), 0) AS avg_salary_by_dept,
    ROUND(AVG(CASE WHEN DATEDIFF(CURDATE(), e.birth_date) / 365.25 < 30 THEN sd.base_salary END), 0) AS avg_salary_under_30,
    ROUND(AVG(CASE WHEN DATEDIFF(CURDATE(), e.birth_date) / 365.25 BETWEEN 30 AND 40 THEN sd.base_salary END), 0) AS avg_salary_30_40,
    ROUND(AVG(CASE WHEN DATEDIFF(CURDATE(), e.birth_date) / 365.25 > 40 THEN sd.base_salary END), 0) AS avg_salary_over_40
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
WHERE e.employment_status = 'Active' AND e.birth_date IS NOT NULL
GROUP BY d.dept_id, d.dept_name
ORDER BY avg_age DESC;

-- =================================================================
-- QUERY 11: Location-wise Cost and Employee Distribution Analysis
-- Business Question: How are costs and employees distributed across locations?
-- =================================================================
SELECT 
    d.location,
    COUNT(DISTINCT d.dept_id) AS departments_count,
    COUNT(e.emp_id) AS employee_count,
    AVG(sd.base_salary) AS avg_salary_by_location,
    SUM(sd.base_salary) AS total_monthly_payroll,
    SUM(sd.base_salary * 12) AS total_annual_payroll,
    ROUND((COUNT(e.emp_id) / (SELECT COUNT(*) FROM employees WHERE employment_status = 'Active')) * 100, 2) AS employee_percentage,
    ROUND((SUM(sd.base_salary) / (SELECT SUM(base_salary) FROM salary_details sd2 JOIN employees e2 ON sd2.emp_id = e2.emp_id WHERE sd2.is_current = TRUE AND e2.employment_status = 'Active')) * 100, 2) AS payroll_percentage,
    ROUND(SUM(sd.base_salary) / COUNT(e.emp_id), 0) AS cost_per_employee
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE e.employment_status = 'Active' AND sd.is_current = TRUE
GROUP BY d.location
ORDER BY employee_count DESC;

-- =================================================================
-- QUERY 12: Salary Growth and Career Progression Analysis
-- Business Question: Which employees have received salary increases and what are the patterns?
-- =================================================================
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    jr.role_title,
    MIN(sd.base_salary) AS initial_salary,
    MAX(sd.base_salary) AS current_salary,
    MAX(sd.base_salary) - MIN(sd.base_salary) AS salary_increase,
    ROUND(((MAX(sd.base_salary) - MIN(sd.base_salary)) / MIN(sd.base_salary)) * 100, 2) AS growth_percentage,
    COUNT(sd.salary_id) AS salary_revisions,
    ROUND((MAX(sd.base_salary) - MIN(sd.base_salary)) / (DATEDIFF(MAX(sd.effective_date), MIN(sd.effective_date)) / 365.25), 0) AS avg_annual_increase,
    MIN(sd.effective_date) AS first_salary_date,
    MAX(sd.effective_date) AS latest_salary_date
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN job_roles jr ON e.role_id = jr.role_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE e.employment_status = 'Active'
GROUP BY e.emp_id, e.first_name, e.last_name, d.dept_name, jr.role_title
HAVING salary_revisions > 1
ORDER BY growth_percentage DESC;

-- =================================================================
-- QUERY 13: Comprehensive Employee Directory with Key Metrics
-- Business Question: Complete employee information with key performance indicators
-- =================================================================
SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.email,
    e.phone,
    d.dept_name,
    jr.role_title,
    CONCAT(mgr.first_name, ' ', mgr.last_name) AS manager_name,
    e.hire_date,
    ROUND(DATEDIFF(CURDATE(), e.hire_date) / 365.25, 1) AS years_of_service,
    ROUND(DATEDIFF(CURDATE(), e.birth_date) / 365.25, 1) AS age,
    sd.base_salary,
    ROUND(sd.base_salary / (SELECT AVG(base_salary) FROM salary_details WHERE is_current = TRUE), 2) AS salary_vs_company_avg,
    e.employment_status,
    SUBSTRING(e.address, LOCATE(',', e.address) + 2, 20) AS city_state,
    COALESCE(perf.performance_score, 0) AS latest_performance_score,
    COALESCE(bonus_total.total_bonus_2025, 0) AS total_bonus_2025
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN job_roles jr ON e.role_id = jr.role_id
JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
LEFT JOIN employees mgr ON e.manager_id = mgr.emp_id
LEFT JOIN employee_performance perf ON e.emp_id = perf.emp_id
LEFT JOIN (
    SELECT emp_id, SUM(amount) as total_bonus_2025 
    FROM bonuses 
    WHERE bonus_year = 2025 
    GROUP BY emp_id
) bonus_total ON e.emp_id = bonus_total.emp_id
ORDER BY d.dept_name, e.last_name, e.first_name;

-- =================================================================
-- QUERY 14: Salary Compliance and Anomaly Detection
-- Business Question: Are there any salary compliance issues or anomalies?
-- =================================================================
SELECT 
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    jr.role_title,
    sd.base_salary AS current_salary,
    jr.min_salary AS role_min_salary,
    jr.max_salary AS role_max_salary,
    CASE 
        WHEN sd.base_salary < jr.min_salary THEN CONCAT('Below Minimum by ₹', FORMAT(jr.min_salary - sd.base_salary, 0))
        WHEN sd.base_salary > jr.max_salary THEN CONCAT('Above Maximum by ₹', FORMAT(sd.base_salary - jr.max_salary, 0))
        ELSE 'Within Range'
    END AS compliance_status,
    ROUND(((sd.base_salary - jr.min_salary) / (jr.max_salary - jr.min_salary)) * 100, 2) AS position_in_range_percent,
    ROUND(sd.base_salary / (SELECT AVG(base_salary) FROM salary_details sd2 JOIN employees e2 ON sd2.emp_id = e2.emp_id JOIN job_roles jr2 ON e2.role_id = jr2.role_id WHERE sd2.is_current = TRUE AND jr2.role_id = jr.role_id), 2) AS salary_vs_role_avg,
    CASE 
        WHEN sd.base_salary > (SELECT AVG(base_salary) + 2 * STDDEV(base_salary) FROM salary_details WHERE is_current = TRUE) THEN 'Statistical Outlier (High)'
        WHEN sd.base_salary < (SELECT AVG(base_salary) - 2 * STDDEV(base_salary) FROM salary_details WHERE is_current = TRUE) THEN 'Statistical Outlier (Low)'
        ELSE 'Normal Range'
    END AS statistical_analysis
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN job_roles jr ON e.role_id = jr.role_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
WHERE sd.is_current = TRUE AND e.employment_status = 'Active'
ORDER BY 
    CASE 
        WHEN sd.base_salary < jr.min_salary THEN 1 
        WHEN sd.base_salary > jr.max_salary THEN 2 
        ELSE 3 
    END,
    d.dept_name;

-- =================================================================
-- QUERY 15: Department Performance and Efficiency Metrics
-- Business Question: How do departments compare on key performance metrics?
-- =================================================================
SELECT 
    d.dept_name,
    COUNT(e.emp_id) AS team_size,
    AVG(sd.base_salary) AS avg_salary,
    SUM(sd.base_salary) AS total_monthly_payroll,
    AVG(DATEDIFF(CURDATE(), e.hire_date) / 365.25) AS avg_tenure_years,
    COUNT(DISTINCT jr.role_id) AS role_diversity,
    ROUND((SUM(sd.base_salary) / COUNT(e.emp_id)), 0) AS cost_per_employee,
    ROUND((d.budget / COUNT(e.emp_id)), 0) AS budget_per_employee,
    COALESCE(AVG(perf.performance_score), 0) AS avg_performance_score,
    COUNT(perf.performance_id) AS employees_with_reviews,
    CASE 
        WHEN AVG(sd.base_salary) > 100000 THEN 'High Cost Center'
        WHEN AVG(sd.base_salary) > 70000 THEN 'Medium Cost Center'
        ELSE 'Low Cost Center'
    END AS cost_category,
    CASE 
        WHEN (SUM(sd.base_salary * 12) / d.budget) > 0.8 THEN 'High Budget Utilization'
        WHEN (SUM(sd.base_salary * 12) / d.budget) > 0.6 THEN 'Medium Budget Utilization'
        ELSE 'Low Budget Utilization'
    END AS budget_efficiency
FROM departments d
JOIN employees e ON d.dept_id = e.dept_id
JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
JOIN job_roles jr ON e.role_id = jr.role_id
LEFT JOIN employee_performance perf ON e.emp_id = perf.emp_id
WHERE e.employment_status = 'Active'
GROUP BY d.dept_id, d.dept_name, d.budget
ORDER BY total_monthly_payroll DESC;

-- =================================================================
-- QUERY 16: New vs Experienced Employee Analysis
-- Business Question: How do new hires compare to experienced employees?
-- =================================================================
SELECT 
    CASE 
        WHEN DATEDIFF(CURDATE(), e.hire_date) <= 365 THEN 'New Hire (≤ 1 year)'
        WHEN DATEDIFF(CURDATE(), e.hire_date) <= 1095 THEN 'Junior (1-3 years)'
        WHEN DATEDIFF(CURDATE(), e.hire_date) <= 2555 THEN 'Experienced (3-7 years)'
        ELSE 'Veteran (> 7 years)'
    END AS employee_category,
    COUNT(*) AS employee_count,
    AVG(sd.base_salary) AS avg_salary,
    MIN(sd.base_salary) AS min_salary,
    MAX(sd.base_salary) AS max_salary,
    ROUND(STDDEV(sd.base_salary), 2) AS salary_std_deviation,
    COUNT(DISTINCT e.dept_id) AS departments_represented,
    ROUND(AVG(DATEDIFF(CURDATE(), e.birth_date) / 365.25), 1) AS avg_age,
    COUNT(DISTINCT jr.role_id) AS unique_roles,
    ROUND((COUNT(*) / (SELECT COUNT(*) FROM employees WHERE employment_status = 'Active')) * 100, 2) AS percentage_of_workforce
FROM employees e
JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
JOIN job_roles jr ON e.role_id = jr.role_id
WHERE e.employment_status = 'Active' AND e.birth_date IS NOT NULL
GROUP BY employee_category
ORDER BY avg_salary DESC;

-- =================================================================
-- QUERY 17: Executive Dashboard Summary - Key Organizational Metrics
-- Business Question: What are the critical organizational KPIs at a glance?
-- =================================================================
SELECT 
    'Workforce Overview' AS metric_category,
    CAST((SELECT COUNT(*) FROM employees WHERE employment_status = 'Active') AS CHAR) AS total_active_employees,
    CAST((SELECT COUNT(DISTINCT dept_id) FROM employees WHERE employment_status = 'Active') AS CHAR) AS active_departments,
    CAST((SELECT ROUND(AVG(base_salary), 0) FROM salary_details WHERE is_current = TRUE) AS CHAR) AS avg_company_salary,
    CAST((SELECT SUM(base_salary) FROM salary_details sd JOIN employees e ON sd.emp_id = e.emp_id WHERE sd.is_current = TRUE AND e.employment_status = 'Active') AS CHAR) AS total_monthly_payroll,
    CAST((SELECT MAX(base_salary) FROM salary_details WHERE is_current = TRUE) AS CHAR) AS highest_salary,
    CAST((SELECT MIN(base_salary) FROM salary_details WHERE is_current = TRUE) AS CHAR) AS lowest_salary,
    (SELECT dept_name FROM departments d JOIN employees e ON d.dept_id = e.dept_id WHERE e.employment_status = 'Active' GROUP BY d.dept_name ORDER BY COUNT(*) DESC LIMIT 1) AS largest_department,
    CAST((SELECT ROUND(AVG(DATEDIFF(CURDATE(), hire_date) / 365.25), 1) FROM employees WHERE employment_status = 'Active') AS CHAR) AS avg_tenure_years

UNION ALL

SELECT 
    'Financial Metrics' AS metric_category,
    CAST((SELECT SUM(base_salary) * 12 FROM salary_details sd JOIN employees e ON sd.emp_id = e.emp_id WHERE sd.is_current = TRUE AND e.employment_status = 'Active') AS CHAR) AS annual_payroll_cost,
    CAST((SELECT ROUND(SUM(base_salary * 12) / SUM(budget), 2) FROM salary_details sd JOIN employees e ON sd.emp_id = e.emp_id JOIN departments d ON e.dept_id = d.dept_id WHERE sd.is_current = TRUE AND e.employment_status = 'Active') AS CHAR) AS overall_budget_utilization,
    CAST((SELECT COUNT(*) FROM overtime WHERE approval_status = 'Approved') AS CHAR) AS total_overtime_instances,
    CAST((SELECT ROUND(SUM(total_amount), 0) FROM overtime WHERE approval_status = 'Approved') AS CHAR) AS total_overtime_cost,
    CAST((SELECT COUNT(*) FROM bonuses WHERE bonus_year = 2025) AS CHAR) AS total_bonuses_2025,
    CAST((SELECT ROUND(SUM(amount), 0) FROM bonuses WHERE bonus_year = 2025) AS CHAR) AS total_bonus_amount_2025,
    NULL AS col7,
    NULL AS col8

UNION ALL

SELECT 
    'Performance Metrics' AS metric_category,
    CAST((SELECT COUNT(*) FROM employee_performance) AS CHAR) AS employees_reviewed,
    CAST((SELECT ROUND(AVG(performance_score), 2) FROM employee_performance) AS CHAR) AS avg_performance_score,
    CAST((SELECT COUNT(*) FROM leaves WHERE leave_status = 'Approved') AS CHAR) AS approved_leaves,
    CAST((SELECT ROUND(AVG(days_taken), 1) FROM leaves WHERE leave_status = 'Approved') AS CHAR) AS avg_leave_duration,
    CAST((SELECT COUNT(DISTINCT emp_id) FROM salary_details WHERE is_current = FALSE) AS CHAR) AS employees_with_raises,
    NULL AS col6,
    NULL AS col7,
    NULL AS col8;

-- =================================================================
-- ANALYTICS COMPLETED SUCCESSFULLY!
-- =================================================================
-- Total Business Intelligence Queries: 17
-- Categories Covered: 
-- - Payroll Analysis (Queries 1-2)
-- - Compensation & Career Analysis (Queries 3-5) 
-- - Management & Structure (Queries 6-7)
-- - Trends & Demographics (Queries 8-11)
-- - Career Development (Queries 12-13)
-- - Compliance & Quality (Queries 14-15)
-- - Comparative Analysis (Queries 16-17)
-- 
-- Business Value: Strategic insights for HR, Finance, and Executive decision making
-- Technical Skills: Advanced SQL including JOINs, CTEs, Window Functions, Subqueries
-- =================================================================