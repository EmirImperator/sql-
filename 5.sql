-- Создаем первый отчет: Студенты, их курсы и легендарные учителя
CREATE VIEW IF NOT EXISTS StudentCourses AS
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

-- Создаем второй отчет: Сколько курсов ведет каждая легенда
CREATE VIEW IF NOT EXISTS TeacherWorkload AS
SELECT 
    t.full_name AS [Имя преподавателя],
    COUNT(c.id) AS [Количество курсов]
FROM Teachers t
LEFT JOIN Courses c ON t.id = c.teacher_id
GROUP BY t.full_name;