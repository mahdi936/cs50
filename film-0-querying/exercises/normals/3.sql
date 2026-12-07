-- Compare depths at a point in the equatorial Atlantic.
SELECT "0m", "100m", "200m"
FROM normals
WHERE latitude = 0.5 AND longitude = -29.5;
