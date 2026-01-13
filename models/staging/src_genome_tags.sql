WITH genome_tags_raw AS(SELECT* FROM {{ source('movielens_raw', 'genome_tags_raw') }})
SELECT
    tagId::INTEGER AS tag_id,
    tag::STRING AS tag
FROM genome_tags_raw