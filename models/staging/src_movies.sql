WITH raw_movies AS (
    SELECT*  FROM {{ source('movielens_raw', 'movie_raw') }}
)

SELECT movieId::integer AS movie_id, title::string AS title, genres::string AS genres
FROM raw_movies