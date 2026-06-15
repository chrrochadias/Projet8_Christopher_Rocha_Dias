{{ config(materialized='view') }}

select
    "Time" as time_observation,
    ROUND((REGEXP_REPLACE("Temperature", '[^0-9.]', '', 'g')::NUMERIC - 32) * 5.0/9.0, 1) AS temperature_celsius,
    ROUND((REGEXP_REPLACE("Dew_Point", '[^0-9.]', '', 'g')::NUMERIC - 32) * 5.0/9.0, 1) AS point_de_rosee_celsius,
    REGEXP_REPLACE("Humidity", '[^0-9.]', '', 'g')::NUMERIC AS humidite_pourcent,
    "Wind" AS vent_direction,
    ROUND(REGEXP_REPLACE("Speed", '[^0-9.]', '', 'g')::NUMERIC * 1.60934, 1) AS vent_moyen_kmh,
    ROUND(REGEXP_REPLACE("Gust", '[^0-9.]', '', 'g')::NUMERIC * 1.60934, 1) AS vent_rafales_kmh,
    ROUND(REGEXP_REPLACE("Pressure", '[^0-9.]', '', 'g')::NUMERIC * 33.8639, 1) AS pression_hpa,
    ROUND(REGEXP_REPLACE("Precip__Rate_", '[^0-9.]', '', 'g')::NUMERIC * 25.4, 1) AS precipitation_rate_mm,
    ROUND(REGEXP_REPLACE("Precip__Accum_", '[^0-9.]', '', 'g')::NUMERIC * 25.4, 1) AS precipitation_accum_mm,
    "UV"::NUMERIC AS uv_index,
    REGEXP_REPLACE("Solar"::TEXT, '[^0-9.]', '', 'g')::NUMERIC AS solar_wm2
from {{ source('raw', 'wu_lamadeleine_raw') }}