# 100 SQL Interview Questions with Answers

1. What is a primary key?
   Answer: A primary key uniquely identifies each row in a table.

2. What is a foreign key?
   Answer: A foreign key establishes a relationship between two tables.

3. What is normalization?
   Answer: Normalization is the process of organizing data to reduce redundancy and improve integrity.

4. What is 3NF?
   Answer: Third Normal Form removes transitive dependencies and ensures each non-key column depends on the key, the whole key, and nothing but the key.

5. What is the difference between DELETE and TRUNCATE?
   Answer: DELETE removes rows one by one and logs each row; TRUNCATE removes all rows faster and does not log row-by-row.

6. What is the purpose of an index?
   Answer: Indexes speed up data retrieval by allowing the database to find rows faster.

7. What is a join?
   Answer: A join combines rows from two or more tables based on related columns.

8. What is a subquery?
   Answer: A subquery is a query nested inside another query.

9. What is a transaction?
   Answer: A transaction is a sequence of SQL operations treated as a single unit of work.

10. What are ACID properties?
    Answer: Atomicity, Consistency, Isolation, and Durability.

11. What is the difference between INNER JOIN and LEFT JOIN?
    Answer: INNER JOIN returns matching rows only; LEFT JOIN returns all rows from the left table and matches from the right.

12. What is a stored procedure?
    Answer: A stored procedure is a reusable SQL program stored in the database.

13. What is a trigger?
    Answer: A trigger is a database object that automatically runs when certain events occur.

14. What is a view?
    Answer: A view is a virtual table based on the result of a query.

15. What is the difference between UNION and UNION ALL?
    Answer: UNION removes duplicates; UNION ALL includes all rows.

16. What is a CTE?
    Answer: A Common Table Expression is a temporary named result set used within a query.

17. What is a window function?
    Answer: A window function performs calculations across a set of rows related to the current row.

18. What is the purpose of GROUP BY?
    Answer: GROUP BY groups rows sharing values for aggregation.

19. What does HAVING do?
    Answer: HAVING filters grouped rows after aggregation.

20. What is the difference between WHERE and HAVING?
    Answer: WHERE filters rows before aggregation; HAVING filters after aggregation.

21. What is a correlated subquery?
    Answer: A correlated subquery references columns from the outer query.

22. What is a scalar subquery?
    Answer: A scalar subquery returns exactly one value.

23. What is the difference between RANK and DENSE_RANK?
    Answer: RANK leaves gaps after ties; DENSE_RANK does not.

24. What is a self join?
    Answer: A self join joins a table to itself.

25. What is an execution plan?
    Answer: An execution plan is the strategy the database uses to execute a query.

26. How can you improve query performance?
    Answer: By using indexes, avoiding unnecessary columns, writing efficient joins, and analyzing execution plans.

27. What is a NULL value?
    Answer: NULL represents unknown or missing data.

28. What is COALESCE?
    Answer: COALESCE returns the first non-NULL expression.

29. What is NULLIF?
    Answer: NULLIF returns NULL if two expressions are equal.

30. What is CASE?
    Answer: CASE returns different values based on conditions.

31. What is a check constraint?
    Answer: A check constraint ensures values satisfy a specified condition.

32. What is a unique constraint?
    Answer: A unique constraint ensures no duplicate values in a column or set of columns.

33. What is the difference between CHAR and VARCHAR?
    Answer: CHAR is fixed length; VARCHAR is variable length.

34. What is the difference between DATE, DATETIME, and TIMESTAMP?
    Answer: DATE stores dates, DATETIME stores date and time, TIMESTAMP stores date and time with timezone awareness in some systems.

35. What is an identity column?
    Answer: An identity column automatically generates sequential values.

36. What is a materialized view?
    Answer: A materialized view stores the query result physically.

37. What is the difference between a view and a table?
    Answer: A view is virtual and based on a query; a table stores data physically.

38. What is a recursive CTE?
    Answer: A recursive CTE references itself to generate rows recursively.

39. What is an alias in SQL?
    Answer: An alias gives a table or column a temporary name.

40. What is the purpose of ORDER BY?
    Answer: ORDER BY sorts query results.

41. What is the difference between HAVING and WHERE?
    Answer: WHERE filters before grouping; HAVING filters after grouping.

42. What is a cross join?
    Answer: A cross join returns the Cartesian product of two tables.

43. What is the difference between INTERSECT and INNER JOIN?
    Answer: INTERSECT returns distinct common rows from two queries; INNER JOIN combines rows from tables based on a condition.

44. What is an EXCEPT query?
    Answer: EXCEPT returns rows from the first query that are not in the second.

45. What is a natural join?
    Answer: A natural join joins tables based on columns with the same name.

46. What is the purpose of the LIMIT clause?
    Answer: LIMIT restricts the number of rows returned.

47. What is a computed column?
    Answer: A computed column is derived from an expression.

48. What is a deadlock?
    Answer: A deadlock occurs when two transactions block each other.

49. How do you prevent SQL injection?
    Answer: By using parameterized queries and prepared statements.

50. What is the difference between OLTP and OLAP?
    Answer: OLTP is transactional; OLAP is analytical and reporting-oriented.

51. What is a surrogate key?
    Answer: A surrogate key is a system-generated identifier used instead of natural business keys.

