{{ config(materialized='view') }}

-- InfoClimat
SELECT
    id_station,
    dh_utc AS observation_time,
    'infoclimat' AS source_network,
    temperature_celsius,
    pression_hpa,
    humidite_pourcent,
    point_de_rosee_celsius,
    vent_moyen_kmh,
    vent_rafales_kmh,
    vent_direction_deg,
    NULL::TEXT AS vent_direction_text,
    NULL::NUMERIC AS precipitation_rate_mm,
    NULL::NUMERIC AS precipitation_accum_mm,
    NULL::NUMERIC AS uv_index,
    NULL::NUMERIC AS solar_wm2,
    pluie_1h_mm,
    pluie_3h_mm,
    visibilite_m,
    nebulosite,
    neige_au_sol_cm,
    temps_omm
FROM {{ ref('stg_infoclimat') }}

UNION ALL

-- Weather Underground Ichtegem
SELECT
    'IICHTE19' AS id_station,
    time_observation AS observation_time,
    'weather_underground' AS source_network,
    temperature_celsius,
    pression_hpa,
    humidite_pourcent,
    point_de_rosee_celsius,
    vent_moyen_kmh,
    vent_rafales_kmh,
    NULL::NUMERIC AS vent_direction_deg,
    vent_direction AS vent_direction_text,
    precipitation_rate_mm,
    precipitation_accum_mm,
    uv_index,
    solar_wm2,
    NULL::NUMERIC AS pluie_1h_mm,
    NULL::NUMERIC AS pluie_3h_mm,
    NULL::NUMERIC AS visibilite_m,
    NULL::TEXT AS nebulosite,
    NULL::NUMERIC AS neige_au_sol_cm,
    NULL::TEXT AS temps_omm
FROM {{ ref('stg_wu_ichtegem') }}


UNION ALL

-- Weather Underground La Madeleine
SELECT
    'ILAMAD25' AS id_station,
    time_observation AS observation_time,
    'weather_underground' AS source_network,
    temperature_celsius,
    pression_hpa,
    humidite_pourcent,
    point_de_rosee_celsius,
    vent_moyen_kmh,
    vent_rafales_kmh,
    NULL::NUMERIC AS vent_direction_deg,
    vent_direction AS vent_direction_text,
    precipitation_rate_mm,
    precipitation_accum_mm,
    uv_index,
    solar_wm2,
    NULL::NUMERIC AS pluie_1h_mm,
    NULL::NUMERIC AS pluie_3h_mm,
    NULL::NUMERIC AS visibilite_m,
    NULL::TEXT AS nebulosite,
    NULL::NUMERIC AS neige_au_sol_cm,
    NULL::TEXT AS temps_omm
FROM {{ ref('stg_wu_lamadeleine') }}