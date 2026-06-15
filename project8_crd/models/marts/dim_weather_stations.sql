{{ config(materialized='table') }}

-- Stations InfoClimat extraites du JSON
SELECT
    elem->>'id' AS id_station,
    elem->>'name' AS station_name,
    (elem->>'latitude')::NUMERIC AS latitude,
    (elem->>'longitude')::NUMERIC AS longitude,
    (elem->>'elevation')::NUMERIC AS elevation,
    'infoclimat' AS source_network
FROM {{ source('raw', 'infoclimat_raw') }},
    jsonb_array_elements(stations) AS elem

UNION ALL

-- Stations Weather Underground depuis le seed
SELECT
    id_station,
    station_name,
    latitude,
    longitude,
    elevation,
    source_network
FROM {{ ref('wu_stations') }}