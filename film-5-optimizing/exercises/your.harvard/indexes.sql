-- Each direction of the enrollment lookup needs its own leading key.
CREATE INDEX IF NOT EXISTS enrollments_by_student ON enrollments (student_id, course_id);
CREATE INDEX IF NOT EXISTS enrollments_by_course ON enrollments (course_id, student_id);
CREATE INDEX IF NOT EXISTS requirements_by_course ON satisfies (course_id, requirement_id);

-- Start with semester for lookups that filter on it alone or pair it with department.
CREATE INDEX IF NOT EXISTS courses_by_semester_department ON courses (semester, department, number);

-- The workload compares exact titles and also performs case-insensitive LIKE searches.
CREATE INDEX IF NOT EXISTS courses_by_title ON courses (title);
CREATE INDEX IF NOT EXISTS courses_by_semester_title_nocase ON courses (semester, title COLLATE NOCASE);
CREATE INDEX IF NOT EXISTS students_by_name ON students (name);
