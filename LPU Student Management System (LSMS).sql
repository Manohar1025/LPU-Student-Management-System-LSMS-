
-- ========== DATABASE AND TABLES CREATION ==========
CREATE DATABASE IF NOT EXISTS LPU_university_records;
USE LPU_university_records;

-- Create Department Table FIRST
CREATE TABLE IF NOT EXISTS department (
    department_id VARCHAR(10) PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

-- Modified University Table:
-- Removed university_id as PRIMARY KEY and added a composite key (university_id, department_id)
CREATE TABLE IF NOT EXISTS university (
    university_id VARCHAR(10),
    university_name VARCHAR(100) NOT NULL,
    department_id VARCHAR(10),
    faculty_count INT,
    PRIMARY KEY (university_id, department_id),
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Faculty Table
CREATE TABLE IF NOT EXISTS faculty (
    faculty_id VARCHAR(10) PRIMARY KEY,
    faculty_name VARCHAR(50) NOT NULL,
    department_id VARCHAR(10),
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Students Table
CREATE TABLE IF NOT EXISTS students (
    student_id VARCHAR(10) PRIMARY KEY,
    student_name VARCHAR(50) NOT NULL,
    department_id VARCHAR(10),
    batch_year YEAR,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Subjects Table
CREATE TABLE IF NOT EXISTS subjects (
    subject_id VARCHAR(10) PRIMARY KEY,
    subject_name VARCHAR(50) NOT NULL,
    department_id VARCHAR(10),
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Faculty_Subject Mapping Table
CREATE TABLE IF NOT EXISTS faculty_subject (
    faculty_id VARCHAR(10),
    subject_id VARCHAR(10),
    PRIMARY KEY(faculty_id, subject_id),
    FOREIGN KEY (faculty_id) REFERENCES faculty(faculty_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Student_Subject Mapping Table
CREATE TABLE IF NOT EXISTS student_subject (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    PRIMARY KEY(student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Marks Table
CREATE TABLE IF NOT EXISTS marks (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    marks_obtained INT,
    max_marks INT,
    PRIMARY KEY(student_id, subject_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(10),
    attendance_date DATE,
    status ENUM('Present','Absent') NOT NULL,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- ========== SAMPLE DATA INSERTION ==========

-- Departments
INSERT INTO department (department_id, department_name) VALUES
('D001', 'Computer Science'),
('D002', 'Mechanical'),
('D003', 'Electrical');

-- Universities (Corrected with composite key approach)
INSERT INTO university (university_id, university_name, department_id, faculty_count) VALUES
('U-0379', 'Lovely Professional University', 'D001', 5),
('U-0379', 'Lovely Professional University', 'D002', 4),
('U-0379', 'Lovely Professional University', 'D003', 3);

-- Faculties
INSERT INTO faculty (faculty_id, faculty_name, department_id) VALUES
('20001', 'Dr. Smith', 'D001'),
('20002', 'Dr. Jones', 'D001'),
('20003', 'Dr. Kumar', 'D002'),
('20004', 'Dr. Patel', 'D002'),
('20005', 'Dr. Singh', 'D003');

-- Students
INSERT INTO students (student_id, student_name, department_id, batch_year) VALUES
('12100001', 'Eeswar', 'D001', 2023),
('12100002', 'Saathvic', 'D001', 2023),
('12100003', 'Manohar', 'D002', 2023),
('12100004', 'Koushik', 'D002', 2023),
('12100005', 'Aman', 'D003', 2023),
('12100006', 'Pramodh', 'D003', 2023),
('12100007', 'Koushik', 'D001', 2023),
('12100008', 'Karthikeya', 'D001', 2023),
('12100009', 'Siddhartha', 'D002', 2023),
('12100010', 'Vijay', 'D002', 2023),
('12100011', 'Mahesh', 'D003', 2023),
('12100012', 'Vamsi', 'D003', 2023),
('12100013', 'Revanth', 'D001', 2023),
('12100014', 'Akhil', 'D001', 2023),
('12100015', 'Abhinay', 'D002', 2023),
('12100016', 'Ganesh', 'D002', 2023),
('12100017', 'Varun', 'D003', 2023),
('12100018', 'Seshu', 'D003', 2023),
('12100019', 'Nandini', 'D001', 2023),
('12100020', 'Kavya', 'D001', 2023);

-- Subjects
INSERT INTO subjects (subject_id, subject_name, department_id) VALUES
('CS101', 'Data Structures', 'D001'),
('CS102', 'Algorithms', 'D001'),
('CS103', 'Operating Systems', 'D001'),
('ME101', 'Thermodynamics', 'D002'),
('ME102', 'Fluid Mechanics', 'D002'),
('EE101', 'Circuit Theory', 'D003'),
('EE102', 'Electromagnetics', 'D003');

-- Faculty_Subject Mapping
INSERT INTO faculty_subject (faculty_id, subject_id) VALUES
('20001', 'CS101'),
('20001', 'CS102'),
('20002', 'CS103'),
('20003', 'ME101'),
('20004', 'ME102'),
('20005', 'EE101'),
('20005', 'EE102');

-- Student_Subject Mapping (assign multiple subjects per student)
INSERT INTO student_subject (student_id, subject_id) VALUES
('12100001', 'CS101'),
('12100001', 'CS102'),
('12100001', 'CS103'),
('12100002', 'CS101'),
('12100002', 'CS103'),
('12100007', 'CS102'),
('12100007', 'CS103'),
('12100019', 'CS101'),
('12100019', 'CS102'),

('12100003', 'ME101'),
('12100003', 'ME102'),
('12100004', 'ME101'),
('12100004', 'ME102'),
('12100009', 'ME101'),
('12100010', 'ME102'),
('12100015', 'ME101'),
('12100016', 'ME102'),

('12100005', 'EE101'),
('12100005', 'EE102'),
('12100006', 'EE101'),
('12100006', 'EE102'),
('12100011', 'EE101'),
('12100012', 'EE102'),
('12100017', 'EE101'),
('12100018', 'EE102');

-- Marks (random values for demonstration)
INSERT INTO marks (student_id, subject_id, marks_obtained, max_marks) VALUES
('12100001', 'CS101', 85, 100),
('12100001', 'CS102', 78, 100),
('12100001', 'CS103', 82, 100),
('12100002', 'CS101', 90, 100),
('12100002', 'CS103', 75, 100),
('12100007', 'CS102', 88, 100),
('12100007', 'CS103', 80, 100),
('12100019', 'CS101', 70, 100),
('12100019', 'CS102', 65, 100),

('12100003', 'ME101', 72, 100),
('12100003', 'ME102', 68, 100),
('12100004', 'ME101', 77, 100),
('12100004', 'ME102', 70, 100),
('12100009', 'ME101', 85, 100),
('12100010', 'ME102', 60, 100),
('12100015', 'ME101', 55, 100),
('12100016', 'ME102', 66, 100),

('12100005', 'EE101', 80, 100),
('12100005', 'EE102', 85, 100),
('12100006', 'EE101', 79, 100),
('12100006', 'EE102', 82, 100),
('12100011', 'EE101', 88, 100),
('12100012', 'EE102', 90, 100),
('12100017', 'EE101', 78, 100),
('12100018', 'EE102', 75, 100);

-- Attendance for 20 days in June 2025 (simple example, student 12100001 present first 10 days, absent next 10)
INSERT INTO attendance (student_id, attendance_date, status) VALUES
-- Student 12100001
('12100001', '2025-06-01', 'Present'),
('12100001', '2025-06-02', 'Absent'),
('12100001', '2025-06-03', 'Present'),
('12100001', '2025-06-04', 'Present'),
('12100001', '2025-06-05', 'Absent'),
('12100001', '2025-06-06', 'Present'),
('12100001', '2025-06-07', 'Absent'),
('12100001', '2025-06-08', 'Present'),
('12100001', '2025-06-09', 'Present'),
('12100001', '2025-06-10', 'Absent'),
('12100001', '2025-06-11', 'Present'),
('12100001', '2025-06-12', 'Present'),
('12100001', '2025-06-13', 'Absent'),
('12100001', '2025-06-14', 'Present'),
('12100001', '2025-06-15', 'Present'),
('12100001', '2025-06-16', 'Absent'),
('12100001', '2025-06-17', 'Present'),
('12100001', '2025-06-18', 'Absent'),
('12100001', '2025-06-19', 'Present'),
('12100001', '2025-06-20', 'Present'),

-- Student 12100002
('12100002', '2025-06-01', 'Absent'),
('12100002', '2025-06-02', 'Absent'),
('12100002', '2025-06-03', 'Present'),
('12100002', '2025-06-04', 'Absent'),
('12100002', '2025-06-05', 'Present'),
('12100002', '2025-06-06', 'Absent'),
('12100002', '2025-06-07', 'Present'),
('12100002', '2025-06-08', 'Present'),
('12100002', '2025-06-09', 'Absent'),
('12100002', '2025-06-10', 'Present'),
('12100002', '2025-06-11', 'Present'),
('12100002', '2025-06-12', 'Absent'),
('12100002', '2025-06-13', 'Absent'),
('12100002', '2025-06-14', 'Present'),
('12100002', '2025-06-15', 'Present'),
('12100002', '2025-06-16', 'Absent'),
('12100002', '2025-06-17', 'Absent'),
('12100002', '2025-06-18', 'Present'),
('12100002', '2025-06-19', 'Present'),
('12100002', '2025-06-20', 'Present'),

-- Student 12100003
('12100003', '2025-06-01', 'Present'),
('12100003', '2025-06-02', 'Present'),
('12100003', '2025-06-03', 'Absent'),
('12100003', '2025-06-04', 'Present'),
('12100003', '2025-06-05', 'Absent'),
('12100003', '2025-06-06', 'Present'),
('12100003', '2025-06-07', 'Present'),
('12100003', '2025-06-08', 'Absent'),
('12100003', '2025-06-09', 'Absent'),
('12100003', '2025-06-10', 'Present'),
('12100003', '2025-06-11', 'Present'),
('12100003', '2025-06-12', 'Absent'),
('12100003', '2025-06-13', 'Present'),
('12100003', '2025-06-14', 'Present'),
('12100003', '2025-06-15', 'Absent'),
('12100003', '2025-06-16', 'Absent'),
('12100003', '2025-06-17', 'Present'),
('12100003', '2025-06-18', 'Present'),
('12100003', '2025-06-19', 'Absent'),
('12100003', '2025-06-20', 'Present'),

-- Student 12100004
('12100004', '2025-06-01', 'Absent'),
('12100004', '2025-06-02', 'Present'),
('12100004', '2025-06-03', 'Absent'),
('12100004', '2025-06-04', 'Present'),
('12100004', '2025-06-05', 'Present'),
('12100004', '2025-06-06', 'Absent'),
('12100004', '2025-06-07', 'Present'),
('12100004', '2025-06-08', 'Absent'),
('12100004', '2025-06-09', 'Present'),
('12100004', '2025-06-10', 'Absent'),
('12100004', '2025-06-11', 'Present'),
('12100004', '2025-06-12', 'Present'),
('12100004', '2025-06-13', 'Absent'),
('12100004', '2025-06-14', 'Absent'),
('12100004', '2025-06-15', 'Present'),
('12100004', '2025-06-16', 'Present'),
('12100004', '2025-06-17', 'Absent'),
('12100004', '2025-06-18', 'Absent'),
('12100004', '2025-06-19', 'Present'),
('12100004', '2025-06-20', 'Present'),

-- Student 12100005
('12100005', '2025-06-01', 'Present'),
('12100005', '2025-06-02', 'Absent'),
('12100005', '2025-06-03', 'Present'),
('12100005', '2025-06-04', 'Absent'),
('12100005', '2025-06-05', 'Present'),
('12100005', '2025-06-06', 'Present'),
('12100005', '2025-06-07', 'Absent'),
('12100005', '2025-06-08', 'Absent'),
('12100005', '2025-06-09', 'Present'),
('12100005', '2025-06-10', 'Present'),
('12100005', '2025-06-11', 'Present'),
('12100005', '2025-06-12', 'Present'),
('12100005', '2025-06-13', 'Absent'),
('12100005', '2025-06-14', 'Absent'),
('12100005', '2025-06-15', 'Absent'),
('12100005', '2025-06-16', 'Present'),
('12100005', '2025-06-17', 'Present'),
('12100005', '2025-06-18', 'Absent'),
('12100005', '2025-06-19', 'Absent'),
('12100005', '2025-06-20', 'Present'),

-- Student 12100006
('12100006', '2025-06-01', 'Absent'),
('12100006', '2025-06-02', 'Present'),
('12100006', '2025-06-03', 'Present'),
('12100006', '2025-06-04', 'Absent'),
('12100006', '2025-06-05', 'Present'),
('12100006', '2025-06-06', 'Present'),
('12100006', '2025-06-07', 'Absent'),
('12100006', '2025-06-08', 'Present'),
('12100006', '2025-06-09', 'Absent'),
('12100006', '2025-06-10', 'Present'),
('12100006', '2025-06-11', 'Present'),
('12100006', '2025-06-12', 'Absent'),
('12100006', '2025-06-13', 'Absent'),
('12100006', '2025-06-14', 'Present'),
('12100006', '2025-06-15', 'Absent'),
('12100006', '2025-06-16', 'Present'),
('12100006', '2025-06-17', 'Present'),
('12100006', '2025-06-18', 'Present'),
('12100006', '2025-06-19', 'Absent'),
('12100006', '2025-06-20', 'Present'),

-- Student 12100007
('12100007', '2025-06-01', 'Present'),
('12100007', '2025-06-02', 'Present'),
('12100007', '2025-06-03', 'Present'),
('12100007', '2025-06-04', 'Absent'),
('12100007', '2025-06-05', 'Absent'),
('12100007', '2025-06-06', 'Present'),
('12100007', '2025-06-07', 'Present'),
('12100007', '2025-06-08', 'Absent'),
('12100007', '2025-06-09', 'Present'),
('12100007', '2025-06-10', 'Absent'),
('12100007', '2025-06-11', 'Present'),
('12100007', '2025-06-12', 'Present'),
('12100007', '2025-06-13', 'Present'),
('12100007', '2025-06-14', 'Absent'),
('12100007', '2025-06-15', 'Absent'),
('12100007', '2025-06-16', 'Present'),
('12100007', '2025-06-17', 'Present'),
('12100007', '2025-06-18', 'Absent'),
('12100007', '2025-06-19', 'Present'),
('12100007', '2025-06-20', 'Absent'),

-- Student 12100008
('12100008', '2025-06-01', 'Absent'),
('12100008', '2025-06-02', 'Present'),
('12100008', '2025-06-03', 'Absent'),
('12100008', '2025-06-04', 'Absent'),
('12100008', '2025-06-05', 'Present'),
('12100008', '2025-06-06', 'Present'),
('12100008', '2025-06-07', 'Present'),
('12100008', '2025-06-08', 'Present'),
('12100008', '2025-06-09', 'Absent'),
('12100008', '2025-06-10', 'Absent'),
('12100008', '2025-06-11', 'Present'),
('12100008', '2025-06-12', 'Present'),
('12100008', '2025-06-13', 'Absent'),
('12100008', '2025-06-14', 'Absent'),
('12100008', '2025-06-15', 'Present'),
('12100008', '2025-06-16', 'Absent'),
('12100008', '2025-06-17', 'Present'),
('12100008', '2025-06-18', 'Present'),
('12100008', '2025-06-19', 'Absent'),
('12100008', '2025-06-20', 'Present'),

-- Student 12100009
('12100009', '2025-06-01', 'Present'),
('12100009', '2025-06-02', 'Absent'),
('12100009', '2025-06-03', 'Present'),
('12100009', '2025-06-04', 'Present'),
('12100009', '2025-06-05', 'Absent'),
('12100009', '2025-06-06', 'Absent'),
('12100009', '2025-06-07', 'Present'),
('12100009', '2025-06-08', 'Present'),
('12100009', '2025-06-09', 'Absent'),
('12100009', '2025-06-10', 'Absent'),
('12100009', '2025-06-11', 'Present'),
('12100009', '2025-06-12', 'Present'),
('12100009', '2025-06-13', 'Absent'),
('12100009', '2025-06-14', 'Present'),
('12100009', '2025-06-15', 'Absent'),
('12100009', '2025-06-16', 'Present'),
('12100009', '2025-06-17', 'Absent'),
('12100009', '2025-06-18', 'Present'),
('12100009', '2025-06-19', 'Present'),
('12100009', '2025-06-20', 'Absent'),

-- Student 12100010
('12100010', '2025-06-01', 'Absent'),
('12100010', '2025-06-02', 'Present'),
('12100010', '2025-06-03', 'Absent'),
('12100010', '2025-06-04', 'Present'),
('12100010', '2025-06-05', 'Present'),
('12100010', '2025-06-06', 'Absent'),
('12100010', '2025-06-07', 'Absent'),
('12100010', '2025-06-08', 'Present'),
('12100010', '2025-06-09', 'Present'),
('12100010', '2025-06-10', 'Absent'),
('12100010', '2025-06-11', 'Present'),
('12100010', '2025-06-12', 'Present'),
('12100010', '2025-06-13', 'Absent'),
('12100010', '2025-06-14', 'Present'),
('12100010', '2025-06-15', 'Absent'),
('12100010', '2025-06-16', 'Present'),
('12100010', '2025-06-17', 'Present'),
('12100010', '2025-06-18', 'Absent'),
('12100010', '2025-06-19', 'Absent'),
('12100010', '2025-06-20', 'Present'),

-- Students 11 to 20 will follow similar varied patterns:

-- Student 12100011
('12100011', '2025-06-01', 'Present'),
('12100011', '2025-06-02', 'Present'),
('12100011', '2025-06-03', 'Absent'),
('12100011', '2025-06-04', 'Present'),
('12100011', '2025-06-05', 'Absent'),
('12100011', '2025-06-06', 'Absent'),
('12100011', '2025-06-07', 'Present'),
('12100011', '2025-06-08', 'Present'),
('12100011', '2025-06-09', 'Absent'),
('12100011', '2025-06-10', 'Present'),
('12100011', '2025-06-11', 'Absent'),
('12100011', '2025-06-12', 'Present'),
('12100011', '2025-06-13', 'Present'),
('12100011', '2025-06-14', 'Absent'),
('12100011', '2025-06-15', 'Present'),
('12100011', '2025-06-16', 'Absent'),
('12100011', '2025-06-17', 'Present'),
('12100011', '2025-06-18', 'Present'),
('12100011', '2025-06-19', 'Absent'),
('12100011', '2025-06-20', 'Present'),

-- Student 12100012
('12100012', '2025-06-01', 'Absent'),
('12100012', '2025-06-02', 'Present'),
('12100012', '2025-06-03', 'Absent'),
('12100012', '2025-06-04', 'Present'),
('12100012', '2025-06-05', 'Present'),
('12100012', '2025-06-06', 'Absent'),
('12100012', '2025-06-07', 'Present'),
('12100012', '2025-06-08', 'Absent'),
('12100012', '2025-06-09', 'Present'),
('12100012', '2025-06-10', 'Present'),
('12100012', '2025-06-11', 'Absent'),
('12100012', '2025-06-12', 'Present'),
('12100012', '2025-06-13', 'Present'),
('12100012', '2025-06-14', 'Absent'),
('12100012', '2025-06-15', 'Absent'),
('12100012', '2025-06-16', 'Present'),
('12100012', '2025-06-17', 'Present'),
('12100012', '2025-06-18', 'Absent'),
('12100012', '2025-06-19', 'Present'),
('12100012', '2025-06-20', 'Present'),

-- Student 12100013
('12100013', '2025-06-01', 'Present'),
('12100013', '2025-06-02', 'Present'),
('12100013', '2025-06-03', 'Present'),
('12100013', '2025-06-04', 'Absent'),
('12100013', '2025-06-05', 'Absent'),
('12100013', '2025-06-06', 'Present'),
('12100013', '2025-06-07', 'Absent'),
('12100013', '2025-06-08', 'Present'),
('12100013', '2025-06-09', 'Absent'),
('12100013', '2025-06-10', 'Present'),
('12100013', '2025-06-11', 'Present'),
('12100013', '2025-06-12', 'Absent'),
('12100013', '2025-06-13', 'Present'),
('12100013', '2025-06-14', 'Present'),
('12100013', '2025-06-15', 'Absent'),
('12100013', '2025-06-16', 'Present'),
('12100013', '2025-06-17', 'Absent'),
('12100013', '2025-06-18', 'Present'),
('12100013', '2025-06-19', 'Present'),
('12100013', '2025-06-20', 'Absent'),

-- Student 12100014
('12100014', '2025-06-01', 'Absent'),
('12100014', '2025-06-02', 'Absent'),
('12100014', '2025-06-03', 'Present'),
('12100014', '2025-06-04', 'Present'),
('12100014', '2025-06-05', 'Present'),
('12100014', '2025-06-06', 'Absent'),
('12100014', '2025-06-07', 'Absent'),
('12100014', '2025-06-08', 'Present'),
('12100014', '2025-06-09', 'Present'),
('12100014', '2025-06-10', 'Absent'),
('12100014', '2025-06-11', 'Present'),
('12100014', '2025-06-12', 'Present'),
('12100014', '2025-06-13', 'Absent'),
('12100014', '2025-06-14', 'Present'),
('12100014', '2025-06-15', 'Absent'),
('12100014', '2025-06-16', 'Absent'),
('12100014', '2025-06-17', 'Present'),
('12100014', '2025-06-18', 'Present'),
('12100014', '2025-06-19', 'Absent'),
('12100014', '2025-06-20', 'Present'),

-- Student 12100015
('12100015', '2025-06-01', 'Present'),
('12100015', '2025-06-02', 'Absent'),
('12100015', '2025-06-03', 'Present'),
('12100015', '2025-06-04', 'Absent'),
('12100015', '2025-06-05', 'Absent'),
('12100015', '2025-06-06', 'Present'),
('12100015', '2025-06-07', 'Present'),
('12100015', '2025-06-08', 'Absent'),
('12100015', '2025-06-09', 'Present'),
('12100015', '2025-06-10', 'Present'),
('12100015', '2025-06-11', 'Absent'),
('12100015', '2025-06-12', 'Present'),
('12100015', '2025-06-13', 'Absent'),
('12100015', '2025-06-14', 'Present'),
('12100015', '2025-06-15', 'Present'),
('12100015', '2025-06-16', 'Absent'),
('12100015', '2025-06-17', 'Present'),
('12100015', '2025-06-18', 'Absent'),
('12100015', '2025-06-19', 'Present'),
('12100015', '2025-06-20', 'Present'),

-- Student 12100016
('12100016', '2025-06-01', 'Absent'),
('12100016', '2025-06-02', 'Present'),
('12100016', '2025-06-03', 'Present'),
('12100016', '2025-06-04', 'Absent'),
('12100016', '2025-06-05', 'Present'),
('12100016', '2025-06-06', 'Absent'),
('12100016', '2025-06-07', 'Present'),
('12100016', '2025-06-08', 'Absent'),
('12100016', '2025-06-09', 'Present'),
('12100016', '2025-06-10', 'Absent'),
('12100016', '2025-06-11', 'Present'),
('12100016', '2025-06-12', 'Present'),
('12100016', '2025-06-13', 'Absent'),
('12100016', '2025-06-14', 'Present'),
('12100016', '2025-06-15', 'Present'),
('12100016', '2025-06-16', 'Absent'),
('12100016', '2025-06-17', 'Present'),
('12100016', '2025-06-18', 'Absent'),
('12100016', '2025-06-19', 'Present'),
('12100016', '2025-06-20', 'Absent'),

-- Student 12100017
('12100017', '2025-06-01', 'Present'),
('12100017', '2025-06-02', 'Present'),
('12100017', '2025-06-03', 'Absent'),
('12100017', '2025-06-04', 'Present'),
('12100017', '2025-06-05', 'Absent'),
('12100017', '2025-06-06', 'Present'),
('12100017', '2025-06-07', 'Absent'),
('12100017', '2025-06-08', 'Present'),
('12100017', '2025-06-09', 'Present'),
('12100017', '2025-06-10', 'Absent'),
('12100017', '2025-06-11', 'Present'),
('12100017', '2025-06-12', 'Absent'),
('12100017', '2025-06-13', 'Present'),
('12100017', '2025-06-14', 'Absent'),
('12100017', '2025-06-15', 'Present'),
('12100017', '2025-06-16', 'Absent'),
('12100017', '2025-06-17', 'Present'),
('12100017', '2025-06-18', 'Present'),
('12100017', '2025-06-19', 'Absent'),
('12100017', '2025-06-20', 'Present'),

-- Student 12100018
('12100018', '2025-06-01', 'Absent'),
('12100018', '2025-06-02', 'Present'),
('12100018', '2025-06-03', 'Absent'),
('12100018', '2025-06-04', 'Present'),
('12100018', '2025-06-05', 'Present'),
('12100018', '2025-06-06', 'Absent'),
('12100018', '2025-06-07', 'Present'),
('12100018', '2025-06-08', 'Absent'),
('12100018', '2025-06-09', 'Present'),
('12100018', '2025-06-10', 'Present'),
('12100018', '2025-06-11', 'Absent'),
('12100018', '2025-06-12', 'Present'),
('12100018', '2025-06-13', 'Present'),
('12100018', '2025-06-14', 'Absent'),
('12100018', '2025-06-15', 'Absent'),
('12100018', '2025-06-16', 'Present'),
('12100018', '2025-06-17', 'Present'),
('12100018', '2025-06-18', 'Absent'),
('12100018', '2025-06-19', 'Present'),
('12100018', '2025-06-20', 'Present'),

-- Student 12100019
('12100019', '2025-06-01', 'Present'),
('12100019', '2025-06-02', 'Present'),
('12100019', '2025-06-03', 'Present'),
('12100019', '2025-06-04', 'Absent'),
('12100019', '2025-06-05', 'Absent'),
('12100019', '2025-06-06', 'Present'),
('12100019', '2025-06-07', 'Absent'),
('12100019', '2025-06-08', 'Present'),
('12100019', '2025-06-09', 'Absent'),
('12100019', '2025-06-10', 'Present'),
('12100019', '2025-06-11', 'Present'),
('12100019', '2025-06-12', 'Absent'),
('12100019', '2025-06-13', 'Present'),
('12100019', '2025-06-14', 'Present'),
('12100019', '2025-06-15', 'Absent'),
('12100019', '2025-06-16', 'Present'),
('12100019', '2025-06-17', 'Absent'),
('12100019', '2025-06-18', 'Present'),
('12100019', '2025-06-19', 'Present'),
('12100019', '2025-06-20', 'Absent'),

-- Student 12100020
('12100020', '2025-06-01', 'Absent'),
('12100020', '2025-06-02', 'Absent'),
('12100020', '2025-06-03', 'Present'),
('12100020', '2025-06-04', 'Present'),
('12100020', '2025-06-05', 'Present'),
('12100020', '2025-06-06', 'Absent'),
('12100020', '2025-06-07', 'Absent'),
('12100020', '2025-06-08', 'Present'),
('12100020', '2025-06-09', 'Present'),
('12100020', '2025-06-10', 'Absent'),
('12100020', '2025-06-11', 'Present'),
('12100020', '2025-06-12', 'Present'),
('12100020', '2025-06-13', 'Absent'),
('12100020', '2025-06-14', 'Present'),
('12100020', '2025-06-15', 'Absent'),
('12100020', '2025-06-16', 'Absent'),
('12100020', '2025-06-17', 'Present'),
('12100020', '2025-06-18', 'Present'),
('12100020', '2025-06-19', 'Absent'),
('12100020', '2025-06-20', 'Present');



-- 1. List all students with their department and batch year
SELECT s.student_id, s.student_name, d.department_name, s.batch_year
FROM students s
JOIN department d ON s.department_id = d.department_id
ORDER BY s.student_id;

-- 2. Show which faculty teaches which subjects along with department
SELECT f.faculty_name, sub.subject_name, d.department_name
FROM faculty f
JOIN faculty_subject fs ON f.faculty_id = fs.faculty_id
JOIN subjects sub ON fs.subject_id = sub.subject_id
JOIN department d ON f.department_id = d.department_id
ORDER BY f.faculty_name;

-- 3. List students and their subjects
SELECT s.student_name, sub.subject_name
FROM students s
JOIN student_subject ss ON s.student_id = ss.student_id
JOIN subjects sub ON ss.subject_id = sub.subject_id
ORDER BY s.student_name;

-- 4. Calculate total marks and percentage for each student
SELECT s.student_id, s.student_name,
       SUM(m.marks_obtained) AS total_marks,
       SUM(m.max_marks) AS max_total_marks,
       ROUND(SUM(m.marks_obtained)*100/SUM(m.max_marks),2) AS percentage
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name
ORDER BY percentage DESC;

-- 5. Get students who scored above 75% in all subjects
SELECT s.student_id, s.student_name
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name
HAVING MIN(m.marks_obtained*100/m.max_marks) > 75;

-- 6. Calculate CGPA assuming simple scale: percentage/10 (out of 10)
SELECT s.student_id, s.student_name,
       ROUND(SUM(m.marks_obtained)*10/SUM(m.max_marks),2) AS CGPA
FROM students s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name
ORDER BY CGPA DESC;

-- 7. List faculty with number of subjects they teach
SELECT f.faculty_name, COUNT(fs.subject_id) AS subject_count
FROM faculty f
LEFT JOIN faculty_subject fs ON f.faculty_id = fs.faculty_id
GROUP BY f.faculty_id, f.faculty_name
ORDER BY subject_count DESC;

-- 8. Find students' attendance percentage for June 2025
SELECT s.student_id, s.student_name,
       COUNT(CASE WHEN a.status = 'Present' THEN 1 END) AS days_present,
       COUNT(*) AS total_days,
       ROUND(COUNT(CASE WHEN a.status = 'Present' THEN 1 END)*100/COUNT(*),2) AS attendance_percentage
FROM students s
JOIN attendance a ON s.student_id = a.student_id
WHERE a.attendance_date BETWEEN '2025-06-01' AND '2025-06-20'
GROUP BY s.student_id, s.student_name
ORDER BY attendance_percentage DESC;

-- 9. List students who have attendance below 75%
SELECT s.student_id, s.student_name,
       ROUND(COUNT(CASE WHEN a.status = 'Present' THEN 1 END)*100/COUNT(*),2) AS attendance_percentage
FROM students s
JOIN attendance a ON s.student_id = a.student_id
WHERE a.attendance_date BETWEEN '2025-06-01' AND '2025-06-20'
GROUP BY s.student_id, s.student_name
HAVING attendance_percentage < 75;

-- 10. Get faculty-wise student pass percentage (students with avg marks >= 40% considered pass)
SELECT f.faculty_name, 
       COUNT(DISTINCT CASE WHEN (m.marks_obtained*100/m.max_marks) >= 40 THEN m.student_id END) AS passed_students,
       COUNT(DISTINCT m.student_id) AS total_students,
       ROUND(COUNT(DISTINCT CASE WHEN (m.marks_obtained*100/m.max_marks) >= 40 THEN m.student_id END)*100/COUNT(DISTINCT m.student_id),2) AS pass_percentage
FROM faculty f
JOIN faculty_subject fs ON f.faculty_id = fs.faculty_id
JOIN marks m ON fs.subject_id = m.subject_id
GROUP BY f.faculty_name
ORDER BY pass_percentage DESC;

-- 11. Find departments with the highest average CGPA
SELECT d.department_name,
       AVG(m.marks_obtained*10/m.max_marks) AS avg_cgpa
FROM department d
JOIN students s ON d.department_id = s.department_id
JOIN marks m ON s.student_id = m.student_id
GROUP BY d.department_name
ORDER BY avg_cgpa DESC;

-- 12. Get students with the highest marks in each subject
SELECT sub.subject_name, s.student_name, MAX(m.marks_obtained) AS highest_marks
FROM marks m
JOIN subjects sub ON m.subject_id = sub.subject_id
JOIN students s ON m.student_id = s.student_id
GROUP BY sub.subject_name
ORDER BY highest_marks DESC;

-- 13. Show student details with total subjects enrolled and average marks
SELECT s.student_id, s.student_name, COUNT(ss.subject_id) AS subjects_enrolled,
       ROUND(AVG(m.marks_obtained*100/m.max_marks),2) AS avg_percentage
FROM students s
JOIN student_subject ss ON s.student_id = ss.student_id
JOIN marks m ON s.student_id = m.student_id AND ss.subject_id = m.subject_id
GROUP BY s.student_id, s.student_name
ORDER BY avg_percentage DESC;

-- 14. List students who failed (below 40% in any subject)
SELECT DISTINCT s.student_id, s.student_name
FROM students s
JOIN marks m ON s.student_id = m.student_id
WHERE (m.marks_obtained*100/m.max_marks) < 40;

-- 15. Find faculty teaching maximum number of students
SELECT f.faculty_name, COUNT(DISTINCT ss.student_id) AS students_count
FROM faculty f
JOIN faculty_subject fs ON f.faculty_id = fs.faculty_id
JOIN student_subject ss ON fs.subject_id = ss.subject_id
GROUP BY f.faculty_name
ORDER BY students_count DESC;

-- 16. Get department-wise student count and average attendance percentage
SELECT d.department_name, COUNT(s.student_id) AS student_count,
       ROUND(AVG(attendance_percentage),2) AS avg_attendance_percentage
FROM department d
JOIN students s ON d.department_id = s.department_id
LEFT JOIN (
    SELECT student_id, 
           COUNT(CASE WHEN status = 'Present' THEN 1 END)*100/COUNT(*) AS attendance_percentage
    FROM attendance
    WHERE attendance_date BETWEEN '2025-06-01' AND '2025-06-20'
    GROUP BY student_id
) a ON s.student_id = a.student_id
GROUP BY d.department_name;

-- 17. List students and their faculty names (based on subjects enrolled)
SELECT DISTINCT s.student_name, f.faculty_name
FROM students s
JOIN student_subject ss ON s.student_id = ss.student_id
JOIN faculty_subject fs ON ss.subject_id = fs.subject_id
JOIN faculty f ON fs.faculty_id = f.faculty_id
ORDER BY s.student_name;

-- 18. Get university-wise faculty count and total students
SELECT u.university_name, COUNT(DISTINCT f.faculty_id) AS faculty_count, COUNT(DISTINCT s.student_id) AS student_count
FROM university u
LEFT JOIN department d ON u.department_id = d.department_id
LEFT
