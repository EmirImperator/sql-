CREATE VIEW TeacherWorkload AS
SELECT 
    t.full_name AS [Имя преподавателя],
    COUNT(c.id) AS [Количество курсов]
FROM Teachers t
LEFT JOIN Courses c ON t.id = c.teacher_id
GROUP BY t.full_name;