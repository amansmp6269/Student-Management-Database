CREATE DATABASE studentManagementdb;
USE studentManagementdb;

CREATE TABLE students(
student_id INT PRIMARY KEY AUTO_INCREMENT,
student_name VARCHAR(50),
student_gender ENUM('m','f'),
student_contact VARCHAR(20),
student_email VARCHAR(50),
student_first_name VARCHAR(50),
student_middle_name VARCHAR(50),
student_last_name VARCHAR(50),
student_date_of_birth DATE
);

CREATE TABLE subjects(
subject_id INT PRIMARY KEY AUTO_INCREMENT,
subject_name VARCHAR(50),
course_id VARCHAR(50),
semester_id VARCHAR(50),
total_classes VARCHAR(50)
);

CREATE TABLE marks(
mark_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
subject_id INT,
marks INT,
FOREIGN KEY (student_id) references students(student_id),
FOREIGN KEY (subject_id) references subjects(subject_id)
);

DELIMITER $$
CREATE PROCEDURE addStudent(
student_name VARCHAR(50),
student_gender ENUM('m','f'),
student_contact VARCHAR(20),
student_email VARCHAR(50)
)
BEGIN
INSERT INTO students(
student_name,
student_gender,
student_contact,
student_email)
VALUES(
student_name,
student_gender,
student_contact,
student_email);
END $$
DELIMITER ;

CALL addStudent('Aman Deep', 'm', '9876543210', 'aman@gmail.com');

CALL addStudent('Srabasti', 'f', '9876543211', 'hellokitty@gmail.com');

CALL addStudent('Rohan', 'm', '9876543212', 'rajiv@gmail.com');

CALL addStudent('Shubham,', 'm', '9876543213', 'shubham@gmail.com');

CALL addStudent('agit', 'm', '9876543214', 'lvleen@gmail.com');

CALL addStudent('Sneha ', 'f', '9876543215', 'sneha@gmail.com');

CALL addStudent('Rohit', 'm', '9876543216', 'rohit@gmail.com');


SELECT * FROM students;

INSERT INTO subjects (subject_name, course_id, semester_id, total_classes)
VALUES
('Database Management System', 'BTECH-CSE', '4', '45'),

('Data Structures', 'BTECH-CSE', '3', '50'),

('Operating Systems', 'BTECH-CSE', '4', '48'),

('Computer Networks', 'BTECH-CSE', '5', '42'),

('Software Engineering', 'BTECH-CSE', '5', '40'),

('Java Programming', 'BTECH-CSE', '3', '46'),

('Web Development', 'BTECH-CSE', '4', '44');

SELECT * FROM subjects;

INSERT INTO marks (student_id, subject_id, marks)
VALUES
(1, 1, 42),
(1, 2, 85),
(1, 3, 48),
(2, 1, 58),
(2, 2, 55),
(2, 3, 41),
(3, 1, 90),
(3, 2, 80),
(3, 3, 70);

INSERT INTO marks (student_id, subject_id, marks)
VALUES
(4, 1, 96),
(4, 2, 89),
(4, 3, 94),

(5, 1, 41),
(5, 2, 47),
(5, 3, 33),

(6, 1, 98),
(6, 2, 44),
(6, 3, 59),

(7, 1, 55),
(7, 2, 50),
(7, 3, 98);

SELECT M.mark_id,M.marks,S.subject_name,St.student_name FROM marks AS M 
JOIN subjects S ON M.subject_id=S.subject_id 
JOIN students St ON M.student_id=St.student_id 
ORDER BY mark_id;

SELECT
S.student_id,
S.student_name,
SUM(M.marks) AS sum , AVG(M.marks) AS avgValue
FROM students  S JOIN marks m on S.student_id=M.student_id
GROUP BY S.student_id,S.student_name
ORDER BY SUM DESC;

