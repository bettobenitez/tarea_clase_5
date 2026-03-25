{{ config(materialized='table') }}

select
    country_code_2,
    country_code_3,
    nombre_pais,
    nombre_oficial_pais,
    capital_name,
    region,
    subregion,
    cantidad_habitantes,
    flag_png_url,
    flag_svg_url,
    flag_descripcion,
    clasificacion,
    extracted_at

from {{ ref('int_campo_paises') }}