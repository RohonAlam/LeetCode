# Write your MySQL query statement below
WITH rankedsalary AS (
    SELECT 
        d.name AS Department, 
        e.name AS Employee, 
        e.salary AS Salary, -- Added comma here
        DENSE_RANK() OVER (
            PARTITION BY e.departmentid
            ORDER BY e.salary DESC
        ) AS rnk
    FROM employee e
    JOIN department d
        ON e.departmentid = d.id
)


SELECT Department, Employee, Salary -- Changed 'name' to 'Employee'
FROM rankedsalary -- Fixed 'fromm' typo
WHERE rnk <= 3;

-- SELECT 
--     column_0 AS Department,
--     column_1 AS Employee,
--     column_2 AS Salary
-- FROM (
--     VALUES
--         ROW('IT', 'Max', 90000),
--         ROW('IT', 'Joe', 85000),
--         ROW('IT', 'Randy', 85000),
--         ROW('IT', 'Will', 70000),
--         ROW('Sales', 'Henry', 80000),
--         ROW('Sales', 'Sam', 60000)
-- ) AS t;



-- function_name(expression) OVER (
--     [PARTITION BY column_name]
--     [ORDER BY column_name]
--     [ROWS/RANGE frame_clause]
-- )