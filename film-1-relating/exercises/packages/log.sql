-- The Lost Letter. Confirm the sender's address and identify candidates for the intended address.
SELECT id, address, type
FROM addresses
WHERE address = '900 Somerville Avenue' OR address LIKE '2 Fin% Street'
ORDER BY address;

-- Trace scans for matching letters, including the actual drop-off location.
SELECT package.contents, scan.action, location.address, location.type, scan.timestamp
FROM packages AS package
JOIN addresses AS sender ON sender.id = package.from_address_id
JOIN addresses AS intended ON intended.id = package.to_address_id
JOIN scans AS scan ON scan.package_id = package.id
JOIN addresses AS location ON location.id = scan.address_id
WHERE sender.address = '900 Somerville Avenue'
  AND intended.address LIKE '2 Fin% Street'
ORDER BY scan.timestamp, scan.id;

-- The Devious Delivery. Find unsigned packages and their drop-off locations.
SELECT package.contents, location.type, location.address, scan.timestamp
FROM packages AS package
JOIN scans AS scan ON scan.package_id = package.id
JOIN addresses AS location ON location.id = scan.address_id
WHERE package.from_address_id IS NULL AND scan.action = 'Drop'
ORDER BY scan.timestamp DESC, scan.id DESC;

-- The Forgotten Gift. Match both endpoints and read the complete chain of custody.
SELECT package.contents, scan.action, driver.name AS driver, location.address, scan.timestamp
FROM packages AS package
JOIN addresses AS sender ON sender.id = package.from_address_id
JOIN addresses AS recipient ON recipient.id = package.to_address_id
JOIN scans AS scan ON scan.package_id = package.id
JOIN drivers AS driver ON driver.id = scan.driver_id
JOIN addresses AS location ON location.id = scan.address_id
WHERE sender.address = '109 Tileston Street'
  AND recipient.address = '728 Maple Place'
ORDER BY scan.timestamp DESC, scan.id DESC;
