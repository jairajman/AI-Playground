-- WHY: Run this once to create the database and seed all sample data.
-- Every project uses the same database, so this only needs to run once.
-- Run with: mysql -u your_user -p < shared/setup.sql

CREATE DATABASE IF NOT EXISTS ai_learning;
USE ai_learning;

-- Core table used in all projects (01 through 30)
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    department VARCHAR(100),
    role VARCHAR(100),
    location VARCHAR(100),
    salary DECIMAL(10,2),
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

-- Additional table introduced in Project 08+
CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    budget DECIMAL(12,2),
    head_count_target INT,
    region VARCHAR(100)
);

-- WHY: We use INSERT IGNORE so this script is safe to re-run.
INSERT IGNORE INTO employees VALUES
(1,  'Alice Johnson', 'Technology', 'Engineer', 'New York',       95000,  '2021-03-15', TRUE),
(2,  'Bob Smith',     'Finance',    'Analyst',  'Charlotte',      75000,  '2020-07-01', TRUE),
(3,  'Carol White',   'Technology', 'Manager',  'San Francisco',  120000, '2019-01-10', TRUE),
(4,  'David Lee',     'Risk',       'Analyst',  'New York',       80000,  '2022-05-20', TRUE),
(5,  'Eva Brown',     'Finance',    'Manager',  'Charlotte',      110000, '2018-09-15', TRUE),
(6,  'Frank Chen',    'Technology', 'Engineer', 'New York',       98000,  '2021-11-30', TRUE),
(7,  'Grace Kim',     'Risk',       'Manager',  'San Francisco',  115000, '2020-03-22', TRUE),
(8,  'Henry Park',    'Finance',    'Analyst',  'Charlotte',      72000,  '2023-01-05', TRUE),
(9,  'Iris Davis',    'Technology', 'Engineer', 'San Francisco',  105000, '2022-08-14', TRUE),
(10, 'James Wilson',  'Risk',       'Analyst',  'New York',       78000,  '2021-06-01', FALSE),
(11, 'Karen Moore',   'Technology', 'Engineer', 'Charlotte',      88000,  '2023-03-10', TRUE),
(12, 'Leo Zhang',     'Finance',    'Analyst',  'New York',       82000,  '2022-11-15', TRUE),
(13, 'Maya Patel',    'Risk',       'Engineer', 'San Francisco',  92000,  '2021-09-01', TRUE),
(14, 'Nathan Ross',   'Technology', 'Manager',  'New York',       125000, '2017-05-20', TRUE),
(15, 'Olivia Chen',   'Finance',    'Manager',  'San Francisco',  118000, '2019-08-12', TRUE);

-- Policy and narrative documents — introduced in Project 19 (RAG track)
CREATE TABLE IF NOT EXISTS documents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200),
    content TEXT,
    doc_type VARCHAR(50),
    department VARCHAR(100),
    created_date DATE
);

INSERT IGNORE INTO departments VALUES
(1, 'Technology', 5000000, 20, 'East'),
(2, 'Finance',    3000000, 15, 'Southeast'),
(3, 'Risk',       2500000, 12, 'West');

INSERT IGNORE INTO documents VALUES
(1, 'Q1 Headcount Policy',     'All headcount changes must be approved by CIO before end of quarter.',                            'policy',    'Technology', '2024-01-01'),
(2, 'Attrition Guidelines',    'Voluntary attrition above 5% triggers mandatory review by HR and Finance.',                       'guideline', 'Finance',    '2024-02-01'),
(3, 'Budget Variance Rules',   'Variances above 10% of approved budget require CFO escalation.',                                  'policy',    'Finance',    '2024-01-15'),
(4, 'Contractor Policy',       'Contractor to employee ratio must not exceed 30% in any department.',                             'policy',    'Risk',       '2024-03-01'),
(5, 'Workforce Planning Guide','Annual workforce planning cycle begins in October each year.',                                     'guideline', 'Technology', '2024-01-01');
