SELECT english_title
FROM views
WHERE artist = 'Hiroshige'
ORDER BY brightness DESC, id
LIMIT 5;
