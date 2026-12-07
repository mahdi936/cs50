SELECT district.name, expenditure.per_pupil_expenditure
FROM districts AS district
JOIN expenditures AS expenditure ON expenditure.district_id = district.id
WHERE district.type = 'Public School District'
ORDER BY expenditure.per_pupil_expenditure DESC, district.name
LIMIT 10;
