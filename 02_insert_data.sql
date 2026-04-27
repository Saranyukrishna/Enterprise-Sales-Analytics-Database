INSERT INTO Students (student_id, first_name, last_name, email, enrollment_date, gpa) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@email.com', '2024-01-15', 3.75),
(2, 'Bob', 'Smith', 'bob.smith@email.com', '2024-01-15', 3.20),
(3, 'Carol', 'Williams', 'carol.williams@email.com', '2024-02-01', 3.90),
(4, 'David', 'Brown', 'david.brown@email.com', '2024-02-01', 2.85),
(5, 'Emma', 'Davis', 'emma.davis@email.com', '2024-03-01', 3.50);

INSERT INTO Courses (course_id, course_name, department, credits, instructor) VALUES
(101, 'Introduction to SQL', 'Computer Science', 3, 'Dr. Anderson'),
(102, 'Database Design', 'Computer Science', 4, 'Dr. Anderson'),
(103, 'Calculus I', 'Mathematics', 4, 'Prof. Martinez'),
(104, 'English Composition', 'English', 3, 'Prof. Thompson'),
(105, 'Data Structures', 'Computer Science', 4, 'Dr. Lee');

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1001, 1, 101, '2024-01-20', 'A'),
(1002, 1, 103, '2024-01-20', 'B+'),
(1003, 1, 104, '2024-01-20', 'A-');

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1004, 2, 101, '2024-01-22', 'B'),
(1005, 2, 105, '2024-01-22', 'C+');

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1006, 3, 101, '2024-02-05', 'A'),
(1007, 3, 102, '2024-02-05', 'A'),
(1008, 3, 103, '2024-02-05', 'A-'),
(1009, 3, 104, '2024-02-05', 'B+');

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1010, 4, 103, '2024-02-10', 'C'),
(1011, 4, 105, '2024-02-10', 'B-');

INSERT INTO Enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1012, 5, 102, '2024-03-05', 'B+'),
(1013, 5, 104, '2024-03-05', 'A'),
(1014, 5, 105, '2024-03-05', 'A-');
