SELECT player.first_name, player.last_name, salary.salary, performance.HR, salary.year
FROM players AS player
JOIN salaries AS salary ON salary.player_id = player.id
JOIN performances AS performance
  ON performance.player_id = salary.player_id AND performance.year = salary.year
ORDER BY player.id, salary.year DESC, performance.HR DESC, salary.salary DESC;
