{{ config(materialized='view') }}

select
    upper(trim(cca2)) as country_code_2,
    upper(trim(cca3)) as country_code_3,

    json_extract_string("name", '$.common') as nombre_pais,
    json_extract_string("name", '$.official') as nombre_oficial_pais,

    json_extract_string(flags, '$.png') as flag_png_url,
    json_extract_string(flags, '$.svg') as flag_svg_url,
    json_extract_string(flags, '$.alt') as flag_descripcion,

    trim(region) as region,
    trim(subregion) as subregion,

    json_extract_string(capital, '$[0]') as capital_name,

    cast(population as bigint) as cantidad_habitantes,

    languages as languages_json,
    currencies as currencies_json,
    _airbyte_raw_id,
    _airbyte_extracted_at,
    _airbyte_meta

from {{ source('airbyte_restcountries', 'paises') }}