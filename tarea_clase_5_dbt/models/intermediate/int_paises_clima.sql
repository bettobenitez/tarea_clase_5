{{ config(materialized='view') }}

select
    w.city_id,
    w.city_name,
    w.country_code_2,
    c.country_code_3,
    c.nombre_pais,
    c.nombre_oficial_pais,
    c.capital_name,
    c.region,
    c.subregion,
    c.cantidad_habitantes,

    w.observed_at_unix,
    w.timezone_offset_seconds,
    w.visibility_meters,

    w.temp_kelvin,
    w.temp_celsius,
    w.feels_like_kelvin,
    w.feels_like_celsius,
    w.temp_min_kelvin,
    w.temp_max_kelvin,
    w.pressure_hpa,
    w.humidity_pct,
    w.sea_level_hpa,
    w.ground_level_hpa,

    w.wind_speed,
    w.wind_deg,
    w.wind_gust,
    w.longitude,
    w.latitude,
    w.cloudiness_pct,

    w.weather_id,
    w.weather_main,
    w.weather_description,
    w.weather_icon,

    c.flag_png_url,
    c.flag_svg_url,

    w._airbyte_extracted_at as weather_extracted_at
from {{ ref('stg_clima') }} w
left join {{ ref('stg_paises') }} c
  on w.country_code_2 = c.country_code_2