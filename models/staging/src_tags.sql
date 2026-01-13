WITH tags_raw AS ( SELECT* FROM {{ source('movielens_raw', 'tags_raw') }} )
SELECT
    userId::INTEGER AS user_id,
    movieId::INTEGER AS movie_id,
    tag::STRING AS tag,
    timestamp::TIMESTAMP_NTZ as tag_timestamp
FROM tags_raw