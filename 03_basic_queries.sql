SELECT * FROM Students;

SELECT first_name, last_name, email FROM Students;

SELECT first_name, last_name, gpa 
FROM Students 
WHERE gpa >= 3.50;

SELECT course_name, department, credits 
FROM Courses 
ORDER BY credits DESC, course_name ASC;

SELECT DISTINCT department 
FROM Courses 
ORDER BY department;

INSERT INTO Students (student_id, first_name, last_name, email, enrollment_date, gpa)
VALUES (6, 'Frank', 'Miller', 'frank.miller@email.com', '2024-03-15', 3.10);

SELECT * FROM Students WHERE student_id = 6;

INSERT INTO Courses (course_id, course_name, department, credits, instructor)
VALUES (106, 'Web Development', 'Computer Science', 3, 'Prof. Garcia');

SELECT * FROM Courses WHERE course_id = 106;

UPDATE Students 
SET gpa = 3.85 
WHERE student_id = 1;

SELECT first_name, last_name, gpa FROM Students WHERE student_id = 1;

UPDATE Students 
SET email = 'bob.smith.new@email.com', gpa = 3.35
WHERE student_id = 2;

SELECT student_id, first_name, last_name, email, gpa FROM Students WHERE student_id = 2;

DELETE FROM Students WHERE student_id = 6;

SELECT * FROM Students WHERE student_id = 6;

DELETE FROM Enrollments WHERE grade IN ('D', 'F');

SELECT * FROM Enrollments;