CREATE TABLE faculty(
faculty_id INT PRIMARY KEY AUTO_INCREMENT,
faculty_name VARCHAR(50),
faculty_email VARCHAR(50),
faculty_contact VARCHAR(50),
faculty_designation VARCHAR(50),
faculty_department VARCHAR(50)
);

INSERT INTO faculty (
    faculty_name,
    faculty_email,
    faculty_contact,
    faculty_designation,
    faculty_department
)
VALUES
('Dr. Rajesh Kumar', 'rajesh@college.edu', '9876500001', 'Professor', 'Computer Science'),

('Neha Sharma', 'neha@college.edu', '9876500002', 'Assistant Professor', 'Computer Science'),

('Dr. Amit Verma', 'amit@college.edu', '9876500003', 'Professor', 'Information Technology'),

('Priya Singh', 'priya@college.edu', '9876500004', 'Lecturer', 'Computer Science'),

('Rahul Gupta', 'rahul@college.edu', '9876500005', 'Associate Professor', 'Computer Science'),

('Kavita Joshi', 'kavita@college.edu', '9876500006', 'Assistant Professor', 'Information Technology'),

('Arjun Mehta', 'arjun@college.edu', '9876500007', 'Professor', 'Computer Science');

SELECT * FROM faculty;
SELECT * FROM subjects;

ALTER TABLE subjects
ADD faculty_id INT;

ALTER TABLE subjects
ADD CONSTRAINT fk_faculty
FOREIGN KEY (faculty_id)
REFERENCES faculty(faculty_id);

UPDATE subjects
SET faculty_id = CASE subject_id
    WHEN 1 THEN 1
    WHEN 2 THEN 2
    WHEN 3 THEN 3
    WHEN 4 THEN 4
    WHEN 5 THEN 5
    WHEN 6 THEN 6
    WHEN 7 THEN 7
END
WHERE subject_id IN (1,2,3,4,5,6,7);
SELECT faculty_id FROM subjects;
DESCRIBE subjects;

SELECT
    St.student_name,
    S.subject_name,
    F.faculty_name,
    M.marks
FROM marks AS M
JOIN students AS St
    ON M.student_id = St.student_id
JOIN subjects AS S
    ON M.subject_id = S.subject_id
JOIN faculty AS F
    ON S.faculty_id = F.faculty_id
ORDER BY St.student_name, S.subject_name;

CREATE TABLE departments(
department_id INT PRIMARY KEY AUTO_INCREMENT,
department_name VARCHAR(50),
hod_name VARCHAR(50)
);
INSERT INTO departments(department_name, hod_name)
VALUES
('Computer Science and Engineering','Dr. Rajesh Kumar'),

('Information Technology','Dr. Amit Verma'),

('Electronics and Communication Engineering','Dr. Vikram Singh'),

('Electrical Engineering','Dr. Suresh Sharma'),

('Mechanical Engineering','Dr. Anil Verma'),

('Civil Engineering','Dr. Rakesh Gupta'),

('Artificial Intelligence and Data Science','Dr. Neha Sharma');

SELECT * FROM departments;

CREATE TABLE courses(
course_id INT PRIMARY KEY AUTO_INCREMENT,
course_name VARCHAR(50),
duration INT,
department_id INT,

FOREIGN KEY(department_id)
REFERENCES departments(department_id)
);
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE courses;

SET FOREIGN_KEY_CHECKS = 1;
INSERT INTO courses(course_name, duration, department_id)
VALUES
('B.Tech Computer Science and Engineering',4,1),

('B.Tech Information Technology',4,2),

('B.Tech Electronics and Communication Engineering',4,3),

('B.Tech Electrical Engineering',4,4),

('B.Tech Mechanical Engineering',4,5),

('B.Tech Civil Engineering',4,6),

('B.Tech Artificial Intelligence and Data Science',4,7);

SELECT * FROM courses;

ALTER TABLE students
ADD course_id INT;

