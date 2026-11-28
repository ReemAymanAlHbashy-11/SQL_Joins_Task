------- Create 
--create DataBase joins;
--Go
--USE joins;
--Go
-------  Part 1
USE joins;
DROP TABLE IF EXISTS ratings;
DROP TABLE IF EXISTS credits;
DROP TABLE IF EXISTS movies;
-----
create table movies (
    movie_id INT PRIMARY KEY,
    title    NVARCHAR(255),
    budget   BIGINT
);

create table credits (
    credit_id      INT PRIMARY KEY,
    movie_id       INT,
    person_name    NVARCHAR(255),
    role_type      NVARCHAR(100),
    character_name NVARCHAR(255),
    department     NVARCHAR(100),
    gender         NVARCHAR(50),
    nationality    NVARCHAR(100),
    salary         DECIMAL(18,2),
    credit_order   INT,
    CONSTRAINT FK_credits_movies FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
CREATE TABLE ratings (
    user_id  INT NOT NULL,
    movie_id INT NOT NULL,
    rating   DECIMAL(3,1),
    CONSTRAINT PK_ratings PRIMARY KEY (user_id, movie_id)
);

------- part2

insert into movies (movie_id , title , budget)
select id,title,budget from Smovies;

insert into credits (credit_id, movie_id,person_name,role_type,character_name,department,gender,nationality,salary,credit_order)
select id , movie_id,person_name , role , character_name, credit_type, gender, country, pay, order_index
from Scredits;

insert into ratings (user_id,movie_id,rating)
select user_id, movie_id,rating from Sratings;

--------------------------------------------------- testing
SELECT (SELECT COUNT(*) FROM movies)  AS movies_cnt,
       (SELECT COUNT(*) FROM credits) AS credits_cnt,
       (SELECT COUNT(*) FROM ratings) AS ratings_cnt;
SELECT (SELECT COUNT(*) FROM Smovies)  AS s_movies,
       (SELECT COUNT(*) FROM Scredits) AS s_credits,
       (SELECT COUNT(*) FROM Sratings) AS s_ratings;

-----------------------------------------------------------Questions
-------1
select distinct movie_id from ratings;

-------2
select m.title,r.rating 
from movies m
inner join  ratings r on m.movie_id = r.movie_id;
-------3
select Distinct  m.title , m.budget 
from movies m
inner join ratings r on m.movie_id=r.movie_id ;
-------4
select Distinct m.movie_id,m.title
from movies m
inner join credits c on m.movie_id=c.movie_id;
-------5
select m.movie_id,m.title , r.rating
from  movies m
left join ratings r on m.movie_id=r.movie_id;
-------6
select m.movie_id,m.title
from movies m
left join ratings r on m.movie_id=r.movie_id
where r.movie_id is null;
-------7
select m.movie_id ,m.title , avg(r.rating) as Avg_Rate
from movies m
left join ratings r on m.movie_id = r.movie_id
Group by m.movie_id , m.title;
-------8
select m.movie_id as movie, r.movie_id as rate
from movies m
full join ratings r on m.movie_id=r.movie_id;
-------9
select m.movie_id as movie ,r.movie_id as rate
from movies m 
full outer join ratings r on m.movie_id=r.movie_id
where m.movie_id is null
or r.movie_id is null;
-------10
select movie_id from movies 
union
select movie_id from ratings
order by movie_id;
-------11
select movie_id from movies 
union all
select movie_id from ratings
order by movie_id;
-------12
select title as BOTH
from movies
union all
select cast(user_id as nvarchar(255))
from ratings;
-------13
select m.movie_id, m.title, count(distinct r.user_id) as users_count
from movies m
inner join ratings r on m.movie_id = r.movie_id
group by  m.movie_id, m.title
having count(distinct r.user_id) > 10;
-------14
select m.movie_id, m.title, avg(r.rating) as Avg_rate
from movies m
inner join ratings r on m.movie_id = r.movie_id
group by  m.movie_id, m.title
having avg(r.rating) > (select avg(rating)from ratings);
-------15
select movie_id , title
from movies
where movie_id in (select movie_id from credits)
and   movie_id not in (select movie_id from ratings);


