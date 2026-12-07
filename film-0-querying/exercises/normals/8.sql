SELECT latitude, longitude, "0m"
FROM normals
WHERE "0m" IS NOT NULL
ORDER BY "0m", latitude
LIMIT 10;
