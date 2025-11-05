-- 1. Thiết kế database SchoolDB
CREATE DATABASE SchoolDB;
USE SchoolDB;

-- 2a. Tạo bảng Students
CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    dob DATE
);

-- 2b. Tạo bảng Courses
CREATE TABLE Courses (
    course_id VARCHAR(10) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL
);

-- 2c. Tạo bảng Enrollments
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id VARCHAR(10) NOT NULL,
    grade CHAR(1),

    UNIQUE (student_id, course_id),
    
    -- 3a. student_id và course_id là khóa ngoại
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id),
    
    -- 3b. grade chỉ được phép là A, B, C, D, F
    CHECK (grade IN ('A', 'B', 'C', 'D', 'F'))
);