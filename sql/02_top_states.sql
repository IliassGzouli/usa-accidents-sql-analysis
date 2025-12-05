select accidents.state, count(*) as total_accidents
from accidents
group by state
order by total_accidents desc
    limit 10;


