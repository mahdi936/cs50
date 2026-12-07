SELECT performance.year, performance.HR
FROM performances AS performance
JOIN players AS player ON player.id = performance.player_id
WHERE player.first_name = 'Ken'
  AND player.last_name = 'Griffey'
  AND player.birth_year = 1969
ORDER BY performance.year DESC;
