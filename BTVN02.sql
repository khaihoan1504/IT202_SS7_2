/* 1. Do dùng bảng ảo mà lại không dùng bí danh, dùng bí danh để xác định được bảng nào 
sẽ được gọi lên */

SELECT SUM(total_spent)
FROM (
	SELECT student_id, SUM(amount) as total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS new_table;