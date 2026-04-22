USE instagram;
select * from user
where age<16;

select * from user
where age+1=18;

select * from user
where age>15 OR followers>200;

select * from user
where age BETWEEN 15 AND 17;

SELECT * from user 
where email in ("bob123@gmail.com","casey@email.com","abc@gmail.com");

select * from user
where age NOT BETWEEN 15 AND 17;

SELECT 
    *
FROM
    user
WHERE
    age > 15
LIMIT 1;

select * from user
ORDER BY followers ASC;

SELECT max(followers)
from user;

SELECT age,count(id)
FROM user
group by age;

SELECT age,max(followers)
FROM user
group by age
having max(followers)>200;

update user
SET followers=600
where age=16;

SET SQL_SAFE_UPDATES=0;

DELETE from user
where age=14;

ALTER table user
add column city varchar(50) default "Delhi";

ALTER table user
drop column age;

ALTER table user
rename to insta_user;

ALTER table insta_user
rename to user;

alter table user
change column followers subscribers INT default 0;

INSERT into user
(id,name,email,following)
values
(7,"ram","ram123@gmail.com",300);

alter table user
modify column subscribers INT default 500;

SELECT * from user;
