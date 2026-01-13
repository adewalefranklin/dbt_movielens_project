WITH raw_ratings AS ( SELECT* FROM {{ source('movielens_raw', 'ratings_raw') }} )
SELECT
    userId::INTEGER AS user_id,
    movieId::INTEGER AS movie_id,
    rating::FLOAT AS rating,
    timestamp::TIMESTAMP AS rating_timestamp
FROM raw_ratings