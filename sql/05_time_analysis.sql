select substr(accidents.start_time,12,2) as hour,
       count(*) as total_accidents
from accidents
group by hour
order by hour;