SELECT DISTINCT player.first_name, player.last_name
FROM salaries AS salary
JOIN players AS player ON player.id = salary.player_id
WHERE salary.salary = (SELECT MAX(salary) FROM salaries);
