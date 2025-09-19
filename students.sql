-- SQL script to create a database and a table for student information
Create database students;
Use students;
Create table student_info (
    id INT PRIMARY KEY,
    name VARCHAR(100),
    age INT,
    grade VARCHAR(10),
    email VARCHAR(100) UNIQUE
);

-- Additional table to store courses taken by students
create table student_courses (
    student_id INT,
    course_name VARCHAR(100),
    FOREIGN KEY (student_id) REFERENCES student_info(id)
);

-- Additional table to store student addresses
create table student_addresses (
    student_id INT,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    zip_code VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES student_info(id)
);

-- Insert sample data into student_info table
INSERT INTO student_info (id, name, age, grade, email) VALUES
(1, 'Alice Johnson', 20, 'A', 'alice.johnson@example.com'), 
(2, 'Bob Smith', 22, 'B', 'bob.smith@example.com');
INSERT INTO student_courses (student_id, course_name) VALUES
(1, 'Mathematics'), 
(1, 'Physics'), 
(2, 'Chemistry');
INSERT INTO student_addresses (student_id, address, city, state, zip_code) VALUES
(1, '123 Maple St', 'Springfield', 'IL', '62701'),
(2, '456 Oak St', 'Springfield', 'IL', '62702');        


