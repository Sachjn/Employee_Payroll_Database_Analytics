-- Sample Data for Employee Payroll Database
-- This file contains realistic sample data for testing and analysis
-- Author: B.Tech Data Analytics Student
-- Date: September 2025

USE employee_payroll_db;

-- =================================================================
-- INSERT DEPARTMENTS DATA
-- =================================================================
INSERT INTO departments (dept_name, budget, location) VALUES
('Human Resources', 5000000.00, 'Mumbai'),
('Information Technology', 15000000.00, 'Bangalore'),
('Finance', 8000000.00, 'Delhi'),
('Marketing', 6000000.00, 'Pune'),
('Operations', 10000000.00, 'Chennai'),
('Sales', 12000000.00, 'Hyderabad'),
('Research & Development', 20000000.00, 'Bangalore'),
('Customer Service', 4000000.00, 'Noida');

-- =================================================================
-- INSERT JOB ROLES DATA
-- =================================================================
INSERT INTO job_roles (role_title, dept_id, min_salary, max_salary, role_description) VALUES
-- HR Department Roles
('HR Manager', 1, 80000, 150000, 'Manages HR operations and employee relations'),
('HR Executive', 1, 35000, 60000, 'Handles recruitment and employee onboarding'),
('Payroll Specialist', 1, 40000, 70000, 'Manages payroll processing and compliance'),

-- IT Department Roles  
('Senior Software Engineer', 2, 80000, 180000, 'Develops and maintains software applications'),
('Software Engineer', 2, 50000, 120000, 'Develops software solutions and features'),
('DevOps Engineer', 2, 70000, 160000, 'Manages deployment and infrastructure'),
('Technical Lead', 2, 120000, 250000, 'Leads technical teams and architecture decisions'),
('System Administrator', 2, 45000, 90000, 'Maintains IT infrastructure and systems'),

-- Finance Department Roles
('Finance Manager', 3, 90000, 180000, 'Oversees financial planning and analysis'),
('Senior Accountant', 3, 50000, 90000, 'Handles accounting and financial reporting'),
('Financial Analyst', 3, 45000, 85000, 'Analyzes financial data and trends'),

-- Marketing Department Roles
('Marketing Manager', 4, 75000, 140000, 'Develops marketing strategies and campaigns'),
('Digital Marketing Specialist', 4, 35000, 70000, 'Manages digital marketing initiatives'),
('Content Writer', 4, 25000, 50000, 'Creates marketing content and copy'),

-- Operations Department Roles
('Operations Manager', 5, 85000, 160000, 'Oversees daily operations and processes'),
('Operations Executive', 5, 40000, 75000, 'Executes operational procedures'),

-- Sales Department Roles
('Sales Manager', 6, 80000, 150000, 'Manages sales team and targets'),
('Sales Executive', 6, 30000, 80000, 'Handles client relationships and sales'),
('Business Development Manager', 6, 70000, 130000, 'Develops new business opportunities'),

-- R&D Department Roles
('Research Scientist', 7, 90000, 200000, 'Conducts research and development'),
('Data Scientist', 7, 80000, 180000, 'Analyzes data and builds predictive models'),

-- Customer Service Department Roles
('Customer Service Manager', 8, 60000, 110000, 'Manages customer service operations'),
('Customer Support Executive', 8, 25000, 45000, 'Provides customer support and assistance');

-- =================================================================
-- INSERT EMPLOYEES DATA (24 employees across all departments)
-- =================================================================
INSERT INTO employees (first_name, last_name, email, phone, hire_date, dept_id, role_id, manager_id, birth_date, address, emergency_contact) VALUES
-- HR Department Employees
('Priya', 'Sharma', 'priya.sharma@company.com', '9876543210', '2020-01-15', 1, 1, NULL, '1985-03-12', 'Andheri West, Mumbai, Maharashtra 400058', 'Rajesh Sharma - 9876543211'),
('Amit', 'Kumar', 'amit.kumar@company.com', '9876543212', '2021-05-20', 1, 2, 1, '1990-07-25', 'Bandra East, Mumbai, Maharashtra 400051', 'Preeti Kumar - 9876543213'),
('Sneha', 'Patel', 'sneha.patel@company.com', '9876543214', '2022-03-10', 1, 3, 1, '1988-11-08', 'Juhu, Mumbai, Maharashtra 400049', 'Kiran Patel - 9876543215'),

