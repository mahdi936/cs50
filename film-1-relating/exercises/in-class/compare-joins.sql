-- Lecture 1, 01:29:07. Compare matching and unmatched rows by join type.
SELECT 'INNER' AS join_type, COUNT(*) AS result_rows
FROM sea_lions AS lion
INNER JOIN migrations AS migration ON migration.id = lion.id
UNION ALL
SELECT 'LEFT', COUNT(*)
FROM sea_lions AS lion
LEFT JOIN migrations AS migration ON migration.id = lion.id
UNION ALL
SELECT 'RIGHT', COUNT(*)
FROM sea_lions AS lion
RIGHT JOIN migrations AS migration ON migration.id = lion.id
UNION ALL
SELECT 'FULL', COUNT(*)
FROM sea_lions AS lion
FULL JOIN migrations AS migration ON migration.id = lion.id;

SELECT lion.id AS sea_lion_id, migration.id AS migration_id
FROM sea_lions AS lion
FULL JOIN migrations AS migration ON migration.id = lion.id
WHERE lion.id IS NULL OR migration.id IS NULL
ORDER BY COALESCE(lion.id, migration.id);
