CREATE DATABASE college;
USE college;
CREATE TABLE teacher(
  id INT,
  name VARCHAR(30),
  subject varchar(30),
  salary INT
);
INSERT INTO teacher
(id,name,subject,salary)
VALUES
(23,"ajay","math",50000),
(47,"bharat","english",60000),
(18,"chetan","chemistry",45000),
(9,"divya","physics",75000);

SELECT * FROM teacher;

SELECT * from teacher
where salary>55000;

alter table teacher
change column salary ctc INT DEFAULT 55000;
SELECT * FROM teacher;

update teacher
set ctc=ctc*0.25 +ctc;

alter table teacher
add  column city varchar(30) default "Gurgaon";

alter table teacher
drop column ctc;