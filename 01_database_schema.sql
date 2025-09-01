-- Employee Payroll Database Schema
-- Created for Data Analytics Project
-- Author: B.Tech Student
-- Date: September 2025

-- Create Database
CREATE DATABASE IF NOT EXISTS employee_payroll_db;
USE employee_payroll_db;

-- =================================================================
-- TABLE 1: DEPARTMENTS
-- =================================================================
CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    dept_head_id INT,
    budget DECIMAL(15,2),
    location VARCHAR(100),
    created_date DATE DEFAULT CURRENT_DATE
);

-- =================================================================
-- TABLE 2: JOB ROLES
-- =================================================================
CREATE TABLE job_roles (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_title VARCHAR(100) NOT NULL,
    dept_id INT,
    min_salary DECIMAL(10,2),
    max_salary DECIMAL(10,2),
    role_description TEXT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- =================================================================
-- TABLE 3: EMPLOYEES
-- =================================================================
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    hire_date DATE NOT NULL,
    dept_id INT,
    role_id INT,
    manager_id INT,
    employment_status ENUM('Active', 'Inactive', 'Terminated') DEFAULT 'Active',
    birth_date DATE,
    address TEXT,
    emergency_contact VARCHAR(100),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (role_id) REFERENCES job_roles(role_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
);

-- =================================================================
-- TABLE 4: SALARY DETAILS
-- =================================================================
CREATE TABLE salary_details (
    salary_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    base_salary DECIMAL(10,2) NOT NULL,
    effective_date DATE NOT NULL,
    salary_type ENUM('Monthly', 'Annual') DEFAULT 'Monthly',
    currency VARCHAR(3) DEFAULT 'INR',
    is_current BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- =================================================================
-- TABLE 5: ATTENDANCE
-- =================================================================
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    attendance_date DATE NOT NULL,
    check_in_time TIME,
    check_out_time TIME,
    hours_worked DECIMAL(4,2),
    overtime_hours DECIMAL(4,2) DEFAULT 0,
    attendance_status ENUM('Present', 'Absent', 'Half Day', 'Holiday', 'Leave') DEFAULT 'Present',
    remarks TEXT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    UNIQUE KEY unique_emp_date (emp_id, attendance_date)
);

-- =================================================================
-- TABLE 6: TAX DEDUCTIONS
-- =================================================================
CREATE TABLE tax_deductions (
    deduction_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    tax_year YEAR,
    income_tax DECIMAL(10,2) DEFAULT 0,
    provident_fund DECIMAL(10,2) DEFAULT 0,
    professional_tax DECIMAL(10,2) DEFAULT 0,
    esi DECIMAL(10,2) DEFAULT 0,
    other_deductions DECIMAL(10,2) DEFAULT 0,
    total_deductions DECIMAL(10,2) GENERATED ALWAYS AS (
        income_tax + provident_fund + professional_tax + esi + other_deductions
    ) STORED,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

-- =================================================================
-- TABLE 7: OVERTIME
-- =================================================================
CREATE TABLE overtime (
    overtime_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    overtime_date DATE,
    hours_worked DECIMAL(4,2),
    hourly_rate DECIMAL(8,2),
    total_amount DECIMAL(10,2) GENERATED ALWAYS AS (hours_worked * hourly_rate) STORED,
    approved_by INT,
    approval_status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending',
    remarks TEXT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (approved_by) REFERENCES employees(emp_id)
);

-- =================================================================
-- TABLE 8: BONUSES
-- =================================================================
CREATE TABLE bonuses (
    bonus_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    bonus_type ENUM('Performance', 'Festival', 'Year-end', 'Achievement', 'Other') NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    bonus_month MONTH,
    bonus_year YEAR,
    reason TEXT,
    approved_by INT,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (approved_by) REFERENCES employees(emp_id)
);

-- =================================================================
-- TABLE 9: LEAVES
-- =================================================================
CREATE TABLE leaves (
    leave_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    leave_type ENUM('Casual', 'Sick', 'Annual', 'Maternity', 'Paternity', 'Emergency') NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    days_taken INT,
    leave_status ENUM('Pending', 'Approved', 'Rejected') DEFAULT 'Pending',
    reason TEXT,
    approved_by INT,
    applied_date DATE DEFAULT CURRENT_DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (approved_by) REFERENCES employees(emp_id)
);

-- =================================================================
-- TABLE 10: PAYROLL TRANSACTIONS
-- =================================================================
CREATE TABLE payroll_transactions (
    payroll_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    payroll_month MONTH,
    payroll_year YEAR,
    base_salary DECIMAL(10,2),
    overtime_amount DECIMAL(10,2) DEFAULT 0,
    bonus_amount DECIMAL(10,2) DEFAULT 0,
    gross_salary DECIMAL(10,2),
    total_deductions DECIMAL(10,2) DEFAULT 0,
    net_salary DECIMAL(10,2),
    payment_date DATE,
    payment_status ENUM('Processing', 'Paid', 'Hold') DEFAULT 'Processing',
    created_by INT,
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (created_by) REFERENCES employees(emp_id),
    UNIQUE KEY unique_emp_payroll (emp_id, payroll_month, payroll_year)
);

-- =================================================================
-- TABLE 11: EMPLOYEE PERFORMANCE
-- =================================================================
CREATE TABLE employee_performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    review_period_start DATE,
    review_period_end DATE,
    performance_score DECIMAL(3,2),
    goals_met INT,
    total_goals INT,
    supervisor_rating DECIMAL(3,2),
    peer_rating DECIMAL(3,2),
    self_rating DECIMAL(3,2),
    comments TEXT,
    reviewed_by INT,
    review_date DATE,
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (reviewed_by) REFERENCES employees(emp_id)
);

-- =================================================================
-- CREATE INDEXES FOR PERFORMANCE OPTIMIZATION
-- =================================================================
CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_emp_role ON employees(role_id);
CREATE INDEX idx_emp_manager ON employees(manager_id);
CREATE INDEX idx_attendance_date ON attendance(attendance_date);
CREATE INDEX idx_attendance_emp ON attendance(emp_id);
CREATE INDEX idx_payroll_date ON payroll_transactions(payroll_year, payroll_month);
CREATE INDEX idx_payroll_emp ON payroll_transactions(emp_id);
CREATE INDEX idx_salary_effective ON salary_details(effective_date);
CREATE INDEX idx_salary_current ON salary_details(is_current);
CREATE INDEX idx_performance_emp ON employee_performance(emp_id);

-- =================================================================
-- CREATE VIEWS FOR SIMPLIFIED ACCESS
-- =================================================================

-- View 1: Current Employee Details
CREATE VIEW current_employee_details AS
SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS full_name,
    e.email,
    e.phone,
    d.dept_name,
    jr.role_title,
    sd.base_salary,
    e.hire_date,
    e.employment_status,
    CONCAT(mgr.first_name, ' ', mgr.last_name) AS manager_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN job_roles jr ON e.role_id = jr.role_id
JOIN salary_details sd ON e.emp_id = sd.emp_id
LEFT JOIN employees mgr ON e.manager_id = mgr.emp_id
WHERE e.employment_status = 'Active' AND sd.is_current = TRUE;

-- View 2: Department Summary
CREATE VIEW department_summary AS
SELECT 
    d.dept_id,
    d.dept_name,
    d.location,
    COUNT(e.emp_id) AS employee_count,
    AVG(sd.base_salary) AS avg_salary,
    SUM(sd.base_salary) AS total_payroll,
    CONCAT(head.first_name, ' ', head.last_name) AS department_head
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.dept_id AND e.employment_status = 'Active'
LEFT JOIN salary_details sd ON e.emp_id = sd.emp_id AND sd.is_current = TRUE
LEFT JOIN employees head ON d.dept_head_id = head.emp_id
GROUP BY d.dept_id, d.dept_name, d.location, head.first_name, head.last_name;

-- =================================================================
-- DATABASE CONSTRAINTS AND TRIGGERS
-- =================================================================

-- Add constraint to ensure salary is positive
ALTER TABLE salary_details ADD CONSTRAINT chk_salary_positive CHECK (base_salary > 0);

-- Add constraint to ensure hire date is not in future
ALTER TABLE employees ADD CONSTRAINT chk_hire_date CHECK (hire_date <= CURDATE());

-- Add constraint to ensure performance score is between 0 and 5
ALTER TABLE employee_performance ADD CONSTRAINT chk_performance_score CHECK (performance_score >= 0 AND performance_score <= 5);

-- =================================================================
-- STORED PROCEDURES (Optional Advanced Features)
-- =================================================================

DELIMITER //

-- Procedure to calculate monthly payroll for an employee
CREATE PROCEDURE CalculateMonthlyPayroll(
    IN emp_id_param INT,
    IN payroll_month_param INT,
    IN payroll_year_param YEAR
)
BEGIN
    DECLARE base_sal DECIMAL(10,2);
    DECLARE overtime_amt DECIMAL(10,2) DEFAULT 0;
    DECLARE bonus_amt DECIMAL(10,2) DEFAULT 0;
    DECLARE deductions DECIMAL(10,2) DEFAULT 0;
    DECLARE gross_sal DECIMAL(10,2);
    DECLARE net_sal DECIMAL(10,2);
    
    -- Get base salary
    SELECT base_salary INTO base_sal
    FROM salary_details 
    WHERE emp_id = emp_id_param AND is_current = TRUE;
    
    -- Calculate overtime amount
    SELECT IFNULL(SUM(total_amount), 0) INTO overtime_amt
    FROM overtime 
    WHERE emp_id = emp_id_param 
      AND MONTH(overtime_date) = payroll_month_param 
      AND YEAR(overtime_date) = payroll_year_param
      AND approval_status = 'Approved';
    
    -- Calculate bonus amount
    SELECT IFNULL(SUM(amount), 0) INTO bonus_amt
    FROM bonuses 
    WHERE emp_id = emp_id_param 
      AND bonus_month = payroll_month_param 
      AND bonus_year = payroll_year_param;
    
    -- Get deductions
    SELECT IFNULL(total_deductions, 0) INTO deductions
    FROM tax_deductions 
    WHERE emp_id = emp_id_param AND tax_year = payroll_year_param;
    
    -- Calculate gross and net salary
    SET gross_sal = base_sal + overtime_amt + bonus_amt;
    SET net_sal = gross_sal - (deductions / 12); -- Monthly deduction
    
    -- Insert payroll transaction
    INSERT INTO payroll_transactions (
        emp_id, payroll_month, payroll_year, base_salary, 
        overtime_amount, bonus_amount, gross_salary, 
        total_deductions, net_salary, payment_date, payment_status
    ) VALUES (
        emp_id_param, payroll_month_param, payroll_year_param, base_sal,
        overtime_amt, bonus_amt, gross_sal,
        (deductions / 12), net_sal, CURDATE(), 'Processing'
    )
    ON DUPLICATE KEY UPDATE
        base_salary = base_sal,
        overtime_amount = overtime_amt,
        bonus_amount = bonus_amt,
        gross_salary = gross_sal,
        total_deductions = (deductions / 12),
        net_salary = net_sal;
        
END //

DELIMITER ;

-- =================================================================
-- FINAL SETUP COMPLETION
-- =================================================================

-- Enable foreign key checks
SET FOREIGN_KEY_CHECKS = 1;

-- Set proper SQL mode
SET SQL_MODE = 'STRICT_TRANS_TABLES,NO_ZERO_DATE,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO';

-- Commit all changes
COMMIT;

-- Database schema creation completed successfully!
-- =================================================================
-- SUMMARY:
-- Total Tables Created: 11
-- Total Indexes Created: 10  
-- Total Views Created: 2
-- Total Stored Procedures: 1
-- Total Constraints: 3
-- 
-- The database is now ready for data insertion and analysis!
-- =================================================================