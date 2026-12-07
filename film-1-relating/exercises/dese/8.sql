SELECT district.name, expenditure.pupils
FROM districts AS district
JOIN expenditures AS expenditure ON expenditure.district_id = district.id;