-- IT Department Employees  
('Rahul', 'Singh', 'rahul.singh@company.com', '9876543216', '2019-08-12', 2, 7, NULL, '1982-05-18', 'Koramangala, Bangalore, Karnataka 560034', 'Sunita Singh - 9876543217'),
('Anisha', 'Gupta', 'anisha.gupta@company.com', '9876543218', '2020-11-05', 2, 4, 4, '1987-09-22', 'Indiranagar, Bangalore, Karnataka 560038', 'Vikram Gupta - 9876543219'),
('Karthik', 'Reddy', 'karthik.reddy@company.com', '9876543220', '2021-02-28', 2, 5, 4, '1991-01-15', 'Whitefield, Bangalore, Karnataka 560066', 'Lakshmi Reddy - 9876543221'),
('Deepika', 'Nair', 'deepika.nair@company.com', '9876543222', '2021-07-14', 2, 6, 4, '1989-04-30', 'Electronic City, Bangalore, Karnataka 560100', 'Suresh Nair - 9876543223'),
('Arjun', 'Mehta', 'arjun.mehta@company.com', '9876543224', '2022-01-20', 2, 5, 4, '1992-12-05', 'BTM Layout, Bangalore, Karnataka 560029', 'Pooja Mehta - 9876543225'),
('Ritu', 'Jain', 'ritu.jain@company.com', '9876543226', '2020-09-18', 2, 8, 4, '1986-08-14', 'HSR Layout, Bangalore, Karnataka 560102', 'Manoj Jain - 9876543227'),

-- Finance Department Employees
('Suresh', 'Agarwal', 'suresh.agarwal@company.com', '9876543228', '2018-04-10', 3, 9, NULL, '1980-02-28', 'Connaught Place, New Delhi, Delhi 110001', 'Kavita Agarwal - 9876543229'),
('Meera', 'Chopra', 'meera.chopra@company.com', '9876543230', '2021-06-15', 3, 10, 10, '1988-10-12', 'Karol Bagh, New Delhi, Delhi 110005', 'Rohit Chopra - 9876543231'),
('Vijay', 'Bansal', 'vijay.bansal@company.com', '9876543232', '2022-02-08', 3, 11, 10, '1990-06-20', 'Lajpat Nagar, New Delhi, Delhi 110024', 'Sonia Bansal - 9876543233'),

-- Marketing Department Employees
('Neha', 'Malhotra', 'neha.malhotra@company.com', '9876543234', '2020-03-25', 4, 12, NULL, '1984-09-18', 'Koregaon Park, Pune, Maharashtra 411001', 'Sanjay Malhotra - 9876543235'),
('Rohan', 'Desai', 'rohan.desai@company.com', '9876543236', '2021-08-12', 4, 13, 13, '1991-03-08', 'Baner, Pune, Maharashtra 411045', 'Priyanka Desai - 9876543237'),
('Kavya', 'Iyer', 'kavya.iyer@company.com', '9876543238', '2022-05-30', 4, 14, 13, '1993-07-15', 'Hinjewadi, Pune, Maharashtra 411057', 'Aditi Iyer - 9876543239'),

-- Operations Department Employees
('Ashok', 'Verma', 'ashok.verma@company.com', '9876543240', '2019-12-08', 5, 15, NULL, '1981-11-25', 'T. Nagar, Chennai, Tamil Nadu 600017', 'Sunita Verma - 9876543241'),
('Divya', 'Rao', 'divya.rao@company.com', '9876543242', '2021-10-22', 5, 16, 16, '1989-05-10', 'Anna Nagar, Chennai, Tamil Nadu 600040', 'Krishna Rao - 9876543243'),

