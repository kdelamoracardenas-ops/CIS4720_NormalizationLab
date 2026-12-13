/* ================================================================
   CIS 4720  Normalization Lab
   Starter file: normalization_lab_starter.sql

   Name: __Kimberly De La Mora____________________________
   Date: _____11/19/2026_______________________

   Work in this file and keep its name. It lives in your OneDrive
   folder CIS4720_Normalization, and it is the one file you publish
   to GitHub at the end.

   Write a comment in your own words above every statement.
   Total: 10 points.

   For EVERY problem below, complete all five steps:

     Step 1  DIAGNOSE  Which normal form (1NF, 2NF, or 3NF) does the
                       table break? Why? Name the columns involved.
     Step 2  DESIGN    List your new tables. Mark the primary key (PK)
                       and every foreign key (FK).
     Step 3  CREATE    WriteCREATE DATABASE IF NOT EXISTS misc_db;USE misc_db;Create table Pet_Table (
                       Create parent tables before child tables.
     Step 4  INSERT    Insert at least TWO rows into EVERY table.
                       Insert parent rows before child rows.
     Step 5  JOIN      Write one SELECT with JOINs that shows the data
                       from all of the problem's tables together.

   Use ONLY the table names given in each problem.
   The whole file must run from top to bottom without errors.
   ================================================================ */

CREATE DATABASE IF NOT EXISTS misc_db;
USE misc_db;


/* ================================================================
   PROBLEM 1  Pet owners and their pets                 (2 points)
   ================================================================

   A pet grooming shop keeps one table named owner_pets:

     owner_id, owner_name, owner_city, pet1_name, pet2_name, pet3_name

   Sample rows:

   owner_id | owner_name   | owner_city | pet1_name | pet2_name | pet3_name
   =========+==============+============+===========+===========+==========
   1        | Maria Lopez  | Turlock    | Bella     | Max       | NULL
   2        | James Chen   | Modesto    | Luna      | NULL      | NULL
   3        | Priya Singh  | Ceres      | Rocky     | Daisy     | Coco

   The shop just signed up a customer with four pets.

   Use these table names:  owner, pet

   Step 1  DIAGNOSE:


   Step 2  DESIGN:


*/

/* Step 3  CREATE */

CREATE table Owner_Table (
   owner_id INT primary key,
   owner_name VARCHAR(50),
   owner_city VARCHAR(50),
   owner_pet VARCHAR(50)
);
Create table Pet_Table (
   owner_id INT,
   pet_name VARCHAR(50),
   PRIMARY KEY (owner_id, pet_name),
   FOREIGN KEY (owner_id) REFERENCES Owner_table(owner_id)

);

/* Step 4  INSERT */



INSERT INTO Owner_table (owner_id, owner_city, owner_name) VALUES
(1, 'Maria Lopez', 'Turlock'),
(2, 'James Chen', 'Modesto');
INSERT INTO Pet_table (owner_id, pet_name) VALUES
(1, 'Bella'),
(1, 'Max'),
(2, 'Luna');

/* Step 5  JOIN */

SELECT owner_table.owner_id, owner_table.owner_city, owner_table.owner_name, pet_table.pet_name
FROM owner_table
 JOIN pet_table on owner_table.owner_id = pet_table.owner_id

/* ================================================================
   PROBLEM 2  Apartment buildings and units             (2 points)
   ================================================================

   A property manager keeps one table named building_unit.
   Unit numbers repeat across buildings (every building has a 101),
   so the primary key is (building_id, unit_number).

     building_id, unit_number, building_name, building_address,
     bedrooms, monthly_rent

   Sample rows:

   building_id | unit_number | building_name | building_address  | bedrooms | monthly_rent
   ============+=============+===============+===================+==========+=============
   B1          | 101         | Oak Terrace   | 100 Oak St        | 1        | 1250.00
   B1          | 102         | Oak Terrace   | 100 Oak St        | 2        | 1600.00
   B2          | 101         | Canal Court   | 45 Canal Dr       | 2        | 1550.00
   B2          | 201         | Canal Court   | 45 Canal Dr       | 3        | 1900.00

   Hint: look at which columns need BOTH key columns and which
   need only one of them.

   Use these table names:  building, apartment_unit

   Step 1  DIAGNOSE:


   Step 2  DESIGN:


*/

/* Step 3  CREATE */
CREATE table building (
   building_id VARCHAR(5) Primary Key,
   building_name VARCHAR(50),
   building_adress VARCHAR(100)
);
Create table apartment_unit (
   building_id VARCHAR(5),
   unit_number INT,
   bedrooms INT,
   monthly_rent DECIMAL(10,2),
   PRIMARY KEY (Building_id, unit_number),
   Foreign Key (building_id) References Building(Building_id)
);

/* Step 4  INSERT */
INSERT INTO building (building_id, building_name, building_adress) VALUES
('B1','Oak Terrance', '100 OAK STREET'),
('B2', 'Oak Terrance', '100 OAK STREET');

INSERT INTO apartment_unit (building_id, unit_number, bedrooms, monthly_rent) VALUES
('B1', 101, 1, 1250.00),
('B2', 102, 2, 1600.00);

/* Step 5  JOIN */
SELECT building.building_id, building.building_name, building.building_adress, apartment_unit.unit_number, apartment_unit.bedrooms, apartment_unit.monthly_rent
FROM building
JOIN apartment_unit on building.building_id = apartment_unit.building_id;


