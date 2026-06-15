-- Ce test échoue si des températures sont en dehors d'une plage réaliste pour les Hauts-de-France
SELECT *
FROM {{ ref('fact_weather_observations') }}
WHERE temperature_celsius < -30 OR temperature_celsius > 50