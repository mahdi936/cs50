SELECT player.first_name, player.last_name, salary.salary / performance.H AS "dollars per hit"
FROM players AS player
JOIN salaries AS salary ON salary.player_id = player.id
JOIN performances AS performance
  ON performance.player_id = salary.player_id AND performance.year = salary.year
WHERE salary.year = 2001 AND performance.H > 0
ORDER BY "dollars per hit", player.first_name, player.last_name
LIMIT 10;
