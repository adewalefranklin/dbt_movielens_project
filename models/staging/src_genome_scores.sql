WITH raw_genome_scores AS ( SELECT* FROM {{ source('movielens_raw', 'genome_scores_raw') }} )
SELECT
    movieId::INTEGER AS movie_id,
    tagId::INTEGER AS tag_id,
    relevance::FLOAT AS relevance
FROM raw_genome_scores