-- Sales Department Employees
('Rajesh', 'Khanna', 'rajesh.khanna@company.com', '9876543244', '2018-07-18', 6, 17, NULL, '1979-04-12', 'Banjara Hills, Hyderabad, Telangana 500034', 'Geeta Khanna - 9876543245'),
('Pooja', 'Sinha', 'pooja.sinha@company.com', '9876543246', '2020-12-03', 6, 18, 18, '1987-08-28', 'Jubilee Hills, Hyderabad, Telangana 500033', 'Anil Sinha - 9876543247'),
('Manoj', 'Tiwari', 'manoj.tiwari@company.com', '9876543248', '2021-04-15', 6, 19, 18, '1988-12-18', 'HITEC City, Hyderabad, Telangana 500081', 'Rekha Tiwari - 9876543249'),

-- R&D Department Employees
('Dr. Sanjay', 'Kulkarni', 'sanjay.kulkarni@company.com', '9876543250', '2017-09-12', 7, 20, NULL, '1978-01-20', 'Jayanagar, Bangalore, Karnataka 560011', 'Smita Kulkarni - 9876543251'),
('Shreya', 'Pandey', 'shreya.pandey@company.com', '9876543252', '2020-05-28', 7, 21, 21, '1985-06-15', 'Malleswaram, Bangalore, Karnataka 560003', 'Abhay Pandey - 9876543253'),

-- Customer Service Department Employees  
('Manish', 'Goyal', 'manish.goyal@company.com', '9876543254', '2019-11-20', 8, 22, NULL, '1983-09-08', 'Sector 18, Noida, Uttar Pradesh 201301', 'Seema Goyal - 9876543255'),
('Riya', 'Shah', 'riya.shah@company.com', '9876543256', '2021-01-12', 8, 23, 23, '1990-04-22', 'Sector 62, Noida, Uttar Pradesh 201309', 'Harsh Shah - 9876543257');

-- =================================================================
-- UPDATE DEPARTMENT HEADS
-- =================================================================
UPDATE departments SET dept_head_id = 1 WHERE dept_id = 1;  -- HR - Priya Sharma
UPDATE departments SET dept_head_id = 4 WHERE dept_id = 2;  -- IT - Rahul Singh
UPDATE departments SET dept_head_id = 10 WHERE dept_id = 3; -- Finance - Suresh Agarwal
UPDATE departments SET dept_head_id = 13 WHERE dept_id = 4; -- Marketing - Neha Malhotra
UPDATE departments SET dept_head_id = 16 WHERE dept_id = 5; -- Operations - Ashok Verma
UPDATE departments SET dept_head_id = 18 WHERE dept_id = 6; -- Sales - Rajesh Khanna
UPDATE departments SET dept_head_id = 21 WHERE dept_id = 7; -- R&D - Dr. Sanjay Kulkarni
UPDATE departments SET dept_head_id = 23 WHERE dept_id = 8; -- Customer Service - Manish Goyal

-- =================================================================
-- INSERT CURRENT SALARY DETAILS FOR ALL EMPLOYEES
-- =================================================================
INSERT INTO salary_details (emp_id, base_salary, effective_date, salary_type, is_current) VALUES
-- HR Department Salaries
(1, 120000, '2020-01-15', 'Monthly', TRUE),   -- Priya Sharma - HR Manager
(2, 45000, '2021-05-20', 'Monthly', TRUE),    -- Amit Kumar - HR Executive
(3, 55000, '2022-03-10', 'Monthly', TRUE),    -- Sneha Patel - Payroll Specialist

-- IT Department Salaries
(4, 180000, '2019-08-12', 'Monthly', TRUE),   -- Rahul Singh - Technical Lead
(5, 95000, '2020-11-05', 'Monthly', TRUE),    -- Anisha Gupta - Senior Software Engineer
(6, 75000, '2021-02-28', 'Monthly', TRUE),    -- Karthik Reddy - Software Engineer
(7, 85000, '2021-07-14', 'Monthly', TRUE),    -- Deepika Nair - DevOps Engineer
(8, 70000, '2022-01-20', 'Monthly', TRUE),    -- Arjun Mehta - Software Engineer
(9, 60000, '2020-09-18', 'Monthly', TRUE),    -- Ritu Jain - System Administrator

