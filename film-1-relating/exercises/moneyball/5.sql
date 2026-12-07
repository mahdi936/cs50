SELECT DISTINCT team.name
FROM teams AS team
JOIN performances AS performance ON performance.team_id = team.id
JOIN players AS player ON player.id = performance.player_id
WHERE player.first_name = 'Satchel' AND player.last_name = 'Paige';
