{{ config(materialized='view') }}

select
    country_code_2,
    country_code_3,
    nombre_pais,
    nombre_oficial_pais,
    capital_name,
    region,
    subregion,
    cantidad_habitantes,
	flag_descripcion,
    case
        when cantidad_habitantes >= 100000000 then 'Muy grande'
        when cantidad_habitantes >= 10000000 then 'Grande'
        when cantidad_habitantes >= 1000000 then 'Mediano'
        else 'Pequeño'
    end as clasificacion,
    flag_png_url,
    flag_svg_url,
    _airbyte_extracted_at as extracted_at
from {{ ref('stg_paises') }}