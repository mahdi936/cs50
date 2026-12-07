SELECT team.name, SUM(performance.H) AS "total hits"
FROM teams AS team
JOIN performances AS performance ON performance.team_id = team.id
WHERE performance.year = 2001
GROUP BY team.id, team.name
ORDER BY "total hits" DESC, team.name
LIMIT 5;
