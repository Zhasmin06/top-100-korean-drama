-- check that the data loaded correctly
select 'dramas' as tbl, count(*) as rows_found, 100 as rows_expected from dramas
union all select 'genres', count(*), 26 from genres
union all select 'drama_genres', count(*), 396 from drama_genres;
