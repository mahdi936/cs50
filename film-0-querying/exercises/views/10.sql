-- Which of Hiroshige's prints have the highest contrast?
SELECT english_title AS title, contrast
FROM views
WHERE artist = 'Hiroshige'
ORDER BY contrast DESC, id
LIMIT 5;
