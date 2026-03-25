{{ config(materialized='table') }}

select
    c.country_code_2,
    c.country_code_3,
    c.nombre_pais,
    l.key as language_code,
    trim(both '"' from cast(l.value as varchar)) as language_name
from {{ ref('stg_paises') }} c,
     json_each(c.languages_json) as l
where c.languages_json is not null