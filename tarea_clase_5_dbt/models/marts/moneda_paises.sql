{{ config(materialized='table') }}

select
    c.country_code_2,
    c.country_code_3,
    c.nombre_pais,
    cur.key as currency_code,
    json_extract_string(cur.value, '$.name') as currency_name,
    json_extract_string(cur.value, '$.symbol') as currency_symbol
from {{ ref('stg_paises') }} c,
     json_each(c.currencies_json) as cur
where c.currencies_json is not null