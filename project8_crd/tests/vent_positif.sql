SELECT *
FROM {{ ref('fact_weather_observations') }}
WHERE vent_moyen_kmh < 0