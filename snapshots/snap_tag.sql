{% snapshot snap_tag %}

{{
    config(
      target_schema='snapshots',
      unique_key='surro_tag_id',
      strategy='timestamp',
      updated_at='tag_timestamp',
      invalidate_hard_deletes=true
    )
}}

select
    {{ dbt_utils.generate_surrogate_key(['user_id','movie_id','tag']) }} as surro_tag_id,
    user_id,
    movie_id,
    tag,
    tag_timestamp
from {{ ref('src_tags') }}
limit 100

{% endsnapshot %}