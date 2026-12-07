SELECT district.name
FROM districts AS district
JOIN expenditures AS expenditure ON expenditure.district_id = district.id
WHERE expenditure.pupils = (SELECT MIN(pupils) FROM expenditures);
