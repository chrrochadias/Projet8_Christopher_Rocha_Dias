{{ config(materialized='view') }}

-- Station Armentières (00052)
SELECT
    elem->>'id_station' AS id_station,
    elem->>'dh_utc' AS dh_utc,
    (elem->>'temperature')::NUMERIC AS temperature_celsius,
    (elem->>'pression')::NUMERIC AS pression_hpa,
    (elem->>'humidite')::NUMERIC AS humidite_pourcent,
    (elem->>'point_de_rosee')::NUMERIC AS point_de_rosee_celsius,
    (elem->>'vent_moyen')::NUMERIC AS vent_moyen_kmh,
    (elem->>'vent_rafales')::NUMERIC AS vent_rafales_kmh,
    (elem->>'vent_direction')::NUMERIC AS vent_direction_deg,
    (elem->>'pluie_1h')::NUMERIC AS pluie_1h_mm,
    (elem->>'pluie_3h')::NUMERIC AS pluie_3h_mm,
    NULL::NUMERIC AS visibilite_m,
    NULL::TEXT AS nebulosite,
    NULL::NUMERIC AS neige_au_sol_cm,
    NULL::TEXT AS temps_omm
FROM raw.infoclimat_raw,
    jsonb_array_elements(hourly->'00052') AS elem

UNION ALL

-- Station Lille-Lesquin (07015) avec champs supplémentaires
SELECT
    elem->>'id_station' AS id_station,
    elem->>'dh_utc' AS dh_utc,
    (elem->>'temperature')::NUMERIC AS temperature_celsius,
    (elem->>'pression')::NUMERIC AS pression_hpa,
    (elem->>'humidite')::NUMERIC AS humidite_pourcent,
    (elem->>'point_de_rosee')::NUMERIC AS point_de_rosee_celsius,
    (elem->>'vent_moyen')::NUMERIC AS vent_moyen_kmh,
    (elem->>'vent_rafales')::NUMERIC AS vent_rafales_kmh,
    (elem->>'vent_direction')::NUMERIC AS vent_direction_deg,
    (elem->>'pluie_1h')::NUMERIC AS pluie_1h_mm,
    (elem->>'pluie_3h')::NUMERIC AS pluie_3h_mm,
    (elem->>'visibilite')::NUMERIC AS visibilite_m,
    elem->>'nebulosite' AS nebulosite,
    (elem->>'neige_au_sol')::NUMERIC AS neige_au_sol_cm,
    elem->>'temps_omm' AS temps_omm
FROM raw.infoclimat_raw,
    jsonb_array_elements(hourly->'07015') AS elem

UNION ALL

-- Station Bergues (000R5) avec champs supplémentaires
SELECT
    elem->>'id_station' AS id_station,
    elem->>'dh_utc' AS dh_utc,
    (elem->>'temperature')::NUMERIC AS temperature_celsius,
    (elem->>'pression')::NUMERIC AS pression_hpa,
    (elem->>'humidite')::NUMERIC AS humidite_pourcent,
    (elem->>'point_de_rosee')::NUMERIC AS point_de_rosee_celsius,
    (elem->>'vent_moyen')::NUMERIC AS vent_moyen_kmh,
    (elem->>'vent_rafales')::NUMERIC AS vent_rafales_kmh,
    (elem->>'vent_direction')::NUMERIC AS vent_direction_deg,
    (elem->>'pluie_1h')::NUMERIC AS pluie_1h_mm,
    (elem->>'pluie_3h')::NUMERIC AS pluie_3h_mm,
    NULL::NUMERIC AS visibilite_m,
    NULL::TEXT AS nebulosite,
    NULL::NUMERIC AS neige_au_sol_cm,
    NULL::TEXT AS temps_omm
FROM raw.infoclimat_raw,
    jsonb_array_elements(hourly->'000R5') AS elem

UNION ALL

-- Station Hazebrouk (STATIC0010) avec champs supplémentaires
SELECT
    elem->>'id_station' AS id_station,
    elem->>'dh_utc' AS dh_utc,
    (elem->>'temperature')::NUMERIC AS temperature_celsius,
    (elem->>'pression')::NUMERIC AS pression_hpa,
    (elem->>'humidite')::NUMERIC AS humidite_pourcent,
    (elem->>'point_de_rosee')::NUMERIC AS point_de_rosee_celsius,
    (elem->>'vent_moyen')::NUMERIC AS vent_moyen_kmh,
    (elem->>'vent_rafales')::NUMERIC AS vent_rafales_kmh,
    (elem->>'vent_direction')::NUMERIC AS vent_direction_deg,
    (elem->>'pluie_1h')::NUMERIC AS pluie_1h_mm,
    (elem->>'pluie_3h')::NUMERIC AS pluie_3h_mm,
    NULL::NUMERIC AS visibilite_m,
    NULL::TEXT AS nebulosite,
    NULL::NUMERIC AS neige_au_sol_cm,
    NULL::TEXT AS temps_omm
FROM raw.infoclimat_raw,
    jsonb_array_elements(hourly->'STATIC0010') AS elem