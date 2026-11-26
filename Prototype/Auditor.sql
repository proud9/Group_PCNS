USE bit3360_security;
SELECT * FROM students;


INSERT INTO students (full_name, programme, year_level, email)
VALUES ('Auditor Test', 'BIT', 1, 'auditor.test@example.edu.zm');

UPDATE students
SET year_level = 2
WHERE student_id = 1;

DELETE FROM students
WHERE student_id = 1;