with eph_fct_table as (
    select *
    from {{ ref('ephemeral_movies_with_tags') }}
)
select
    movie_id,
    movie_title,
    tag_id,
    tag,
    relevance_score
    from eph_fct_table
    where relevance_score >= 0.5