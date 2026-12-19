-- Q1. Bütün tələbələri ada görə əlifba sırası ilə göstərin.
SELECT student_id, full_name, email
FROM students
ORDER BY full_name ASC, student_id ASC;

-- Q2. Krediti 4 və daha çox olan bütün kursları göstərin.
SELECT course_code, course_title, credits
FROM courses
WHERE credits >= 4
ORDER BY course_code;

-- Q3. Adı A hərfi ilə başlayan tələbələri tapın.
SELECT student_id, full_name
FROM students
WHERE full_name LIKE 'A%'
ORDER BY student_id;

-- Q4. Hər qeydiyyatı tələbənin adı, kursun adı, semestr və qiymətlə birlikdə göstərin.
SELECT s.full_name, c.course_title, e.semester, e.grade
FROM enrollments AS e
INNER JOIN students AS s ON s.student_id = e.student_id
INNER JOIN courses AS c ON c.course_code = e.course_code
ORDER BY e.student_id, e.course_code, e.semester;

-- Q5. Hər kursu müəllimin adı və fakültənin adı ilə birlikdə göstərin.
SELECT c.course_code, c.course_title, i.full_name, d.department_name
FROM courses AS c
INNER JOIN instructors AS i ON i.instructor_id = c.instructor_id
INNER JOIN departments AS d ON d.department_id = c.department_id
ORDER BY c.course_code;

-- Q6. Hər kursdakı tələbələrin sayını göstərin, tələbəsi olmayan kursları da daxil edin.
SELECT c.course_code, c.course_title, COUNT(DISTINCT e.student_id) AS student_count
FROM courses AS c
LEFT JOIN enrollments AS e ON e.course_code = c.course_code
GROUP BY c.course_code, c.course_title
ORDER BY c.course_code;
