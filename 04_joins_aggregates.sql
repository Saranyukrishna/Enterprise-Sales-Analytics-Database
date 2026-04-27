SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    c.department
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
ORDER BY s.first_name, c.course_name;

SELECT 
    s.first_name,
    s.last_name,
    e.grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_name = 'Introduction to SQL';

SELECT 
    s.first_name,
    s.last_name,
    c.course_name,
    e.grade
FROM Students s
LEFT JOIN Enrollments e ON s.student_id = e.student_id
LEFT JOIN Courses c ON e.course_id = c.course_id
ORDER BY s.first_name;

SELECT 
    c.course_name,
    COUNT(e.student_id) AS student_count
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
ORDER BY student_count DESC;

SELECT 
    ROUND(AVG(gpa), 2) AS average_gpa,
    MIN(gpa) AS lowest_gpa,
    MAX(gpa) AS highest_gpa,
    COUNT(*) AS total_students
FROM Students;

SELECT 
    s.first_name,
    s.last_name,
    SUM(c.credits) AS total_credits,
    COUNT(c.course_id) AS courses_enrolled
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
GROUP BY s.first_name, s.last_name
ORDER BY total_credits DESC;

SELECT 
    c.course_name,
    COUNT(e.student_id) AS student_count
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name
HAVING COUNT(e.student_id) > 2
ORDER BY student_count DESC;

SELECT 
    s.first_name || ' ' || s.last_name AS full_name,
    s.gpa,
    c.course_name,
    e.grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE s.gpa >= 3.50
ORDER BY s.gpa DESC, c.course_name;

SELECT DISTINCT
    s.first_name,
    s.last_name,
    COUNT(c.course_id) AS cs_courses
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE c.department = 'Computer Science'
GROUP BY s.first_name, s.last_name
HAVING COUNT(c.course_id) >= 2
ORDER BY cs_courses DESC;

SELECT 
    first_name,
    last_name,
    gpa
FROM Students
WHERE gpa > (SELECT AVG(gpa) FROM Students)
ORDER BY gpa DESC;
