with src_movies as (
    select*  from {{ ref ('src_movies') }}
)
select
    movie_id,
    initcap(trim(title)) AS movie_title,
    split(genres, '|') AS genre_array,
    genres
from src_movies