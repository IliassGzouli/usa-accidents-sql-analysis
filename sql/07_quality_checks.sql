-- Vérification des données manquantes
select
    sum(case when state is null or state ='' then 1 end) as missing_state,
    sum(case when accidents.city is null or accidents.city='' then 1 end) as missing_city,
    sum(case when accidents.start_time is null or accidents.start_time='' then 1 end) as missing_start_time,
    sum(case when accidents.end_time is null or accidents.end_time='' then 1 end) as missing_end_time,
    sum(case when accidents.weather_condition is null or accidents.weather_condition='' then 1 end) as missing_weather_condition
from accidents;

-- Vérification des valeurs météo vides
SELECT COUNT(*) AS empty_weather_rows
FROM accidents
WHERE weather_condition IS NULL OR weather_condition = '';

-- Vérification des valeurs aberrantes latitude / longitude
SELECT *
FROM accidents
WHERE latitude > 90
   OR latitude < -90
   OR longitude > 180
   OR longitude < -180;

-- Vérification des doublons
select
    state,city, start_time, latitude, longitude,
    count(*) as duplicates
from accidents
group by state,city, start_time, latitude, longitude
having duplicates > 1
order by duplicates desc
limit 20;

-- Vérification des heures incohérentes
SELECT *
FROM accidents
WHERE SUBSTR(start_time, 12, 2) NOT BETWEEN '00' AND '23';

-- Vérification des valeurs extrêmes de température
SELECT
    MIN(temperature) AS min_temp,
    MAX(temperature) AS max_temp
FROM accidents;

--Vérification du format date/heure
SELECT *
FROM accidents
WHERE start_time NOT LIKE '____-__-__ __:__:__';

--Vérification du nombre de lignes total
SELECT COUNT(*) FROM accidents;

--Vérification de distribution des valeurs météo
SELECT weather_condition, COUNT(*)
FROM accidents
GROUP BY weather_condition
ORDER BY COUNT(*) DESC;