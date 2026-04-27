SELECT 
    s.first_name || ' ' || s.last_name AS student_name,
    s.student_id,
    c.course_name,
    c.credits,
    e.grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE s.student_id = 1
ORDER BY c.course_name;

SELECT 
    c.course_name,
    c.department,
    c.instructor,
    COUNT(e.enrollment_id) AS enrollment_count
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name, c.department, c.instructor
ORDER BY enrollment_count DESC, c.course_name;

SELECT 
    c.course_id,
    c.course_name,
    c.instructor,
    COUNT(e.enrollment_id) AS enrolled_students,
    30 - COUNT(e.enrollment_id) AS available_seats
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.instructor
HAVING available_seats > 0
ORDER BY available_seats DESC;

SELECT 
    s.first_name || ' ' || s.last_name AS student_name,
    s.gpa,
    COUNT(e.enrollment_id) AS courses_taken,
    SUM(c.credits) AS total_credits
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_name, s.gpa
ORDER BY s.gpa DESC;

SELECT 
    s.first_name || ' ' || s.last_name AS student_name,
    s.email,
    s.gpa,
    COUNT(e.enrollment_id) AS current_courses
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
WHERE s.gpa < 3.0
GROUP BY s.student_name, s.email, s.gpa;

SELECT 
    c.course_name,
    e.grade,
    COUNT(*) AS count
FROM Enrollments e
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Introduction to SQL'
GROUP BY c.course_name, e.grade
ORDER BY e.grade;

SELECT 
    c.department,
    COUNT(DISTINCT e.student_id) AS unique_students,
    COUNT(e.enrollment_id) AS total_enrollments,
    SUM(c.credits) AS total_credit_hours
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.department
ORDER BY unique_students DESC;

SELECT 
    c.instructor,
    COUNT(DISTINCT e.student_id) AS total_students,
    COUNT(e.enrollment_id) AS total_enrollments
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.instructor
ORDER BY total_students DESC;

SELECT 
    strftime('%Y-%m', enrollment_date) AS enrollment_month,
    COUNT(*) AS students_enrolled
FROM Students
GROUP BY enrollment_month
ORDER BY enrollment_month;

SELECT 
    s1.first_name || ' ' || s1.last_name AS student_1,
    s2.first_name || ' ' || s2.last_name AS student_2,
    c.course_name
FROM Enrollments e1
INNER JOIN Enrollments e2 ON e1.course_id = e2.course_id 
                          AND e1.student_id < e2.student_id
INNER JOIN Students s1 ON e1.student_id = s1.student_id
INNER JOIN Students s2 ON e2.student_id = s2.student_id
INNER JOIN Courses c ON e1.course_id = c.course_id
ORDER BY c.course_name, student_1;

SELECT 
    s.first_name,
    s.last_name,
    s.gpa AS current_gpa,
    s.gpa + 0.1 AS new_gpa
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE c.department = 'Computer Science'
GROUP BY s.student_id, s.first_name, s.last_name, s.gpa;

SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    e.grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE e.grade IS NULL;

SELECT 
    c.course_id,
    c.course_name,
    c.department
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
WHERE e.enrollment_id IS NULL;

CREATE VIEW IF NOT EXISTS StudentSummary AS
SELECT 
    s.student_id,
    s.first_name || ' ' || s.last_name AS full_name,
    s.email,
    s.gpa,
    COUNT(e.enrollment_id) AS courses_enrolled,
    COALESCE(SUM(c.credits), 0) AS total_credits
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
LEFT JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.student_id, s.full_name, s.email, s.gpa;

SELECT * FROM StudentSummary ORDER BY gpa DESC;
