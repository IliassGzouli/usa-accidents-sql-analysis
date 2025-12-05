select accidents.severity, count(*) as total_accidents
from accidents
group by severity
order by severity;

-- Les accidents de gravité 2 dominent largement, ce qui correspond à des collisions modérées en zone urbaine.
-- Gravité 4, bien que rare, reste critique pour les services de sécurité routière.

