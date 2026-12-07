SELECT player.first_name, player.last_name, salary.salary
FROM salaries AS salary
JOIN players AS player ON player.id = salary.player_id
WHERE salary.year = 2001
ORDER BY salary.salary, player.first_name, player.last_name, player.id
LIMIT 50;
