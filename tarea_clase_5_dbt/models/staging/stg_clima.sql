{{ config(materialized='view') }}

select
    cast(id as bigint) as city_id,
    trim(name) as city_name,
    cast(cod as integer) as status_code,

    cast(dt as bigint) as observed_at_unix,
    cast(timezone as integer) as timezone_offset_seconds,
    cast(visibility as integer) as visibility_meters,

    upper(json_extract_string(sys, '$.country')) as country_code_2,
    cast(json_extract_string(sys, '$.sunrise') as bigint) as sunrise_unix,
    cast(json_extract_string(sys, '$.sunset') as bigint) as sunset_unix,

    trim(base) as station_source,

    cast(json_extract_string(main, '$.temp') as double) as temp_kelvin,
    round(cast(json_extract_string(main, '$.temp') as double) - 273.15, 2) as temp_celsius,
    cast(json_extract_string(main, '$.feels_like') as double) as feels_like_kelvin,
    round(cast(json_extract_string(main, '$.feels_like') as double) - 273.15, 2) as feels_like_celsius,
    cast(json_extract_string(main, '$.temp_min') as double) as temp_min_kelvin,
    cast(json_extract_string(main, '$.temp_max') as double) as temp_max_kelvin,
    cast(json_extract_string(main, '$.pressure') as integer) as pressure_hpa,
    cast(json_extract_string(main, '$.humidity') as integer) as humidity_pct,
    cast(json_extract_string(main, '$.sea_level') as integer) as sea_level_hpa,
    cast(json_extract_string(main, '$.grnd_level') as integer) as ground_level_hpa,

    cast(json_extract_string(wind, '$.speed') as double) as wind_speed,
    cast(json_extract_string(wind, '$.deg') as integer) as wind_deg,
    cast(json_extract_string(wind, '$.gust') as double) as wind_gust,

    cast(json_extract_string(coord, '$.lon') as double) as longitude,
    cast(json_extract_string(coord, '$.lat') as double) as latitude,

    cast(json_extract_string(clouds, '$.all') as integer) as cloudiness_pct,

    cast(json_extract_string(weather, '$[0].id') as integer) as weather_id,
    json_extract_string(weather, '$[0].main') as weather_main,
    json_extract_string(weather, '$[0].description') as weather_description,
    json_extract_string(weather, '$[0].icon') as weather_icon,

    _airbyte_raw_id,
    _airbyte_extracted_at,
    _airbyte_meta

from {{ source('airbyte_openweather', 'clima') }}