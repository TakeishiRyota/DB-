
##Q1
/*
cd フォルダーまでの絶対ルート\test_db-master
mysql -u root -p < employees.sql
USE employees;
*/
USE employees;

##Q2
SELECT * FROM titles WHERE title = 'Engineer'
UNION
SELECT * FROM titles WHERE title = 'Staff';

##Q3
SELECT CONCAT(first_name, ' ', last_name) AS full_name
FROM employees
ORDER BY first_name ASC, last_name ASC;

##Q4
SELECT first_name
FROM employees
ORDER BY
    CASE
        WHEN gender = 'F' AND birth_date <  '1960-01-01' THEN 1  -- 1. 1960年よりも前に生まれた女性
        WHEN gender = 'M' AND birth_date >= '1960-01-01' THEN 2  -- 2. 1960年以降に生まれた男性
        WHEN gender = 'F' THEN 3                                 -- 3. 1以外の女性
        WHEN gender = 'M' THEN 4                                 -- 4. 2以外の男性
    END,
    first_name ASC;                                              -- 5. 分類した上でfirst_nameの昇順

##Q5
CREATE TABLE departments_bk LIKE departments;

INSERT INTO departments_bk
SELECT * FROM departments;

##Q6
ALTER TABLE salaries DROP FOREIGN KEY salaries_ibfk_1;

ALTER TABLE salaries
PARTITION BY RANGE COLUMNS (from_date) (
    PARTITION p1985 VALUES LESS THAN ('1990-01-01'),
    PARTITION p1990 VALUES LESS THAN ('1995-01-01'),
    PARTITION p1995 VALUES LESS THAN ('2000-01-01'),
    PARTITION p2000 VALUES LESS THAN ('2005-01-01')
);

##Q7
CREATE INDEX idx_title_to_date ON titles (title, to_date);

##Q8
CREATE INDEX idx_fname_gender_hire ON employees (first_name, gender, hire_date);

CREATE INDEX idx_title ON titles (title);

##Q9
/*
# データベースの正規化

## 正規化する目的

正規化する目的は、DB上のデータの重複をなくし、矛盾が起こりにくいようにテーブルを適切に分割・整理する設計手法。

## 正規化の種類

種類としては6種類あり、

- **第1正規形**は、繰り返し項目がなく、1つのマスに値が1つだけ入っている状態
- **第2正規形**は、第1正規形で、主キーの一部だけで決まる項目がない
- **第3正規形**は、第2正規形で、主キー以外の項目を経由して決まる項目がない
- **ボイス・コッド正規形**は、項目を決める側が、必ず行を一意に特定できるキーになっている
- **第4正規形**は、1つの表に、互いに独立した「1対多」の関係が混在していない
- **第5正規形**は、候補キーに基づく分割を除き、情報を失わずにこれ以上分割できない

## 実務での目安

また、実務においては、第3正規形までを目安にするのが一般的。
*/