-- Finance Department Salaries
(10, 140000, '2018-04-10', 'Monthly', TRUE),  -- Suresh Agarwal - Finance Manager
(11, 65000, '2021-06-15', 'Monthly', TRUE),   -- Meera Chopra - Senior Accountant
(12, 55000, '2022-02-08', 'Monthly', TRUE),   -- Vijay Bansal - Financial Analyst

-- Marketing Department Salaries
(13, 110000, '2020-03-25', 'Monthly', TRUE),  -- Neha Malhotra - Marketing Manager
(14, 50000, '2021-08-12', 'Monthly', TRUE),   -- Rohan Desai - Digital Marketing Specialist
(15, 35000, '2022-05-30', 'Monthly', TRUE),   -- Kavya Iyer - Content Writer

-- Operations Department Salaries
(16, 125000, '2019-12-08', 'Monthly', TRUE),  -- Ashok Verma - Operations Manager
(17, 55000, '2021-10-22', 'Monthly', TRUE),   -- Divya Rao - Operations Executive

-- Sales Department Salaries
(18, 135000, '2018-07-18', 'Monthly', TRUE),  -- Rajesh Khanna - Sales Manager
(19, 60000, '2020-12-03', 'Monthly', TRUE),   -- Pooja Sinha - Sales Executive
(20, 85000, '2021-04-15', 'Monthly', TRUE),   -- Manoj Tiwari - Business Development Manager

-- R&D Department Salaries
(21, 160000, '2017-09-12', 'Monthly', TRUE),  -- Dr. Sanjay Kulkarni - Research Scientist
(22, 120000, '2020-05-28', 'Monthly', TRUE),  -- Shreya Pandey - Data Scientist

-- Customer Service Department Salaries
(23, 80000, '2019-11-20', 'Monthly', TRUE),   -- Manish Goyal - Customer Service Manager
(24, 35000, '2021-01-12', 'Monthly', TRUE);   -- Riya Shah - Customer Support Executive

-- =================================================================
-- INSERT SALARY HISTORY (SHOWING CAREER PROGRESSION)
-- =================================================================
INSERT INTO salary_details (emp_id, base_salary, effective_date, salary_type, is_current) VALUES
-- Historical salaries showing promotions and raises
(1, 100000, '2020-01-15', 'Monthly', FALSE),  -- Priya's previous salary
(1, 110000, '2022-01-01', 'Monthly', FALSE),  -- Priya's mid-level raise
(4, 150000, '2019-08-12', 'Monthly', FALSE),  -- Rahul's previous salary
(4, 165000, '2021-08-01', 'Monthly', FALSE),  -- Rahul's promotion raise
(10, 120000, '2018-04-10', 'Monthly', FALSE), -- Suresh's starting salary
(10, 130000, '2020-04-01', 'Monthly', FALSE), -- Suresh's first raise
(18, 110000, '2018-07-18', 'Monthly', FALSE), -- Rajesh's starting salary
(18, 125000, '2020-07-01', 'Monthly', FALSE), -- Rajesh's promotion
(21, 140000, '2017-09-12', 'Monthly', FALSE), -- Dr. Sanjay's starting salary
(21, 150000, '2020-09-01', 'Monthly', FALSE); -- Dr. Sanjay's raise

