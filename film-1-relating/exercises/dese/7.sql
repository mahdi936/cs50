SELECT school.name
FROM schools AS school
JOIN districts AS district ON district.id = school.district_id
WHERE district.name = 'Cambridge';
