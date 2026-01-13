with users as (

    select user_id
    from {{ ref('src_ratings') }}

    union
    select user_id
    from {{ ref('src_tags') }}

)

select
    user_id
from users
where user_id is not null