-- =================================================================
-- INSERT TAX DEDUCTIONS FOR 2025
-- =================================================================
INSERT INTO tax_deductions (emp_id, tax_year, income_tax, provident_fund, professional_tax, esi, other_deductions) VALUES
(1, 2025, 18000.00, 14400.00, 2400.00, 0.00, 1000.00),     -- Priya Sharma
(2, 2025, 4500.00, 5400.00, 2400.00, 675.00, 500.00),      -- Amit Kumar
(3, 2025, 6600.00, 6600.00, 2400.00, 825.00, 500.00),      -- Sneha Patel
(4, 2025, 35000.00, 21600.00, 2400.00, 0.00, 2000.00),     -- Rahul Singh
(5, 2025, 14250.00, 11400.00, 2400.00, 0.00, 1000.00),     -- Anisha Gupta
(6, 2025, 9000.00, 9000.00, 2400.00, 1125.00, 800.00),     -- Karthik Reddy
(7, 2025, 11900.00, 10200.00, 2400.00, 1275.00, 800.00),   -- Deepika Nair
(8, 2025, 8400.00, 8400.00, 2400.00, 1050.00, 600.00),     -- Arjun Mehta
(9, 2025, 7200.00, 7200.00, 2400.00, 900.00, 600.00),      -- Ritu Jain
(10, 2025, 25200.00, 16800.00, 2400.00, 0.00, 1500.00),    -- Suresh Agarwal
(11, 2025, 7800.00, 7800.00, 2400.00, 975.00, 700.00),     -- Meera Chopra
(12, 2025, 6600.00, 6600.00, 2400.00, 825.00, 600.00),     -- Vijay Bansal
(13, 2025, 16500.00, 13200.00, 2400.00, 0.00, 1200.00),    -- Neha Malhotra
(14, 2025, 6000.00, 6000.00, 2400.00, 750.00, 500.00),     -- Rohan Desai
(15, 2025, 3150.00, 4200.00, 2400.00, 525.00, 300.00),     -- Kavya Iyer
(16, 2025, 18750.00, 15000.00, 2400.00, 0.00, 1300.00),    -- Ashok Verma
(17, 2025, 6600.00, 6600.00, 2400.00, 825.00, 600.00),     -- Divya Rao
(18, 2025, 22950.00, 16200.00, 2400.00, 0.00, 1400.00),    -- Rajesh Khanna
(19, 2025, 7200.00, 7200.00, 2400.00, 900.00, 700.00),     -- Pooja Sinha
(20, 2025, 11900.00, 10200.00, 2400.00, 1275.00, 800.00),  -- Manoj Tiwari
(21, 2025, 32000.00, 19200.00, 2400.00, 0.00, 2000.00),    -- Dr. Sanjay Kulkarni
(22, 2025, 18000.00, 14400.00, 2400.00, 0.00, 1200.00),    -- Shreya Pandey
(23, 2025, 9600.00, 9600.00, 2400.00, 1200.00, 800.00),    -- Manish Goyal
(24, 2025, 3150.00, 4200.00, 2400.00, 525.00, 300.00);     -- Riya Shah

-- =================================================================
-- INSERT SAMPLE OVERTIME RECORDS
-- =================================================================
INSERT INTO overtime (emp_id, overtime_date, hours_worked, hourly_rate, approved_by, approval_status, remarks) VALUES
(5, '2025-08-05', 1.50, 500.00, 4, 'Approved', 'Project deadline work'),
(5, '2025-08-09', 2.50, 500.00, 4, 'Approved', 'Critical bug fixing'),
(7, '2025-07-28', 2.00, 450.00, 4, 'Approved', 'Server maintenance'),
(8, '2025-08-15', 1.00, 400.00, 4, 'Approved', 'Code review session'),
(10, '2025-08-05', 2.00, 750.00, NULL, 'Approved', 'Month-end closing'),
(19, '2025-07-15', 3.00, 300.00, 18, 'Approved', 'Client presentation prep'),
(20, '2025-08-20', 2.50, 400.00, 18, 'Approved', 'Sales proposal preparation'),
(22, '2025-07-20', 1.50, 600.00, 21, 'Approved', 'Research project deadline');

