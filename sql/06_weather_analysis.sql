-- Analyse des accidents par condition météo
SELECT
    weather_condition,
    COUNT(*) AS total_accidents
FROM accidents
GROUP BY weather_condition
ORDER BY total_accidents DESC
    LIMIT 15;