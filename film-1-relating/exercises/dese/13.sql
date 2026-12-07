-- Which schools had the highest graduation rates in Boston?
SELECT school.name, rate.graduated
FROM schools AS school
JOIN graduation_rates AS rate ON rate.school_id = school.id
WHERE school.city = 'Boston'
ORDER BY rate.graduated DESC, school.name
LIMIT 10;