-- =================================================================
-- INSERT SAMPLE BONUSES
-- =================================================================
INSERT INTO bonuses (emp_id, bonus_type, amount, bonus_month, bonus_year, reason, approved_by) VALUES
(4, 'Performance', 25000.00, 7, 2025, 'Excellent project delivery and team leadership', 1),
(5, 'Achievement', 15000.00, 8, 2025, 'Successful product launch', 4),
(10, 'Performance', 20000.00, 6, 2025, 'Outstanding financial analysis and cost optimization', 1),
(13, 'Achievement', 12000.00, 7, 2025, 'Successful marketing campaign launch', 1),
(18, 'Performance', 18000.00, 7, 2025, 'Exceeded sales targets by 25%', 1),
(21, 'Year-end', 30000.00, 12, 2024, 'Research breakthrough and patent filing', 1),
(22, 'Performance', 15000.00, 6, 2025, 'Innovative data analytics solution', 21),
(16, 'Achievement', 10000.00, 8, 2025, 'Process improvement initiative', 1);

-- =================================================================
-- INSERT SAMPLE LEAVE RECORDS
-- =================================================================
INSERT INTO leaves (emp_id, leave_type, start_date, end_date, days_taken, leave_status, reason, approved_by, applied_date) VALUES
(1, 'Annual', '2025-08-07', '2025-08-09', 3, 'Approved', 'Family vacation', 1, '2025-08-01'),
(5, 'Sick', '2025-08-08', '2025-08-08', 1, 'Approved', 'Fever and cold', 4, '2025-08-08'),
(14, 'Casual', '2025-07-22', '2025-07-24', 3, 'Approved', 'Wedding ceremony attendance', 13, '2025-07-18'),
(19, 'Annual', '2025-07-10', '2025-07-12', 3, 'Approved', 'Personal travel', 18, '2025-07-01'),
(24, 'Sick', '2025-08-15', '2025-08-16', 2, 'Approved', 'Medical checkup', 23, '2025-08-14'),
(11, 'Casual', '2025-06-28', '2025-06-28', 1, 'Approved', 'House shifting', 10, '2025-06-25'),
(17, 'Annual', '2025-09-01', '2025-09-05', 5, 'Pending', 'Festival celebration', 16, '2025-08-28');

-- =================================================================
-- INSERT SAMPLE ATTENDANCE RECORDS (August 2025)
-- =================================================================
INSERT INTO attendance (emp_id, attendance_date, check_in_time, check_out_time, hours_worked, overtime_hours, attendance_status) VALUES
-- Sample attendance for key employees
(1, '2025-08-01', '09:00:00', '18:00:00', 8.00, 0.00, 'Present'),
(1, '2025-08-02', '09:15:00', '18:30:00', 8.25, 0.25, 'Present'),
(1, '2025-08-05', '09:00:00', '18:00:00', 8.00, 0.00, 'Present'),
(1, '2025-08-06', '09:00:00', '18:00:00', 8.00, 0.00, 'Present'),
(1, '2025-08-07', NULL, NULL, 0.00, 0.00, 'Leave'),
(1, '2025-08-08', NULL, NULL, 0.00, 0.00, 'Leave'),
(1, '2025-08-09', NULL, NULL, 0.00, 0.00, 'Leave'),

(4, '2025-08-01', '09:30:00', '19:00:00', 8.50, 0.50, 'Present'),
(4, '2025-08-02', '09:00:00', '18:30:00', 8.50, 0.50, 'Present'),
(4, '2025-08-05', '09:15:00', '18:15:00', 8.00, 0.00, 'Present'),
(4, '2025-08-06', '09:00:00', '19:30:00', 9.50, 1.50, 'Present'),

(5, '2025-08-01', '10:00:00', '19:00:00', 8.00, 1.00, 'Present'),
(5, '2025-08-02', '09:45:00', '18:45:00', 8.00, 0.00, 'Present'),
(5, '2025-08-05', '09:30:00', '20:00:00', 9.50, 1.50, 'Present'),
(5, '2025-08-06', '10:00:00', '18:30:00', 7.50, 0.00, 'Present'),
(5, '2025-08-08', NULL, NULL, 0.00, 0.00, 'Sick'),
(5, '2025-08-09', '09:30:00', '21:00:00', 10.50, 2.50, 'Present'),

