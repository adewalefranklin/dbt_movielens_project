WITH src_scores as (
    select*  from {{ ref ('src_genome_scores') }}
)
select
    movie_id,
    tag_id,
    round(relevance, 4) AS relevance_score
from src_scores
where relevance >= 0
