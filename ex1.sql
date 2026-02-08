use ss5 ;
create table students (
student_id int  primary key AUTO_INCREMENT ,
full_name varchar(50) not null , 
birth_date DATE not null ,
gender varchar(50) not null ,
score varchar (50) 
) ;
SELECT 
    student_id,
    UPPER(full_name) AS full_name_upper
FROM students;
SELECT 
    full_name,
    YEAR(CURDATE()) - birth_date AS age
FROM students;


