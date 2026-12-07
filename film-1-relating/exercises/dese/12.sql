SELECT district.name, expenditure.per_pupil_expenditure, evaluation.exemplary
FROM districts AS district
JOIN expenditures AS expenditure ON expenditure.district_id = district.id
JOIN staff_evaluations AS evaluation ON evaluation.district_id = district.id
WHERE district.type = 'Public School District'
  AND expenditure.per_pupil_expenditure > (SELECT AVG(per_pupil_expenditure) FROM expenditures)
  AND evaluation.exemplary > (SELECT AVG(exemplary) FROM staff_evaluations)
ORDER BY evaluation.exemplary DESC, expenditure.per_pupil_expenditure DESC;
