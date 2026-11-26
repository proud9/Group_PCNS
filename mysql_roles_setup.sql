-- BIT3360 Database Security demonstration (MySQL 8)

CREATE DATABASE IF NOT EXISTS bit3360_security;
USE bit3360_security;

CREATE TABLE IF NOT EXISTS students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  full_name VARCHAR(120) NOT NULL,
  programme VARCHAR(80) NOT NULL,
  year_level TINYINT NOT NULL,
  email VARCHAR(160) NOT NULL UNIQUE
);

INSERT INTO students(full_name, programme, year_level, email) VALUES
 ('Chanda Banda','BIT',3,'chanda.banda@example.edu.zm'),
 ('Leya Phiri','BSC IT',2,'leya.phiri@example.edu.zm'),
 ('Mwamba Zulu','BIT',4,'mwamba.zulu@example.edu.zm');

CREATE USER IF NOT EXISTS 'Proud_admin'@'localhost'
  IDENTIFIED BY '******************';
CREATE USER IF NOT EXISTS 'Nkole_registrar'@'localhost'
  IDENTIFIED BY '**********';
CREATE USER IF NOT EXISTS 'Chilawa_Stacey_auditor'@'localhost'
  IDENTIFIED BY '************';

GRANT ALL PRIVILEGES ON bit3360_security.* TO 'Proud_admin'@'localhost';
GRANT SELECT, INSERT, UPDATE ON bit3360_security.students TO 'Nkole_registrar'@'localhost';
GRANT SELECT ON bit3360_security.students TO 'Chilawa_Stacey_auditor'@'localhost';

SHOW GRANTS FOR 'Proud_admin'@'localhost';
SHOW GRANTS FOR 'Nkole_registrar'@'localhost';
SHOW GRANTS FOR 'Chilawa_Stacey_auditor'@'localhost';
