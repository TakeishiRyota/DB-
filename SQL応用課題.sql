USE employees;

SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM employees
ORDER BY first_name ASC, last_name ASC;

SELECT first_name
FROM employees
ORDER BY
    CASE
        WHEN gender = 'F' AND birth_date <  '1960-01-01' THEN 1
        WHEN gender = 'M' AND birth_date >= '1960-01-01' THEN 2
        WHEN gender = 'F' THEN 3
        ELSE 4
    END,
    first_name ASC;

CREATE TABLE departments_bk LIKE departments;

INSERT INTO departments_bk
SELECT * FROM departments;

SELECT MIN(from_date), MAX(from_date) FROM salaries;

ALTER TABLE salaries DROP FOREIGN KEY salaries_ibfk_1;

ALTER TABLE salaries
PARTITION BY RANGE COLUMNS (from_date) (
    PARTITION p1985 VALUES LESS THAN ('1990-01-01'),
    PARTITION p1990 VALUES LESS THAN ('1995-01-01'),
    PARTITION p1995 VALUES LESS THAN ('2000-01-01'),
    PARTITION p2000 VALUES LESS THAN ('2005-01-01')
);

ANALYZE TABLE salaries;

SELECT PARTITION_NAME, TABLE_ROWS
FROM information_schema.PARTITIONS
WHERE TABLE_SCHEMA = 'employees' AND TABLE_NAME = 'salaries';

CREATE INDEX idx_title_to_date ON titles (title, to_date);

CREATE INDEX idx_fname_gender_hire ON employees (first_name, gender, hire_date);

CREATE INDEX idx_title ON titles (title);
