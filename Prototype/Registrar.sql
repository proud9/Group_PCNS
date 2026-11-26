USE bit3360_security;

SELECT * FROM students;
INSERT INTO students (full_name, programme, year_level, email)
VALUES ('Registrar Demo', 'BIT', 1, 'registrar.demo@example.edu.zm');

UPDATE students
SET year_level = 2
WHERE email = 'registrar.demo@example.edu.zm';

DELETE FROM students
WHERE email = 'registrar.demo@example.edu.zm';

