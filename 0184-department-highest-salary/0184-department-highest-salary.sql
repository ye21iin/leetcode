SELECT 
    B.NAME as Department,
    E.name as Employee,
    E.Salary
FROM Employee E
JOIN (
    SELECT DEPARTMENTID, MAX(SALARY) AS MAX_SALARY 
    FROM EMPLOYEE 
    GROUP BY DEPARTMENTID
) T 
    ON E.DEPARTMENTID = T.DEPARTMENTID
    AND E.SALARY = T.MAX_SALARY                  
JOIN DEPARTMENT B 
    ON E.departmentId = B.ID
;

-- SELECT B.NAME as Department, A.Employee, A.Salary
-- FROM (
--     SELECT 
--         E.departmentId,
--         E.name as Employee,
--         E.Salary
--     FROM Employee E
--     JOIN (
--         SELECT DEPARTMENTID, MAX(SALARY) AS MAX_SALARY FROM EMPLOYEE GROUP BY DEPARTMENTID
--     ) T ON E.DEPARTMENTID = T.DEPARTMENTID AND E.SALARY = T.MAX_SALARY                  
-- ) A JOIN DEPARTMENT B ON A.departmentId = B.ID
-- ;