ALTER TABLE students
ADD CONSTRAINT fk_student_course
FOREIGN KEY (course_id)
REFERENCES courses(course_id);

UPDATE students
SET course_id = CASE student_id
    WHEN 1 THEN 1
    WHEN 2 THEN 2
    WHEN 3 THEN 1
    WHEN 4 THEN 3
    WHEN 5 THEN 4
    WHEN 6 THEN 7
    WHEN 7 THEN 5
END
WHERE student_id IN (1,2,3,4,5,6,7);

SELECT * FROM students;

SELECT
st.student_name,
c.course_name,
d.department_name
FROM students st
JOIN courses c
ON st.course_id = c.course_id
JOIN departments d
ON c.department_id = d.department_id;

ALTER TABLE students
DROP COLUMN student_first_name,
DROP COLUMN student_middle_name,
DROP COLUMN student_last_name,
DROP COLUMN student_date_of_birth;


SELECT * FROM students;

SELECT 
c.course_name,
d.department_name
FROM courses c
JOIN departments d
ON c.department_id=d.department_id;

SELECT
F.faculty_name,
S.subject_name
FROM faculty F
JOIN subjects S
ON F.faculty_id=S.faculty_id;

SELECT
St.student_name,
S.subject_name,
F.faculty_name,
M.marks
FROM marks M
JOIN students St
ON M.student_id=St.student_id
JOIN subjects S
ON M.subject_id=S.subject_id
JOIN faculty F
ON S.faculty_id=F.faculty_id;

CREATE VIEW student_report AS
SELECT
St.student_name,
C.course_name,
D.department_name,
S.subject_name,
M.marks
FROM students St
JOIN courses C ON St.course_id = C.course_id
JOIN departments D ON C.department_id = D.department_id
JOIN marks M ON St.student_id = M.student_id
JOIN subjects S ON M.subject_id = S.subject_id;

SELECT * FROM student_report;

CREATE INDEX idx_student_name
ON students(student_name);

DELIMITER $$

CREATE FUNCTION pass_fail(mark INT)
RETURNS VARCHAR(10)
DETERMINISTIC
BEGIN
    IF mark >= 40 THEN
        RETURN 'Pass';
    ELSE
        RETURN 'Fail';
    END IF;
END $$

DELIMITER ;

SELECT student_id, marks, pass_fail(marks)
FROM marks;

SELECT
    S.student_name,
    M.marks,
    pass_fail(M.marks) AS result
FROM marks M
JOIN students S
ON M.student_id = S.student_id;

CREATE TABLE attendance(
attendance_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
subject_id INT,
attendance_percentage DECIMAL(5,2),

FOREIGN KEY(student_id) REFERENCES students(student_id),
FOREIGN KEY(subject_id) REFERENCES subjects(subject_id)
);

INSERT INTO attendance
(student_id, subject_id, attendance_percentage)
VALUES
(1,1,91.50),
(1,2,88.00),
(1,3,95.00),

(2,1,82.00),
(2,2,79.50),
(2,3,85.00),

(3,1,97.00),
(3,2,93.50),
(3,3,90.00),

(4,1,98.50),
(4,2,96.00),
(4,3,94.50),

(5,1,72.00),
(5,2,75.00),
(5,3,70.50),

(6,1,99.00),
(6,2,92.00),
(6,3,95.50),

(7,1,84.00),
(7,2,81.50),
(7,3,89.00);

SELECT * FROM attendance;
SELECT
    ST.student_name,
    SU.subject_name,
    A.attendance_percentage
FROM attendance A
JOIN students ST
ON A.student_id = ST.student_id
JOIN subjects SU
ON A.subject_id = SU.subject_id
ORDER BY ST.student_name, SU.subject_name;

SELECT
    ST.student_name,
    C.course_name,
    D.department_name,
    SU.subject_name,
    F.faculty_name,
    M.marks,
    A.attendance_percentage
