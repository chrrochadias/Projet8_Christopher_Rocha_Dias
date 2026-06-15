{{ config(materialized='table') }}

SELECT
    id_station,
    observation_time,
    source_network,
    temperature_celsius,
    pression_hpa,
    humidite_pourcent,
    point_de_rosee_celsius,
    vent_moyen_kmh,
    vent_rafales_kmh,
    vent_direction_deg,
    vent_direction_text,
    precipitation_rate_mm,
    precipitation_accum_mm,
    uv_index,
    solar_wm2,
    pluie_1h_mm,
    pluie_3h_mm,
    visibilite_m,
    nebulosite,
    neige_au_sol_cm,
    temps_omm
FROM {{ ref('int_weather_observations') }}