CREATE VIEW StudentCourses AS
SELECT 
    s.full_name AS [Имя студента],
    c.title AS [Название курса],
    t.full_name AS [Имя преподавателя],
    e.enroll_date AS [Дата записи],
    e.grade AS [Оценка]
FROM Enrollments e
JOIN Students s ON e.student_id = s.id
JOIN Courses c ON e.course_id = c.id
JOIN Teachers t ON c.teacher_id = t.id;