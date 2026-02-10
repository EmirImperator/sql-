-- 1. Добавляем преподавателей (теперь это легенды)
INSERT INTO Teachers (full_name, email, experience_years) VALUES 
('Майкл Джордан', 'mj23@edu.com', 15),
('Коби Брайант', 'mamba@edu.com', 20),
('Эмир Легендарный', 'emir@edu.com', 7);

-- 2. Добавляем курсы
INSERT INTO Courses (title, hours, teacher_id) VALUES 
('Basketball Fundamentals', 40, 1),
('Mamba Mentality', 30, 2),
('Advanced Leadership', 25, 3),
('Defense Masterclass', 60, 1);

-- 3. Добавляем студентов
INSERT INTO Students (full_name, email, birth_date, city) VALUES 
('Андрей Смирнов', 'andrey@mail.com', '2000-01-15', 'Москва'),
('Елена Кузнецова', 'elena@mail.com', '1998-05-20', 'Алматы');

-- 4. Добавляем записи на курсы (Enrollments)
INSERT INTO Enrollments (student_id, course_id, enroll_date, grade) VALUES 
(1, 1, '2023-09-01', 99),
(1, 2, '2023-09-05', 100),
(2, 1, '2023-09-01', 88),
(2, 3, '2023-10-10', 95),
(1, 4, '2023-11-01', 92),
(2, 4, '2023-11-01', 97),
(2, 2, '2023-12-01', 90);