SELECT school.name, expenditure.per_pupil_expenditure, rate.graduated
FROM schools AS school
JOIN expenditures AS expenditure ON expenditure.district_id = school.district_id
JOIN graduation_rates AS rate ON rate.school_id = school.id
ORDER BY expenditure.per_pupil_expenditure DESC, school.name;