FROM students ST
JOIN courses C
ON ST.course_id = C.course_id
JOIN departments D
ON C.department_id = D.department_id
JOIN marks M
ON ST.student_id = M.student_id
JOIN subjects SU
ON M.subject_id = SU.subject_id
JOIN faculty F
ON SU.faculty_id = F.faculty_id
JOIN attendance A
ON ST.student_id = A.student_id
AND SU.subject_id = A.subject_id
ORDER BY ST.student_name, SU.subject_name;


CREATE TABLE fees(
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    total_fee DECIMAL(10,2),
    paid_fee DECIMAL(10,2),
    due_fee DECIMAL(10,2),
    payment_status ENUM('Paid','Pending'),

    FOREIGN KEY(student_id)
    REFERENCES students(student_id)
);
INSERT INTO fees
(student_id,total_fee,paid_fee,due_fee,payment_status)
VALUES
(1,150000,150000,0,'Paid'),
(2,150000,100000,50000,'Pending'),
(3,150000,150000,0,'Paid'),
(4,150000,120000,30000,'Pending'),
(5,150000,150000,0,'Paid'),
(6,150000,80000,70000,'Pending'),
(7,150000,150000,0,'Paid');

SELECT * FROM fees;
SELECT
    ST.student_name,
    C.course_name,
    F.total_fee,
    F.paid_fee,
    F.due_fee,
    F.payment_status
FROM fees F
JOIN students ST
ON F.student_id = ST.student_id
JOIN courses C
ON ST.course_id = C.course_id
ORDER BY ST.student_name;

SELECT
    ST.student_name,
    C.course_name,
    D.department_name,
    SU.subject_name,
    FAC.faculty_name,
    M.marks,
    pass_fail(M.marks) AS result,
    A.attendance_percentage,
    FE.payment_status
FROM students ST
JOIN courses C
    ON ST.course_id = C.course_id
JOIN departments D
    ON C.department_id = D.department_id
JOIN marks M
    ON ST.student_id = M.student_id
JOIN subjects SU
    ON M.subject_id = SU.subject_id
JOIN faculty FAC
    ON SU.faculty_id = FAC.faculty_id
JOIN attendance A
    ON ST.student_id = A.student_id
   AND SU.subject_id = A.subject_id
JOIN fees FE
    ON ST.student_id = FE.student_id
ORDER BY ST.student_name, SU.subject_name;
SELECT * FROM students;

SELECT
    ST.student_name,
    C.course_name,
    D.department_name,
    SU.subject_name,
    FAC.faculty_name,
    M.marks,
    pass_fail(M.marks) AS result,
    A.attendance_percentage,
    FE.payment_status
FROM students ST
JOIN courses C
    ON ST.course_id = C.course_id
JOIN departments D
    ON C.department_id = D.department_id
JOIN marks M
    ON ST.student_id = M.student_id
JOIN subjects SU
    ON M.subject_id = SU.subject_id
JOIN faculty FAC
    ON SU.faculty_id = FAC.faculty_id
JOIN attendance A
    ON ST.student_id = A.student_id
   AND SU.subject_id = A.subject_id
JOIN fees FE
    ON ST.student_id = FE.student_id
ORDER BY ST.student_name, SU.subject_name;

SELECT
st.student_name,
c.course_name,
d.department_name
FROM students st
JOIN courses c
ON st.course_id = c.course_id
JOIN departments d
ON c.department_id = d.department_id;

SELECT
F.faculty_name,
S.subject_name
FROM faculty F
JOIN subjects S
ON F.faculty_id = S.faculty_id;

SELECT
S.student_id,
S.student_name,
SUM(M.marks) AS Total_Marks,
AVG(M.marks) AS Average_Marks
FROM students S
JOIN marks M
ON S.student_id = M.student_id
GROUP BY S.student_id, S.student_name
ORDER BY Total_Marks DESC;





































