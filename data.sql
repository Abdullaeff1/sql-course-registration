-- Fakültələr
INSERT INTO departments (department_id, department_name, building) VALUES
    (1, 'Kompüter elmləri', 'A korpusu'),
    (2, 'Riyaziyyat', 'B korpusu'),
    (3, 'İqtisadiyyat', 'C korpusu'),
    (4, 'Fizika', 'D korpusu');

-- Müəllimlər
INSERT INTO instructors (instructor_id, full_name, department_id) VALUES
    (1, 'Rauf Əliyev', 1),
    (2, 'Nərmin Quliyeva', 1),
    (3, 'Elvin Səfərov', 1),
    (4, 'Sevinc Həsənova', 2),
    (5, 'Kamran Məlikov', 3),
    (6, 'Lalə Rzayeva', 4);

-- Tələbələr
INSERT INTO students (student_id, full_name, email) VALUES
    ('S101', 'Aysel Məmmədova', 'aysel.mammadova101@example.com'),
    ('S102', 'Tural Kərimov', 'tural.kerimov102@example.com'),
    ('S103', 'Leyla Hüseynova', 'leyla.huseynova103@example.com'),
    ('S104', 'Aydın Əliyev', 'aydin.aliyev104@example.com'),
    ('S105', 'Nigar Qasımova', 'nigar.qasimova105@example.com'),
    ('S106', 'Murad Rəhimov', 'murad.rehimov106@example.com'),
    ('S107', 'Aytən İsmayılova', 'aytan.ismayilova107@example.com'),
    ('S108', 'Elşən Abbasov', 'elshan.abbasov108@example.com'),
    ('S109', 'Günel Səfərova', 'gunel.safarova109@example.com'),
    ('S110', 'Orxan Həsənli', 'orxan.hasanli110@example.com'),
    ('S111', 'Rəna Əhmədova', 'rena.ahmadova111@example.com'),
    ('S112', 'Araz Məmmədli', 'araz.mammadli112@example.com'),
    ('S113', 'Zəhra Nəcəfova', 'zahra.najafova113@example.com'),
    ('S114', 'Təbriz Vəliyev', 'tabriz.valiyev114@example.com'),
    ('S115', 'Samir Bayramov', 'samir.bayramov115@example.com');

-- Tələbələrin telefon nömrələri
INSERT INTO student_phones (student_id, phone) VALUES
    ('S101', '+994 00 000 00 01'),
    ('S102', '+994 00 000 00 02'),
    ('S103', '+994 00 000 00 03'),
    ('S104', '+994 00 000 00 04'),
    ('S105', '+994 00 000 00 05'),
    ('S106', '+994 00 000 00 06'),
    ('S107', '+994 00 000 00 07'),
    ('S108', '+994 00 000 00 08'),
    ('S109', '+994 00 000 00 09'),
    ('S110', '+994 00 000 00 10'),
    ('S111', '+994 00 000 00 11'),
    ('S112', '+994 00 000 00 12'),
    ('S113', '+994 00 000 00 13'),
    ('S114', '+994 00 000 00 14'),
    ('S115', '+994 00 000 00 15'),
    ('S101', '+994 00 000 00 16'),
    ('S102', '+994 00 000 00 17'),
    ('S103', '+994 00 000 00 18'),
    ('S104', '+994 00 000 00 19'),
    ('S105', '+994 00 000 00 20');

-- Kurslar
INSERT INTO courses (course_code, course_title, credits, department_id, instructor_id) VALUES
    ('CS101', 'Proqramlaşdırmaya giriş', 4, 1, 1),
    ('CS205', 'Verilənlər bazası', 3, 1, 2),
    ('CS210', 'Python ilə data mühəndisliyi', 4, 1, 3),
    ('CS220', 'Kompüter şəbəkələri', 4, 1, 1),
    ('MATH201', 'Xətti cəbr', 3, 2, 4),
    ('MATH202', 'Riyazi analiz', 4, 2, 4),
    ('ECON110', 'Mikroiqtisadiyyat', 3, 3, 5),
    ('ECON210', 'Makroiqtisadiyyat', 3, 3, 5),
    ('PHYS101', 'Ümumi fizika', 4, 4, 6),
    ('PHYS102', 'Eksperimental fizika', 3, 4, 6);

-- Semestrlər üzrə qeydiyyatlar
INSERT INTO enrollments (student_id, course_code, semester, grade) VALUES
    ('S101', 'CS101', 'Payız 2026', 91),
    ('S101', 'MATH201', 'Payız 2026', 78),
    ('S101', 'CS205', 'Payız 2026', 86),
    ('S101', 'CS210', 'Payız 2026', 89),
    ('S101', 'CS101', 'Yaz 2026', 94),
    ('S102', 'CS101', 'Payız 2026', 65),
    ('S102', 'CS205', 'Payız 2026', 88),
    ('S102', 'CS220', 'Payız 2026', 74),
    ('S102', 'MATH201', 'Payız 2026', 70),
    ('S103', 'MATH201', 'Payız 2026', 95),
    ('S103', 'ECON110', 'Yaz 2026', 82),
    ('S104', 'CS101', 'Payız 2026', 84),
    ('S104', 'CS205', 'Payız 2026', 80),
    ('S104', 'MATH202', 'Yaz 2026', 87),
    ('S105', 'CS101', 'Payız 2026', 72),
    ('S105', 'CS210', 'Payız 2026', 76),
    ('S105', 'CS220', 'Yaz 2026', 81),
    ('S106', 'CS205', 'Payız 2026', 93),
    ('S106', 'MATH201', 'Payız 2026', 90),
    ('S106', 'CS210', 'Yaz 2026', 92),
    ('S107', 'CS220', 'Payız 2026', 67),
    ('S107', 'ECON110', 'Payız 2026', 73),
    ('S107', 'ECON210', 'Yaz 2026', 78),
    ('S108', 'MATH202', 'Payız 2026', 88),
    ('S108', 'ECON210', 'Payız 2026', 85),
    ('S108', 'MATH201', 'Yaz 2026', 91),
    ('S109', 'ECON110', 'Payız 2026', 79),
    ('S109', 'PHYS101', 'Payız 2026', 83),
    ('S109', 'CS101', 'Yaz 2026', 85),
    ('S110', 'CS210', 'Payız 2026', 96),
    ('S110', 'PHYS101', 'Payız 2026', 94),
    ('S110', 'CS205', 'Yaz 2026', 92),
    ('S111', 'CS220', 'Payız 2026', 61),
    ('S111', 'MATH202', 'Yaz 2026', 69),
    ('S112', 'ECON210', 'Payız 2026', 77),
    ('S112', 'ECON110', 'Yaz 2026', 74),
    ('S113', 'PHYS101', 'Payız 2026', 86),
    ('S113', 'CS220', 'Yaz 2026', 81),
    ('S114', 'MATH202', 'Payız 2026', 68),
    ('S114', 'PHYS101', 'Yaz 2026', 72);