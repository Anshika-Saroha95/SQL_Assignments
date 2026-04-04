#DDL Practical Questions 
#1. Create a table Student with columns: 
#o student_id (Primary Key) 
#o name 
#o age 
#o email (unique)

CREATE DATABASE school;
USE school;
CREATE TABLE student(
  student_id INT PRIMARY KEY,
  name VARCHAR(30),
  age INT,
  email VARCHAR(100) UNIQUE 
);


#2. Create a table Course with: 
#o course_id 
#o course_name 
#o duration 

CREATE TABLE IF NOT EXISTS course(
course_id INT PRIMARY KEY,
course_name VARCHAR(50),
duration INT
);
SELECT * FROM course;

#3. Add a column phone_number to the Student table.

ALTER TABLE student
ADD phone_number VARCHAR(15);

#4. Change the datatype of age from INT to SMALLINT.
ALTER TABLE student 
MODIFY age SMALLINT;

#5. Rename the table Student to Students. 
ALTER TABLE student
RENAME TO students;

#6. Drop the column duration from the Course table.
ALTER TABLE course DROP COLUMN duration;

 #7. Add a CHECK constraint to ensure age >= 18.
 ALTER TABLE students 
 ADD CONSTRAINT chk_age
 CHECK (age >= 18);
 
 # Check ensures that the values in a column satisfy a specific condition.
 
 
 #8. Create a table Employee with a foreign key referencing Course(course_id). 
CREATE TABLE employee(
employ_id INT PRIMARY KEY,
employ_name VARCHAR(70),
course_id INT,
FOREIGN KEY (course_id) REFERENCES course(course_id)
); 
 
SHOW TABLES;

#9. Remove the foreign key constraint from the Employee table.

ALTER TABLE employee
DROP FOREIGN KEY employee_ibfk_1;

#10. Delete all rows from Employee without deleting its structure. 
TRUNCATE TABLE employee;


 #DML Practical Questions 
#1. Insert 5 records into the Students table. 

INSERT INTO students
 (student_id, name, age, email, phone_number) 
 VALUES
(1, 'Anshika', 20, 'anshika@gmail.com', '9876543210'),
(2, 'Rahul', 22, 'rahul@gmail.com', '9123456780'),
(3, 'Priya', 19, 'priya@gmail.com', '9988776655'),
(4, 'Aman', 21, 'aman@gmail.com', '9871234560'),
(5, 'Neha', 23, 'neha@gmail.com', '9012345678');


#2. Insert multiple records into Course using a single query. 

INSERT INTO course
(course_id , course_name)
VALUES
(1, 'Full Stack'),
(2, 'Data Analytics'),
(3, 'Data Science'),
(4, 'Mern Stack');

#3. Display all records from Students. 
SELECT * FROM students;

#4. Display only name and email from Students.
SELECT name, email
FROM students;

#5. Update the email of a student whose student_id = 3. 
UPDATE students
SET email = 'newemail@gmail.com'
WHERE student_id = 3;

#6. Increase age of all students by 1 year. 
UPDATE students
SET age = age + 1;

#7. Delete a student record where student_id = 5. 
DELETE FROM students
WHERE student_id = 5;

#8. Display students whose age is greater than 20.
SELECT * FROM students
WHERE age > 20;

#9. Display students sorted by age in descending order.
SELECT * FROM students
ORDER BY age DESC;
 
#10. Display only the first 3 records from Students.
SELECT * FROM students
LIMIT 3;














 
 
 









