{{ config(materialized='table') }}

select
    city_id,
    city_name,
    country_code_2,
    country_code_3,
    nombre_pais,
    nombre_oficial_pais,
    capital_name,
    region,
    subregion,
    cantidad_habitantes,

    observed_at_unix,
    timezone_offset_seconds,
    visibility_meters,

    temp_kelvin,
    temp_celsius,
    feels_like_kelvin,
    feels_like_celsius,
    temp_min_kelvin,
    temp_max_kelvin,
    pressure_hpa,
    humidity_pct,
    sea_level_hpa,
    ground_level_hpa,

    wind_speed,
    wind_deg,
    wind_gust,
    longitude,
    latitude,
    cloudiness_pct,

    weather_id,
    weather_main,
    weather_description,
    weather_icon,

    flag_png_url,
    flag_svg_url,
    weather_extracted_at

from {{ ref('int_paises_clima') }}