select surro_tag_id
from {{ ref('snap_tag') }}
where dbt_valid_to is null
group by surro_tag_id
having count(*) > 1
