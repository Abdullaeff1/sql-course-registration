-- Cədvəllərin silinmə ardıcıllığı asılılıqlara uyğun seçilir.
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS student_phones;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS instructors;
DROP TABLE IF EXISTS students;
DROP TABLE IF EXISTS departments;

-- Fakültələrin saxlanması
CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    building VARCHAR(50) NOT NULL
);

-- Müəllimlərin saxlanması
CREATE TABLE instructors (
    instructor_id INTEGER PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments (department_id)
);

-- Tələbələrin saxlanması
CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE
);

-- Tələbələrin telefon nömrələrinin saxlanması
CREATE TABLE student_phones (
    student_id VARCHAR(10) NOT NULL REFERENCES students (student_id),
    phone VARCHAR(20) NOT NULL,
    PRIMARY KEY (student_id, phone)
);

-- Kursların saxlanması
CREATE TABLE courses (
    course_code VARCHAR(15) PRIMARY KEY,
    course_title VARCHAR(150) NOT NULL,
    credits INTEGER NOT NULL CHECK (credits BETWEEN 1 AND 6),
    department_id INTEGER NOT NULL REFERENCES departments (department_id),
    instructor_id INTEGER NOT NULL REFERENCES instructors (instructor_id)
);

-- Kurs qeydiyyatları və qiymətlər
CREATE TABLE enrollments (
    student_id VARCHAR(10) NOT NULL REFERENCES students (student_id),
    course_code VARCHAR(15) NOT NULL REFERENCES courses (course_code),
    semester VARCHAR(30) NOT NULL,
    grade NUMERIC(5,2) CHECK (grade BETWEEN 0 AND 100),
    PRIMARY KEY (student_id, course_code, semester)
);