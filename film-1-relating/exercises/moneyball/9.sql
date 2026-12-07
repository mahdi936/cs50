SELECT team.name, ROUND(AVG(salary.salary), 2) AS "average salary"
FROM teams AS team
JOIN salaries AS salary ON salary.team_id = team.id
WHERE salary.year = 2001
GROUP BY team.id, team.name
ORDER BY "average salary", team.name
LIMIT 5;
