SELECT *
FROM {{ ref('fact_weather_observations') }}
WHERE humidite_pourcent < 0 OR humidite_pourcent > 100