{{ config(materialized='incremental', incremental_strategy='merge', unique_key='RATING_ID') }}

with src_ratings as (

    select
        user_id,
        movie_id,
        rating,
        rating_timestamp,
        md5(concat(user_id, '_', movie_id, '_', rating_timestamp)) as rating_id
    from {{ ref('src_ratings') }}
    where rating is not null

    {% if is_incremental() %}
      and rating_timestamp > (
          select coalesce(max(t."TIMESTAMP"), '1900-01-01'::timestamp)
          from {{ this }} t
      )
    {% endif %}

)

select *
from src_ratings
