select * from denormalized;
-- load data
-- infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/denormalized.csv'
-- into table denormalized
-- columns terminated by';';
SHOW VARIABLES LIKE 'secure_file_priv';
SELECT COUNT(*) FROM denormalized WHERE star_name LIKE '%\r';

select distinct movie_id, title, ranking, budget, year, votes, duration, oscars, budget
from denormalized;

insert into movies
select distinct movie_id, title, ranking, budget, year, votes, duration, oscars, budget
from denormalized;
select * from movies