(10, '2025-08-01', '08:30:00', '17:30:00', 8.00, 0.00, 'Present'),
(10, '2025-08-02', '08:45:00', '17:45:00', 8.00, 0.00, 'Present'),
(10, '2025-08-05', '08:30:00', '19:30:00', 10.00, 2.00, 'Present'),
(10, '2025-08-06', '08:30:00', '17:30:00', 8.00, 0.00, 'Present');

-- =================================================================
-- INSERT SAMPLE EMPLOYEE PERFORMANCE DATA
-- =================================================================
INSERT INTO employee_performance (emp_id, review_period_start, review_period_end, performance_score, goals_met, total_goals, supervisor_rating, peer_rating, self_rating, comments, reviewed_by, review_date) VALUES
(4, '2025-01-01', '2025-06-30', 4.80, 9, 10, 4.90, 4.70, 4.50, 'Exceptional technical leadership and project delivery. Mentored 3 junior developers successfully.', 1, '2025-07-15'),
(5, '2025-01-01', '2025-06-30', 4.20, 8, 10, 4.30, 4.10, 4.00, 'Strong technical performance with consistent delivery. Areas for improvement in client communication.', 4, '2025-07-10'),
(10, '2025-01-01', '2025-06-30', 4.60, 9, 10, 4.70, 4.50, 4.40, 'Outstanding financial analysis and strategic insights. Led successful cost optimization initiative.', 1, '2025-07-12'),
(13, '2025-01-01', '2025-06-30', 4.40, 8, 10, 4.50, 4.30, 4.20, 'Creative marketing strategies and good team collaboration. Increased brand engagement by 40%.', 1, '2025-07-18'),
(18, '2025-01-01', '2025-06-30', 4.70, 9, 10, 4.80, 4.60, 4.50, 'Consistently exceeds sales targets and mentors junior staff. Excellent client relationship management.', 1, '2025-07-20'),
(21, '2025-01-01', '2025-06-30', 4.90, 10, 10, 5.00, 4.80, 4.70, 'Breakthrough research contributions and excellent mentorship. Published 2 research papers.', 1, '2025-07-25'),
(22, '2025-01-01', '2025-06-30', 4.50, 9, 10, 4.60, 4.40, 4.30, 'Innovative data analytics solutions. Developed new predictive models for business forecasting.', 21, '2025-07-22');

-- =================================================================
-- SAMPLE DATA INSERTION COMPLETED SUCCESSFULLY!
-- =================================================================

COMMIT;

-- =================================================================
-- DATA VERIFICATION QUERIES
-- =================================================================
-- Run these queries to verify data insertion:

-- SELECT 'Departments' as Table_Name, COUNT(*) as Record_Count FROM departments
-- UNION ALL
-- SELECT 'Job Roles', COUNT(*) FROM job_roles  
-- UNION ALL
-- SELECT 'Employees', COUNT(*) FROM employees
-- UNION ALL
-- SELECT 'Salary Details', COUNT(*) FROM salary_details
-- UNION ALL
-- SELECT 'Tax Deductions', COUNT(*) FROM tax_deductions
-- UNION ALL
-- SELECT 'Overtime Records', COUNT(*) FROM overtime
-- UNION ALL
-- SELECT 'Bonuses', COUNT(*) FROM bonuses
-- UNION ALL  
-- SELECT 'Leave Records', COUNT(*) FROM leaves
-- UNION ALL
-- SELECT 'Attendance Records', COUNT(*) FROM attendance
-- UNION ALL
-- SELECT 'Performance Reviews', COUNT(*) FROM employee_performance;

-- =================================================================
-- SUMMARY OF INSERTED DATA:
-- - 8 Departments
-- - 23 Job Roles  
-- - 24 Employees
-- - 34 Salary Records (24 current + 10 historical)
-- - 24 Tax Deduction Records
-- - 8 Overtime Records
-- - 8 Bonus Records
-- - 7 Leave Records
-- - 16 Attendance Records
-- - 7 Performance Reviews
-- 
-- Total Records Inserted: 159
-- Database is now ready for comprehensive analytics!
-- =================================================================