/* ================================================================
   PROBLEM 3  Employees and departments                 (2 points)
   ================================================================

   A company keeps one table named employee_info.
   The primary key is emp_id.

     emp_id, emp_name, hire_year, dept_id, dept_name, dept_phone

   Sample rows:

   emp_id | emp_name      | hire_year | dept_id | dept_name  | dept_phone
   =======+===============+===========+=========+============+=============
   E01    | Linda Park    | 2019      | D10     | Accounting | 209.555.0300
   E02    | Raj Mehta     | 2021      | D20     | Marketing  | 209.555.0400
   E03    | Carlos Vega   | 2022      | D10     | Accounting | 209.555.0300
   E04    | Emma Wilson   | 2024      | D20     | Marketing  | 209.555.0400

   Accounting gets a new phone number. How many rows must change?
   What happens to the Marketing department if Raj and Emma both quit?

   Use these table names:  department, employee

   Step 1  DIAGNOSE:


   Step 2  DESIGN:


*/

/* Step 3  CREATE */
CREATE TABLE department (
   dept_id INT PRIMARY KEY,
   dept_name VARCHAR(50),
   dept_phone VARCHAR(15)
);

CREATE TABLE EMPLOYEE (
   emp_id INT PRIMARY KEY,
   emp_name VARCHAR(50),
   hire_year INT,
   dept_id INT,
   FOREIGN KEY (dept_id)  references department(dept_id)
);

/* Step 4  INSERT */
Insert into department (dept_id, dept_name, dept_phone) VALUES
(10, 'ACCOUNTING', '209.555.0300'),
(20,'Marketing', '209.555.0400');


INSERT INTO EMPLOYEE (emp_id, emp_name, hire_year, dept_id) VALUES
(01,'Linda Park', 2019, 10),
(02, 'Raj Mehta', 2021, 20);

/* Step 5  JOIN */

SELECT employee.emp_id, employee.emp_name, employee.hire_year, department.dept_id, department.dept_name, department.dept_phone
FROM employee
JOIN department on department.dept_id = employee.dept_id;

/* ================================================================
   PROBLEM 4  Students and courses                     (2.5 points)
              This problem REQUIRES a bridge table with a
              composite primary key.
   ================================================================

   A college keeps one table named student_course.
   One student takes many courses, and one course has many students.

     student_id, student_name, student_major, course_id,
     course_name, course_description, units, grade

   Sample rows:

   student_id | student_name | student_major | course_id | course_name        | course_description                 | units | grade
   ===========+==============+===============+===========+====================+====================================+=======+======
   S100       | Ana Torres   | CIS           | CIS4720   | Database Mgmt      | Relational design and SQL          | 3     | A
   S100       | Ana Torres   | CIS           | CIS2000   | Intro to Python    | Programming fundamentals in Python | 3     | B
   S200       | Ben Shah     | Business      | CIS4720   | Database Mgmt      | Relational design and SQL          | 3     | B
   S300       | Chloe Nguyen | CIS           | CIS2000   | Intro to Python    | Programming fundamentals in Python | 3     | A

   Questions to think about:
     Which columns describe only the STUDENT?
     Which columns describe only the COURSE?
     Which column describes "this student in this course"?

   Use these table names:  student, course, enrollment
   enrollment is the bridge table. Its primary key must be the
   composite key (student_id, course_id), and each of those columns
   must also be a foreign key.

   Step 1  DIAGNOSE:


   Step 2  DESIGN:


*/

/* Step 3  CREATE */

CREATE TABLE student (
   student_id VARCHAR(5) PRIMARY KEY,
   student_NAME VARCHAR(50),
   student_major VARCHAR(50)
);

CREATE TABLE COURSE (
   COURSE_ID VARCHAR(8) PRIMARY KEY,
   COURSE_NAME VARCHAR(50),
   COURSE_DESCRIPTION VARCHAR(100),
   UNITS INT
);

CREATE TABLE ENROLLEMENT(
   student_id VARCHAR(5),
   course_id VARCHAR(8),
   grade VARCHAR(2),
   Primary Key (student_id, course_id),
   Foreign key (student_id) REFERENCES student(student_id),
   Foreign Key (course_id) REFERENCES course(course_id)
);
/* Step 4  INSERT
   Enroll at least one student in two courses, and put at least two
   students in the same course, so the many to many relationship shows. */
INSERT INTO STUDENT (student_id, student_name, student_major) VALUES
('S100', 'Ana Torres', 'CIS'),
('S200', 'Ben Shah', 'Business'),
('S300', 'Chloe Nguyen', 'CIS');


INSERT INTO COURSE (COURSE_ID, course_name, course_description, units) VALUES
('CIS4720', 'DATABASE MGT', 'Relational design and SQL', 3),
('CIS2000', 'INTRO TO PYTHON', 'Programming fundamentals in Python',3); 


INSERT INTO ENROLLEMENT (student_id, course_id, grade) values
('S100', 'CIS4720', 'A'),
('S100', 'CIS2000', 'B'),
('S200', 'CIS4720', 'B'),
('S300', 'CIS2000', 'A');

/* Step 5  JOIN  (three tables: student, enrollment, course) */
SELECT STUDENT.STUDENT_ID, STUDENT.STUDENT_NAME, STUDENT.STUDENT_MAJOR, COURSE.COURSE_ID, COURSE.COURSE_DESCRIPTION, COURSE.UNITS, ENROLLEMENT.GRADE
FROM STUDENT 
JOIN ENROLLEMENT on STUDENT.STUDENT_ID = ENROLLEMENT.STUDENT_ID
JOIN COURSE ON ENROLlEMENT.COURSE_ID =course.COURSE_ID;


drop database misc_db;