SELECT school.name
FROM schools AS school
JOIN graduation_rates AS rate ON rate.school_id = school.id
WHERE rate.graduated = 100;
