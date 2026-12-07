SELECT salary.year, salary.salary
FROM salaries AS salary
JOIN players AS player ON player.id = salary.player_id
WHERE player.first_name = 'Cal' AND player.last_name = 'Ripken'
ORDER BY salary.year DESC;