52. What is a composite key?
    Answer: A composite key is a primary key made of two or more columns.

53. What is the difference between a function and a stored procedure?
    Answer: Functions return a value and are used in expressions; procedures perform actions and may not return a single value.

54. What is a clustered index?
    Answer: A clustered index determines the physical order of rows in a table.

55. What is a non-clustered index?
    Answer: A non-clustered index stores a separate structure that points to rows.

56. What is the purpose of a CHECK constraint?
    Answer: It ensures a column value satisfies business rules.

57. What is the difference between DELETE and DROP?
    Answer: DELETE removes rows from a table; DROP removes the table structure.

58. What is the purpose of a transaction log?
    Answer: It records database changes for recovery and rollback.

59. What is the difference between COMMIT and ROLLBACK?
    Answer: COMMIT saves changes; ROLLBACK undoes them.

60. What is SAVEPOINT?
    Answer: SAVEPOINT creates a marker within a transaction to roll back part of it.

61. What is a schema?
    Answer: A schema is a logical container for database objects.

62. What is a role in SQL security?
    Answer: A role is a named set of privileges granted to users.

63. What is the purpose of GRANT and REVOKE?
    Answer: GRANT gives privileges; REVOKE removes them.

64. What is the difference between a temporary table and a CTE?
    Answer: Temporary tables are stored in tempdb and persist for the session; CTEs are temporary result sets within a single query.

65. What is a pivot table in SQL?
    Answer: A pivot transforms row data into column-based summaries.

66. What is a window frame?
    Answer: A window frame defines the subset of rows used in a window function.

67. What is the difference between LAG and LEAD?
    Answer: LAG accesses previous rows; LEAD accesses following rows.

68. What is the difference between FIRST_VALUE and LAST_VALUE?
    Answer: FIRST_VALUE returns the first value in the window, while LAST_VALUE returns the last value.

69. What is the purpose of NTILE?
    Answer: NTILE distributes rows into a specified number of buckets.

70. What is the purpose of ROW_NUMBER?
    Answer: ROW_NUMBER assigns a unique increasing integer to rows in a result set.

71. What is the difference between SUM and COUNT?
    Answer: SUM computes a total of numeric values; COUNT counts rows or non-NULL values.

72. What is AVG used for?
    Answer: AVG computes the average of a numeric expression.

73. What is MAX used for?
    Answer: MAX returns the maximum value in a set.

74. What is MIN used for?
    Answer: MIN returns the minimum value in a set.

75. What is an outer join?
    Answer: An outer join returns unmatched rows as well as matched rows.

76. What is a full outer join?
    Answer: A full outer join returns all rows from both tables, matching where possible.

77. What is a natural join?
    Answer: A natural join joins tables based on common column names.

78. What is data redundancy?
    Answer: Data redundancy is the unnecessary repetition of data across tables.

79. What is denormalization?
    Answer: Denormalization adds redundancy to improve query performance.

80. What is the difference between a logical and physical model?
    Answer: A logical model shows entities and relationships; a physical model shows implementation details like tables and columns.

81. How do you design indexing for a large table?
    Answer: Identify columns used in WHERE, JOIN, ORDER BY, and GROUP BY clauses.

82. What is a covering index?
    Answer: A covering index contains all columns needed to satisfy a query.

83. What is a hash join?
    Answer: A hash join uses a hash table to join large datasets.

84. What is a merge join?
    Answer: A merge join requires sorted inputs and joins based on equality conditions.

85. What is partitioning?
    Answer: Partitioning divides a large table into smaller logical parts.

86. What is a constraint violation?
    Answer: It occurs when data does not satisfy a constraint such as NOT NULL or CHECK.

87. How do you handle duplicate records?
    Answer: By using DISTINCT, GROUP BY, or deduplication queries.

88. What is the purpose of the EXPLAIN statement?
    Answer: EXPLAIN shows how the database plans to execute a query.

89. What is the difference between IN and EXISTS?
    Answer: IN checks membership in a list or subquery; EXISTS checks whether a subquery returns any rows.

90. What is the difference between ANY and ALL?
    Answer: ANY compares a value to any value in a set; ALL compares it to all values in the set.

91. What is the difference between a row-level and statement-level trigger?
    Answer: Row-level triggers run for each affected row; statement-level triggers run once per statement.

92. What is a foreign key cascade delete?
    Answer: It automatically deletes child rows when a parent row is deleted.

93. What is the difference between a left and right join?
    Answer: Left join preserves the left table; right join preserves the right table.

94. What is the difference between a view and a stored procedure?
    Answer: A view returns a result set; a stored procedure executes logic.

95. How do you optimize a slow query?
    Answer: Check indexes, reduce row counts, optimize joins, and use execution plans.

96. What is a database schema?
    Answer: A database schema is a collection of database objects such as tables, views, and procedures.

97. What is a data dictionary?
    Answer: A data dictionary stores metadata about the database structure.

98. What is the purpose of backup and restore?
    Answer: Backup protects data; restore recovers it after failure or loss.

99. What is database normalization?
    Answer: It is the process of reducing redundancy and dependency issues in a database.

100. What is the purpose of a portfolio SQL project?
     Answer: It demonstrates practical abilities in design, implementation, query writing, and database management.
