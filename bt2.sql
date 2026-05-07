-- Tính tổng tiền từ các học viên VIP (> 10 triệu)

SELECT COALESCE(SUM(total_spent), 0) AS total_vip_revenue
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS vip_students;