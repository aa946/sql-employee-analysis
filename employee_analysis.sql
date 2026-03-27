
mysql> USE company3;
Database changed
mysql> CREATE TABLE employees (
    ->     emp_id INT,
    ->     name VARCHAR(50),
    ->     department VARCHAR(50),
    ->     salary INT,
    ->     joining_date DATE
    -> );
Query OK, 0 rows affected (0.006 sec)

mysql> INSERT INTO employees VALUES
    -> (1, 'Aarti', 'HR', 40000, '2022-01-10'),
    -> (2, 'Rahul', 'IT', 70000, '2021-03-15'),
    -> (3, 'Sneha', 'IT', 65000, '2020-07-20'),
    -> (4, 'Amit', 'Finance', 50000, '2022-11-01'),
    -> (5, 'Priya', 'HR', 42000, '2023-02-25'),
    -> (6, 'Vikas', 'Finance', 55000, '2021-09-30');
Query OK, 6 rows affected (0.002 sec)
Records: 6  Duplicates: 0  Warnings: 0

mysql> SELECT * 
    -> FROM employees
    -> ORDER BY salary DESC
    -> LIMIT 1;
+--------+-------+------------+--------+--------------+
| emp_id | name  | department | salary | joining_date |
+--------+-------+------------+--------+--------------+
|      2 | Rahul | IT         |  70000 | 2021-03-15   |
+--------+-------+------------+--------+--------------+
1 row in set (0.000 sec)

mysql> SELECT department, AVG(salary) AS avg_salary
    -> FROM employees
    -> GROUP BY department;
+------------+------------+
| department | avg_salary |
+------------+------------+
| HR         | 41000.0000 |
| IT         | 67500.0000 |
| Finance    | 52500.0000 |
+------------+------------+
3 rows in set (0.000 sec)

mysql> SELECT name, salary
    -> FROM employees
    -> WHERE salary > (SELECT AVG(salary) FROM employees);
+-------+--------+
| name  | salary |
+-------+--------+
| Rahul |  70000 |
| Sneha |  65000 |
| Vikas |  55000 |
+-------+--------+
3 rows in set (0.000 sec)

mysql> SELECT department, SUM(salary) AS total_salary
    -> FROM employees
    -> GROUP BY department
    -> ORDER BY total_salary DESC;
+------------+--------------+
| department | total_salary |
+------------+--------------+
| IT         |       135000 |
| Finance    |       105000 |
| HR         |        82000 |
+------------+--------------+
3 rows in set (0.000 sec)

mysql> SELECT name, department, salary,
    -> RANK() OVER (ORDER BY salary DESC) AS rank_position
    -> FROM employees;
+-------+------------+--------+---------------+
| name  | department | salary | rank_position |
+-------+------------+--------+---------------+
| Rahul | IT         |  70000 |             1 |
| Sneha | IT         |  65000 |             2 |
| Vikas | Finance    |  55000 |             3 |
| Amit  | Finance    |  50000 |             4 |
| Priya | HR         |  42000 |             5 |
| Aarti | HR         |  40000 |             6 |
+-------+------------+--------+---------------+
6 rows in set (0.000 sec)

mysql> 
