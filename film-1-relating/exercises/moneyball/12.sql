WITH player_stats AS (
    SELECT player.id, player.first_name, player.last_name, salary.salary, performance.H, performance.RBI
    FROM players AS player
    JOIN salaries AS salary ON salary.player_id = player.id
    JOIN performances AS performance
      ON performance.player_id = salary.player_id AND performance.year = salary.year
    WHERE salary.year = 2001
), cheapest_hits AS (
    SELECT id
    FROM player_stats
    WHERE H > 0
    ORDER BY salary / H, first_name, last_name, id
    LIMIT 10
), cheapest_rbis AS (
    SELECT id
    FROM player_stats
    WHERE RBI > 0
    ORDER BY salary / RBI, first_name, last_name, id
    LIMIT 10
)
SELECT first_name, last_name
FROM players
WHERE id IN (SELECT id FROM cheapest_hits INTERSECT SELECT id FROM cheapest_rbis)
ORDER BY id;
