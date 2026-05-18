USE UniversityDB;



-- Departments
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Instructors
CREATE TABLE Instructors (
    instructor_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Courses
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credit_hours INT,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Semesters
CREATE TABLE Semesters (
    semester_id INT PRIMARY KEY,
    name VARCHAR(50),
    start_date DATE,
    end_date DATE
);

-- Rooms
CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    room_number VARCHAR(10),
    capacity INT
);

-- Course Offering
CREATE TABLE Course_Offering (
    offering_id INT PRIMARY KEY,
    course_id INT,
    instructor_id INT,
    semester_id INT,
    room_id INT,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    FOREIGN KEY (instructor_id) REFERENCES Instructors(instructor_id),
    FOREIGN KEY (semester_id) REFERENCES Semesters(semester_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

-- Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    offering_id INT,
    grade DECIMAL(5,2),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (offering_id) REFERENCES Course_Offering(offering_id)
);

-- Attendance
CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    enrollment_id INT,
    date DATE,
    status VARCHAR(20),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id)
);

-- Payments
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    student_id INT,
    amount DECIMAL(10,2),
    payment_date DATE,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES Students(student_id)
);


-- Departments
INSERT INTO Departments VALUES
(1, 'CS'), (2, 'IS');

-- Students
INSERT INTO Students VALUES
(1, 'Ali', 'ali@mail.com', '0100', 1),
(2, 'Sara', 'sara@mail.com', '0111', 2);

-- Instructors
INSERT INTO Instructors VALUES
(1, 'Dr Ahmed', 'ahmed@uni.com', 1);

-- Courses
INSERT INTO Courses VALUES
(1, 'Database', 3, 1);

-- Semesters
INSERT INTO Semesters VALUES
(1, 'Fall 2025', '2025-09-01', '2025-12-30');

-- Rooms
INSERT INTO Rooms VALUES
(1, 'A101', 50);

-- Course Offering
INSERT INTO Course_Offering VALUES
(1, 1, 1, 1, 1);

-- Enrollments
INSERT INTO Enrollments VALUES
(1, 1, 1, 90),
(2, 2, 1, 85);

-- Attendance
INSERT INTO Attendance VALUES
(1, 1, '2025-10-01', 'Present'),
(2, 2, '2025-10-01', 'Absent');

-- Payments
INSERT INTO Payments VALUES
(1, 1, 5000, '2025-09-01', 'Paid');

--## عرض الطلاب مع الكورسات
SELECT s.name, c.course_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Course_Offering co ON e.offering_id = co.offering_id
JOIN Courses c ON co.course_id = c.course_id;

---  عرض الحضور
SELECT s.name, a.date, a.status
FROM Attendance a
JOIN Enrollments e ON a.enrollment_id = e.enrollment_id
JOIN Students s ON e.student_id = s.student_id;


-- إجمالي المدفوعات لكل طالب
SELECT student_id, SUM(amount) AS total_paid
FROM Payments
GROUP BY student_id;

-- VIEW Student_Grades
go
CREATE VIEW Student_Grades AS
SELECT s.name, c.course_name, e.grade
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Course_Offering co ON e.offering_id = co.offering_id
JOIN Courses c ON co.course_id = c.course_id;
go


-- stored procedure
go
CREATE PROCEDURE GetStudentCourses
@id INT
AS
BEGIN
    SELECT c.course_name
    FROM Enrollments e
    JOIN Course_Offering co ON e.offering_id = co.offering_id
    JOIN Courses c ON co.course_id = c.course_id
    WHERE e.student_id = @id;
END;
go

ALTER TABLE Students
ADD
    age INT,
    gender VARCHAR(10),
    address VARCHAR(200),
    enrollment_date DATE,
    gpa DECIMAL(3,2);

    SELECT TOP 1 * FROM Students;
    INSERT INTO Students 
(student_id, name, email, phone, department_id, age, gender, address, enrollment_date, gpa)
VALUES
(3, 'رمضان حمدي كمال عبدالفتاح', 'ramadan@mail.com', '0101111111', 1, 21, 'Male', 'Fayoum', '2025-09-01', 3.2);
INSERT INTO Students 
(student_id, name, email, phone, department_id, age, gender, address, enrollment_date, gpa)
VALUES
(4, 'روان مصطفى كامل عبد العزيز', 'rawan@mail.com', '0102222222', 2, 20, 'Female', 'Cairo', '2025-09-01', 3.5),
(5, 'احمد محمد محمود', 'ahmed2@mail.com', '0103333333', 1, 22, 'Male', 'Giza', '2025-09-01', 2.9),
(6, 'سارة عبدالغني معتمد', 'sara2@mail.com', '0104444444', 2, 21, 'Female', 'Alex', '2025-09-01', 3.8),
(7, 'بسنت احمد محمد', 'basant@mail.com', '0105555555', 1, 20, 'Female', 'Fayoum', '2025-09-01', 3.1),
(8, 'سندس جمعة رجب', 'sondos@mail.com', '0106666666', 1, 21, 'Female', 'Fayoum', '2025-09-01', 3.6),
(9, 'شهد عبد العزيز شعبان', 'shahd@mail.com', '0107777777', 2, 20, 'Female', 'Cairo', '2025-09-01', 3.0),
(10, 'الاء ايمن احمد', 'alaa@mail.com', '0108888888', 1, 22, 'Female', 'Giza', '2025-09-01', 3.4),
(11, 'ايمان طلعت سلطان', 'eman@mail.com', '0109999999', 2, 21, 'Female', 'Alex', '2025-09-01', 3.7),
(12, 'خالد سيد محمد', 'khaled@mail.com', '0101212121', 1, 23, 'Male', 'Cairo', '2025-09-01', 2.8);
SELECT * FROM Students;
ALTER TABLE Students
ALTER COLUMN name NVARCHAR(100);
UPDATE Students SET name = N'رمضان حمدي كمال عبدالفتاح' WHERE student_id = 3;
UPDATE Students SET name = N'روان مصطفى كامل عبد العزيز' WHERE student_id = 4;
UPDATE Students SET name = N'احمد محمد محمود' WHERE student_id = 5;
UPDATE Students SET name = N'سارة عبدالغني معتمد' WHERE student_id = 6;
UPDATE Students SET name = N'بسنت احمد محمد' WHERE student_id = 7;
UPDATE Students SET name = N'سندس جمعة رجب' WHERE student_id = 8;
UPDATE Students SET name = N'شهد عبد العزيز شعبان' WHERE student_id = 9;
UPDATE Students SET name = N'الاء ايمن احمد' WHERE student_id = 10;
UPDATE Students SET name = N'ايمان طلعت سلطان' WHERE student_id = 11;
UPDATE Students SET name = N'خالد سيد محمد' WHERE student_id = 12;
SELECT * FROM Students;