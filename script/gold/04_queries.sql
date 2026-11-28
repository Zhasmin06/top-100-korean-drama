-- Q1
select title, release_year, rating
from dramas
where release_year >= 2019
  and rating >= 8.8
order by rating desc, title;

-- Q2
select distinct content_rating
from dramas
order by content_rating;

-- Q3
select count(*)                as total_dramas,
       round(avg(rating), 2)   as avg_rating,
       min(rating)             as min_rating,
       max(rating)             as max_rating,
       round(avg(episodes), 1) as avg_episodes,
       max(episodes)           as max_episodes
from dramas;

-- Q4
select release_year,
       count(*)              as drama_count,
       round(avg(rating), 2) as avg_rating
from dramas
group by release_year
order by release_year;

-- Q5
select release_year, count(*) as drama_count
from dramas
group by release_year
having count(*) > 10
order by drama_count desc;

-- Q6
select g.genre_name,
       count(*)                as drama_count,
       round(avg(d.rating), 2) as avg_rating
from genres g
join drama_genres dg on dg.genre_id = g.genre_id
join dramas d        on d.drama_id  = dg.drama_id
group by g.genre_name
order by drama_count desc;

-- Q7
select g.genre_name, count(*) as drama_count
from genres g
join drama_genres dg on dg.genre_id = g.genre_id
group by g.genre_name
having count(*) >= 20
order by drama_count desc, g.genre_name;

-- Q8
select d.title, count(*) as genre_count
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
group by d.title, d.drama_id
order by genre_count desc, d.title
limit 10;

-- Q9
select title, rating
from dramas
where rating > (select avg(rating) from dramas)
order by rating desc, title;

-- Q10
select title, rating
from dramas
where drama_id in (select dg.drama_id
                   from drama_genres dg
                   join genres g on g.genre_id = dg.genre_id
                   where g.genre_name = 'Thriller')
order by rating desc, title;

-- Q11
select case
           when rating >= 9.0 then 'Masterpiece'
           when rating >= 8.7 then 'Great'
           else 'Good'
       end as category,
       count(*) as drama_count
from dramas
group by 1
order by drama_count desc;

-- Q12 (union)
select d.title
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
join genres g        on g.genre_id  = dg.genre_id
where g.genre_name = 'Romance'
union
select d.title
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
join genres g        on g.genre_id  = dg.genre_id
where g.genre_name = 'Comedy'
order by title;

-- Q13 (intersect)
select d.title
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
join genres g        on g.genre_id  = dg.genre_id
where g.genre_name = 'Romance'
intersect
select d.title
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
join genres g        on g.genre_id  = dg.genre_id
where g.genre_name = 'Comedy'
order by title;

-- Q14 (except)
select d.title
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
join genres g        on g.genre_id  = dg.genre_id
where g.genre_name = 'Romance'
except
select d.title
from dramas d
join drama_genres dg on dg.drama_id = d.drama_id
join genres g        on g.genre_id  = dg.genre_id
where g.genre_name = 'Comedy'
order by title;

-- Q15
select title,
       rating,
       row_number() over (order by rating desc) as row_num,
       rank()       over (order by rating desc) as rank_num,
       dense_rank() over (order by rating desc) as dense_rank_num
from dramas
order by rating desc, title
limit 15;

-- Q16
with ranked as (
    select release_year, title, rating,
           row_number() over (partition by release_year
                              order by rating desc, rank_position) as rn
    from dramas
)
select release_year, title, rating
from ranked
where rn = 1
order by release_year;

-- Q17
with genre_rank as (
    select g.genre_name, d.title, d.rating,
           rank() over (partition by g.genre_name
                        order by d.rating desc) as rnk
    from dramas d
    join drama_genres dg on dg.drama_id = d.drama_id
    join genres g        on g.genre_id  = dg.genre_id
)
select genre_name, title, rating, rnk
from genre_rank
where rnk <= 3
order by genre_name, rnk, title;

-- Q18
select title,
       release_year,
       rating,
       round(avg(rating) over (partition by release_year), 2)          as year_avg,
       round(rating - avg(rating) over (partition by release_year), 2) as diff_from_year_avg
from dramas
order by release_year, diff_from_year_avg desc;

-- Q19
insert into dramas (title, release_year, episodes, duration_min, content_rating, rating, rank_position)
values ('My Test Drama', 2024, 12, 60, '15+ - Teens 15 or older', 7.5, 101);

-- Q20
update dramas
set rating = 8.0
where title = 'My Test Drama';

select * from dramas where title = 'My Test Drama';

-- Q21
delete from dramas
where title = 'My Test Drama';
