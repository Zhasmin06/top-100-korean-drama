# Database schema

- `dramas`: one row per drama (id, title, release year, episodes, duration in minutes, content rating, rating, rank).
- `genres`: 26 unique genres.
- `drama_genres`: link table between dramas and genres (many-to-many), primary key is the pair (drama_id, genre_id).
- `raw_dramas`: temporary table with the CSV data exactly as in the file.

## Data cleaning

| Problem in the CSV | Fix |
|---|---|
| Rank is text (`#1`) | `replace(rank_text, '#', '')::int` |
| Duration is text (`1 hr. 30 min.`) | `substring` extracts hours and minutes, converted to minutes |
| Genres are in one cell | `string_to_array` + `unnest` split them into rows |
| Extra spaces | `trim` |
| Two dramas are called "Kingdom" | tables are joined by the unique `rank_position`, not by title |
