SELECT *
FROM {{ ref('fact_weather_observations') }}
WHERE pression_hpa < 900 OR pression_hpa > 1100