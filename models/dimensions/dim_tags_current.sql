select
  *,
  {{ scd_status() }} as record_status
from {{ ref('snap_tag') }}

