{% macro scd_status() %}
case
  when dbt_valid_to is null then 'CURRENT'
  else 'HISTORICAL'
end
{% endmacro %}