select accidents.city, count(*) as total_accidents
from accidents
group by  city
order by total_accidents desc
    limit 10;

-- Miami, Houston et Los Angeles dominent le classement.
-- Présence notable de villes de Floride et du Texas.