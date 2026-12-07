-- Run before and after indexes.sql and compare the SEARCH and SCAN steps.
-- Find a student's historical enrollments.
EXPLAIN QUERY PLAN
SELECT course.title, course.semester
FROM enrollments AS enrollment
JOIN courses AS course ON course.id = enrollment.course_id
JOIN students AS student ON student.id = enrollment.student_id
WHERE student.id = 3;

EXPLAIN QUERY PLAN
SELECT student.id, student.name
FROM students AS student
WHERE student.id IN (
    SELECT enrollment.student_id
    FROM enrollments AS enrollment
    WHERE enrollment.course_id = (
        SELECT id FROM courses
        WHERE semester = 'Fall 2023' AND department = 'Computer Science' AND number = 50
    )
);

EXPLAIN QUERY PLAN
SELECT course.id, course.department, course.number, course.title, COUNT(*) AS enrollment
FROM courses AS course
JOIN enrollments AS enrollment ON enrollment.course_id = course.id
WHERE course.semester = 'Fall 2023'
GROUP BY course.id
ORDER BY COUNT(*) DESC;

EXPLAIN QUERY PLAN
SELECT id, department, number, title
FROM courses
WHERE semester = 'Spring 2024' AND department = 'Computer Science';

EXPLAIN QUERY PLAN
SELECT name
FROM requirements
WHERE id = (
    SELECT requirement_id
    FROM satisfies
    WHERE course_id = (
        SELECT id FROM courses
        WHERE title = 'Advanced Databases' AND semester = 'Fall 2023'
    )
);

EXPLAIN QUERY PLAN
SELECT requirement.name, COUNT(*) AS courses
FROM requirements AS requirement
JOIN satisfies ON satisfies.requirement_id = requirement.id
WHERE satisfies.course_id IN (SELECT course_id FROM enrollments WHERE student_id = 8)
GROUP BY requirement.name;

EXPLAIN QUERY PLAN
SELECT department, number, title
FROM courses
WHERE title LIKE 'History%' AND semester = 'Fall 2023';

-- A literal insert has no lookup for EXPLAIN QUERY PLAN to describe.
EXPLAIN QUERY PLAN
INSERT INTO courses (department, number, semester, title)
VALUES ('Computer Science', 151, 'Fall 2023', 'Introduction to Databases with SQL');

EXPLAIN QUERY PLAN
INSERT INTO enrollments (student_id, course_id)
VALUES (
    (SELECT id FROM students WHERE name = 'Carter'),
    (SELECT id FROM courses WHERE title = 'Introduction to Databases with SQL')
);

EXPLAIN QUERY PLAN
UPDATE courses
SET title = 'Introduction to Shakespeare'
WHERE title = 'Shakespeare'
  AND number = 20
  AND department = 'English';

EXPLAIN QUERY PLAN
DELETE FROM courses
WHERE department = 'Philosophy'
  AND number = 178
  AND semester = 'Spring 2024'
  AND title = 'Philosophy of Mind';
