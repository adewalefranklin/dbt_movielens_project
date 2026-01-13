WITH links_raw AS ( SELECT* FROM {{ source('movielens_raw', 'links_raw') }} )
SELECT
    movieId::INTEGER AS movie_id,
    imdbId::STRING AS imdb_id,
    tmdbId::INTEGER AS tmdb_id
FROM links_raw